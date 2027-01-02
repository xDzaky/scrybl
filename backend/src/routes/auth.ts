import { Hono } from 'hono';
import { hashPassword, signJwt, verifyJwt, verifyPassword } from '../lib/crypto';
import { computeLevelInfo } from '../lib/progression';
import {
  generateNumericOtp,
  generateSaltHex,
  hashOtp,
  sendBrevoOtpEmail,
  verifyOtpHash,
  type OtpPurpose,
} from '../lib/email';
import { requireAuth, type AppEnv } from '../middleware/auth';

export const authRoutes = new Hono<AppEnv>();

const OTP_TTL_SECONDS = 600; // 10 menit
const OTP_COOLDOWN_SECONDS = 60; // 60 detik jeda kirim ulang
const OTP_LENGTH = 6;

async function issueEmailOtp(params: {
  env: AppEnv['Bindings'];
  email: string;
  purpose: OtpPurpose;
}): Promise<{ ok: true; expiresInSeconds: number; messageId?: string } | { ok: false; status: number; error: string; message: string }> {
  const { env, email, purpose } = params;

  if (!env.BREVO_API_KEY) {
    return {
      ok: false,
      status: 500,
      error: 'EmailNotConfigured',
      message: 'BREVO_API_KEY belum disetel di Cloudflare Worker secrets.',
    };
  }

  const senderEmail = env.BREVO_SENDER_EMAIL?.trim() || 'dzkyazhar29@gmail.com';
  const senderName = env.BREVO_SENDER_NAME?.trim() || 'Scrybl';

  // Rate limit kirim ulang OTP (60 detik)
  const latest = await env.DB.prepare(
    `SELECT expires_at FROM email_otps
     WHERE email = ? AND purpose = ?
     ORDER BY created_at DESC LIMIT 1`
  )
    .bind(email, purpose)
    .first<{ expires_at: number }>();

  const now = Math.floor(Date.now() / 1000);
  if (latest && latest.expires_at - OTP_TTL_SECONDS + OTP_COOLDOWN_SECONDS > now) {
    const waitSeconds = latest.expires_at - OTP_TTL_SECONDS + OTP_COOLDOWN_SECONDS - now;
    return {
      ok: false,
      status: 429,
      error: 'TooManyRequests',
      message: `Tunggu ${waitSeconds} detik sebelum meminta kode OTP baru.`,
    };
  }

  const otp = generateNumericOtp(OTP_LENGTH);
  const salt = generateSaltHex(16);
  const otpHash = await hashOtp(otp, salt);
  const expiresAt = now + OTP_TTL_SECONDS;
  const id = crypto.randomUUID();

  // Kirim email via Brevo terlebih dahulu sebelum menandai OTP lama tidak aktif
  const sendRes = await sendBrevoOtpEmail({
    apiKey: env.BREVO_API_KEY,
    senderEmail,
    senderName,
    toEmail: email,
    otp,
    purpose,
    ttlMinutes: Math.round(OTP_TTL_SECONDS / 60),
  });

  if (!sendRes.ok) {
    console.error(JSON.stringify({ level: 'error', event: 'brevo_send_failed', status: sendRes.status, error: sendRes.error }));
    return {
      ok: false,
      status: 502,
      error: 'EmailDeliveryFailed',
      message: `Gagal mengirim email OTP via Brevo: ${sendRes.error}`,
    };
  }

  await env.DB.batch([
    env.DB.prepare(
      'UPDATE email_otps SET used_at = ? WHERE email = ? AND purpose = ? AND used_at IS NULL'
    ).bind(now, email, purpose),
    env.DB.prepare(
      `INSERT INTO email_otps (id, email, purpose, otp_hash, salt, expires_at)
       VALUES (?, ?, ?, ?, ?, ?)`
    ).bind(id, email, purpose, otpHash, salt, expiresAt),
  ]);

  return {
    ok: true,
    expiresInSeconds: OTP_TTL_SECONDS,
    messageId: sendRes.messageId,
  };
}

async function checkEmailOtp(params: {
  db: D1Database;
  email: string;
  purpose: OtpPurpose;
  otp: string;
}): Promise<{ ok: true; id: string } | { ok: false; status: number; error: string; message: string }> {
  const { db, email, purpose, otp } = params;
  const record = await db
    .prepare(
      `SELECT id, otp_hash, salt, attempts, max_attempts, expires_at
       FROM email_otps
       WHERE email = ? AND purpose = ? AND used_at IS NULL
       ORDER BY created_at DESC LIMIT 1`
    )
    .bind(email, purpose)
    .first<{
      id: string;
      otp_hash: string;
      salt: string;
      attempts: number;
      max_attempts: number;
      expires_at: number;
    }>();

  if (!record) {
    return { ok: false, status: 400, error: 'OtpNotFound', message: 'Kode OTP belum diminta atau sudah digunakan.' };
  }

  const now = Math.floor(Date.now() / 1000);
  if (now > record.expires_at) {
    return { ok: false, status: 400, error: 'OtpExpired', message: 'Kode OTP sudah kedaluwarsa. Silakan kirim ulang.' };
  }

  if (record.attempts >= record.max_attempts) {
    return { ok: false, status: 429, error: 'OtpLocked', message: 'Terlalu banyak percobaan salah. Minta kode OTP baru.' };
  }

  const valid = await verifyOtpHash(otp, record.salt, record.otp_hash);
  if (!valid) {
    await db.prepare('UPDATE email_otps SET attempts = attempts + 1 WHERE id = ?').bind(record.id).run();
    const remaining = Math.max(0, record.max_attempts - record.attempts - 1);
    return {
      ok: false,
      status: 400,
      error: 'InvalidOtp',
      message: `Kode OTP salah. Sisa percobaan: ${remaining}.`,
    };
  }

  await db.prepare('UPDATE email_otps SET verified_at = ? WHERE id = ?').bind(now, record.id).run();
  return { ok: true, id: record.id };
}

authRoutes.post('/auth/register', async (c) => {
  const body = await c.req.json<{
    email?: string;
    password?: string;
    displayName?: string;
    studyGoal?: string;
  }>().catch(() => null);

  const email = body?.email?.trim().toLowerCase() ?? '';
  const password = body?.password ?? '';
  const displayName = body?.displayName?.trim() || email.split('@')[0] || 'Siswa Scrybl';
  const studyGoal = body?.studyGoal?.trim() || 'Siap Ujian Matematika & Sains (30 mnt/hari)';

  if (!email || !email.includes('@') || password.length < 6) {
    return c.json(
      { error: 'ValidationError', message: 'Email valid dan password minimal 6 karakter wajib diisi.' },
      400
    );
  }

  const existing = await c.env.DB.prepare('SELECT id FROM users WHERE email = ?').bind(email).first();
  if (existing) {
    return c.json({ error: 'Conflict', message: 'Email sudah terdaftar.' }, 409);
  }

  const secret = c.env.JWT_SECRET;
  if (!secret) {
    return c.json({ error: 'ServerMisconfigured', message: 'JWT_SECRET belum disetel.' }, 500);
  }

  const userId = crypto.randomUUID();
  const passwordHash = await hashPassword(password);

  await c.env.DB.batch([
    c.env.DB.prepare(
      'INSERT INTO users (id, email, password_hash, display_name, study_goal, role) VALUES (?, ?, ?, ?, ?, ?)'
    ).bind(userId, email, passwordHash, displayName, studyGoal, 'student'),
    c.env.DB.prepare('INSERT INTO user_settings (user_id) VALUES (?)').bind(userId),
    c.env.DB.prepare(
      'INSERT INTO notifications (id, user_id, title, body, type) VALUES (?, ?, ?, ?, ?)'
    ).bind(
      crypto.randomUUID(),
      userId,
      'Selamat datang di Scrybl!',
      'Dazi siap menemani materi teksmu. Yuk mulai 3-Min Daily Warmup hari ini.',
      'welcome'
    ),
  ]);

  const token = await signJwt({ sub: userId, email, role: 'student' }, secret);

  return c.json(
    {
      token,
      user: {
        id: userId,
        email,
        displayName,
        studyGoal,
        role: 'student',
        xpWeekly: 0,
        xpMonthly: 0,
        xpTotal: 0,
        ...computeLevelInfo(0),
        streakDays: 1,
      },
    },
    201
  );
});

authRoutes.post('/auth/login', async (c) => {
  const body = await c.req.json<{ email?: string; password?: string }>().catch(() => null);
  const email = body?.email?.trim().toLowerCase() ?? '';
  const password = body?.password ?? '';

  if (!email || !password) {
    return c.json({ error: 'ValidationError', message: 'Email dan password wajib diisi.' }, 400);
  }

  const user = await c.env.DB.prepare(
    `SELECT id, email, password_hash, display_name, study_goal, role, xp_weekly, xp_monthly, xp_total, streak_days
     FROM users WHERE email = ?`
  )
    .bind(email)
    .first<{
      id: string;
      email: string;
      password_hash: string;
      display_name: string;
      study_goal: string;
      role: 'student' | 'admin';
      xp_weekly: number;
      xp_monthly: number;
      xp_total: number;
      streak_days: number;
    }>();

  if (!user || !(await verifyPassword(password, user.password_hash))) {
    return c.json({ error: 'Unauthorized', message: 'Email atau password salah.' }, 401);
  }

  const secret = c.env.JWT_SECRET;
  if (!secret) {
    return c.json({ error: 'ServerMisconfigured', message: 'JWT_SECRET belum disetel.' }, 500);
  }

  const token = await signJwt({ sub: user.id, email: user.email, role: user.role }, secret);

  return c.json({
    token,
    user: {
      id: user.id,
      email: user.email,
      displayName: user.display_name,
      studyGoal: user.study_goal,
      role: user.role,
      xpWeekly: user.xp_weekly,
      xpMonthly: user.xp_monthly,
      xpTotal: user.xp_total,
      ...computeLevelInfo(user.xp_total),
      streakDays: user.streak_days,
    },
  });
});

// ─── Reset Password & Email OTP (Brevo Transactional Email) ─────
authRoutes.post('/auth/forgot-password', async (c) => {
  const body = await c.req.json<{ email?: string }>().catch(() => null);
  const email = body?.email?.trim().toLowerCase() ?? '';
  if (!email || !email.includes('@')) {
    return c.json({ error: 'ValidationError', message: 'Email valid wajib diisi.' }, 400);
  }

  const user = await c.env.DB.prepare('SELECT id FROM users WHERE email = ?').bind(email).first();
  if (!user) {
    return c.json({ error: 'NotFound', message: 'Email belum terdaftar di Scrybl.' }, 404);
  }

  const issued = await issueEmailOtp({ env: c.env, email, purpose: 'reset_password' });
  if (!issued.ok) {
    return c.json({ error: issued.error, message: issued.message }, issued.status as 429 | 500 | 502);
  }

  return c.json({
    ok: true,
    email,
    purpose: 'reset_password',
    otpLength: OTP_LENGTH,
    expiresInSeconds: issued.expiresInSeconds,
    messageId: issued.messageId,
    message: `Kode OTP 6 digit telah dikirim ke ${email}. Cek kotak masuk atau folder spam.`,
  });
});

authRoutes.post('/auth/verify-reset-otp', async (c) => {
  const body = await c.req.json<{ email?: string; otp?: string }>().catch(() => null);
  const email = body?.email?.trim().toLowerCase() ?? '';
  const otp = body?.otp?.trim() ?? '';

  if (!email || !email.includes('@') || otp.length < 4) {
    return c.json({ error: 'ValidationError', message: 'Email dan kode OTP wajib diisi.' }, 400);
  }

  const check = await checkEmailOtp({ db: c.env.DB, email, purpose: 'reset_password', otp });
  if (!check.ok) {
    return c.json({ error: check.error, message: check.message }, check.status as 400 | 429);
  }

  const secret = c.env.JWT_SECRET;
  if (!secret) {
    return c.json({ error: 'ServerMisconfigured', message: 'JWT_SECRET belum disetel.' }, 500);
  }

  const resetToken = await signJwt({ sub: `reset:${check.id}`, email, role: 'student' }, secret, 900);
  return c.json({
    ok: true,
    email,
    resetToken,
    expiresInSeconds: 900,
    message: 'Kode OTP valid. Silakan buat kata sandi baru.',
  });
});

authRoutes.post('/auth/reset-password', async (c) => {
  const body = await c.req.json<{
    email?: string;
    otp?: string;
    resetToken?: string;
    newPassword?: string;
  }>().catch(() => null);

  const email = body?.email?.trim().toLowerCase() ?? '';
  const newPassword = body?.newPassword ?? '';

  if (!email || !email.includes('@')) {
    return c.json({ error: 'ValidationError', message: 'Email valid wajib diisi.' }, 400);
  }
  if (newPassword.length < 8) {
    return c.json({ error: 'ValidationError', message: 'Kata sandi baru minimal 8 karakter.' }, 400);
  }

  let otpRecordId: string | null = null;
  if (body?.resetToken && c.env.JWT_SECRET) {
    const payload = await verifyJwt(body.resetToken, c.env.JWT_SECRET);
    if (!payload || payload.email !== email || !payload.sub.startsWith('reset:')) {
      return c.json({ error: 'Unauthorized', message: 'resetToken tidak valid atau sudah kedaluwarsa.' }, 401);
    }
    otpRecordId = payload.sub.slice('reset:'.length);
    const rec = await c.env.DB.prepare('SELECT id, used_at FROM email_otps WHERE id = ? AND email = ?')
      .bind(otpRecordId, email)
      .first<{ id: string; used_at: number | null }>();
    if (!rec || rec.used_at !== null) {
      return c.json({ error: 'OtpUsed', message: 'Kode OTP / resetToken sudah pernah digunakan.' }, 400);
    }
  } else if (body?.otp?.trim()) {
    const check = await checkEmailOtp({ db: c.env.DB, email, purpose: 'reset_password', otp: body.otp.trim() });
    if (!check.ok) {
      return c.json({ error: check.error, message: check.message }, check.status as 400 | 429);
    }
    otpRecordId = check.id;
  } else {
    return c.json(
      { error: 'ValidationError', message: 'Wajib menyertakan otp atau resetToken hasil verifikasi OTP.' },
      400
    );
  }

  const now = Math.floor(Date.now() / 1000);
  const passwordHash = await hashPassword(newPassword);

  await c.env.DB.batch([
    c.env.DB.prepare("UPDATE users SET password_hash = ?, updated_at = datetime('now') WHERE email = ?").bind(
      passwordHash,
      email
    ),
    c.env.DB.prepare('UPDATE email_otps SET used_at = ? WHERE id = ?').bind(now, otpRecordId),
  ]);

  return c.json({
    ok: true,
    message: 'Kata sandi berhasil diperbarui. Silakan masuk dengan kata sandi baru.',
  });
});

// Reusable OTP untuk Verifikasi Email & 2FA
authRoutes.post('/auth/send-otp', async (c) => {
  const body = await c.req.json<{ email?: string; purpose?: OtpPurpose }>().catch(() => null);
  const email = body?.email?.trim().toLowerCase() ?? '';
  const purpose = body?.purpose ?? 'email_verify';

  if (!email || !email.includes('@')) {
    return c.json({ error: 'ValidationError', message: 'Email valid wajib diisi.' }, 400);
  }
  if (purpose !== 'email_verify' && purpose !== 'two_factor' && purpose !== 'reset_password') {
    return c.json(
      { error: 'ValidationError', message: 'purpose harus email_verify, two_factor, atau reset_password.' },
      400
    );
  }

  const issued = await issueEmailOtp({ env: c.env, email, purpose });
  if (!issued.ok) {
    return c.json({ error: issued.error, message: issued.message }, issued.status as 429 | 500 | 502);
  }

  return c.json({
    ok: true,
    email,
    purpose,
    otpLength: OTP_LENGTH,
    expiresInSeconds: issued.expiresInSeconds,
    messageId: issued.messageId,
    message: `Kode OTP 6 digit (${purpose}) telah dikirim ke ${email}.`,
  });
});

authRoutes.post('/auth/verify-otp', async (c) => {
  const body = await c.req.json<{ email?: string; otp?: string; purpose?: OtpPurpose }>().catch(() => null);
  const email = body?.email?.trim().toLowerCase() ?? '';
  const otp = body?.otp?.trim() ?? '';
  const purpose = body?.purpose ?? 'email_verify';

  if (!email || !email.includes('@') || otp.length < 4) {
    return c.json({ error: 'ValidationError', message: 'Email dan kode OTP wajib diisi.' }, 400);
  }

  const check = await checkEmailOtp({ db: c.env.DB, email, purpose, otp });
  if (!check.ok) {
    return c.json({ error: check.error, message: check.message }, check.status as 400 | 429);
  }

  const now = Math.floor(Date.now() / 1000);
  const stmts = [c.env.DB.prepare('UPDATE email_otps SET used_at = ? WHERE id = ?').bind(now, check.id)];
  if (purpose === 'email_verify') {
    stmts.push(
      c.env.DB.prepare("UPDATE users SET email_verified = 1, updated_at = datetime('now') WHERE email = ?").bind(email)
    );
  }
  await c.env.DB.batch(stmts);

  return c.json({
    ok: true,
    email,
    purpose,
    verified: true,
    message: 'Kode OTP berhasil diverifikasi.',
  });
});

authRoutes.get('/me', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const user = await c.env.DB.prepare(
    `SELECT u.id, u.email, u.display_name, u.username, u.school, u.phone, u.avatar_url,
            u.study_goal, u.favorite_subjects_json, u.role,
            u.xp_weekly, u.xp_monthly, u.xp_total, u.xp_today,
            u.daily_completed, u.daily_target, u.accuracy_percent,
            u.streak_days, u.streak_freeze_remaining, u.streak_protected,
            u.selected_accent_theme, u.unlocked_themes_json,
            u.selected_avatar_frame, u.unlocked_frames_json, u.completed_subjects_json,
            s.daily_reminder, s.reminder_hour, s.reminder_minute,
            s.offline_wifi_only, s.sound_effects, s.haptic_feedback, s.auto_play_next, s.data_saver_mode,
            s.two_factor, s.login_alerts, s.show_on_leaderboard, s.share_progress,
            s.home_widget_enabled, s.gallery_access_granted, s.selected_language
     FROM users u
     LEFT JOIN user_settings s ON s.user_id = u.id
     WHERE u.id = ?`
  )
    .bind(sub)
    .first<Record<string, unknown>>();

  if (!user) {
    return c.json({ error: 'NotFound', message: 'User tidak ditemukan.' }, 404);
  }

  const unread = await c.env.DB.prepare(
    'SELECT COUNT(*) as count FROM notifications WHERE user_id = ? AND is_read = 0'
  )
    .bind(sub)
    .first<{ count: number }>();

  return c.json({
    id: user.id,
    email: user.email,
    displayName: user.display_name,
    username: user.username || '',
    school: user.school || '',
    phone: user.phone || '',
    avatarUrl: user.avatar_url || '',
    studyGoal: user.study_goal,
    favoriteSubjects: JSON.parse(String(user.favorite_subjects_json || '[]')),
    role: user.role,
    xpWeekly: user.xp_weekly,
    xpMonthly: user.xp_monthly,
    xpTotal: user.xp_total,
    xpToday: user.xp_today,
    ...computeLevelInfo(Number(user.xp_total ?? 0)),
    dailyCompleted: user.daily_completed,
    dailyTarget: user.daily_target,
    accuracyPercent: user.accuracy_percent,
    streakDays: user.streak_days,
    streakFreezeCount: user.streak_freeze_remaining,
    selectedAccentTheme: user.selected_accent_theme,
    unlockedThemes: JSON.parse(String(user.unlocked_themes_json || '["Cobalt"]')),
    selectedAvatarFrame: user.selected_avatar_frame,
    unlockedFrames: JSON.parse(String(user.unlocked_frames_json || '["Polos"]')),
    completedSubjects: JSON.parse(String(user.completed_subjects_json || '[]')),
    unreadNotifications: unread?.count ?? 0,
    settings: {
      dailyReminder: Boolean(user.daily_reminder ?? 1),
      reminderHour: Number(user.reminder_hour ?? 19),
      reminderMinute: Number(user.reminder_minute ?? 30),
      offlineWifiOnly: Boolean(user.offline_wifi_only ?? 1),
      soundEffects: Boolean(user.sound_effects ?? 0),
      hapticFeedback: Boolean(user.haptic_feedback ?? 1),
      autoPlayNext: Boolean(user.auto_play_next ?? 1),
      dataSaverMode: Boolean(user.data_saver_mode ?? 0),
      twoFactor: Boolean(user.two_factor ?? 0),
      loginAlerts: Boolean(user.login_alerts ?? 1),
      showOnLeaderboard: Boolean(user.show_on_leaderboard ?? 1),
      shareProgress: Boolean(user.share_progress ?? 1),
      homeWidgetEnabled: Boolean(user.home_widget_enabled ?? 0),
      galleryAccessGranted: Boolean(user.gallery_access_granted ?? 0),
      selectedLanguage: user.selected_language ?? 'Bahasa Indonesia',
    },
  });
});

authRoutes.patch('/me', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{
    displayName?: string;
    username?: string;
    school?: string;
    phone?: string;
    avatarUrl?: string;
    studyGoal?: string;
    favoriteSubjects?: string[];
  }>().catch(() => null);

  const updates: string[] = [];
  const values: unknown[] = [];
  if (body?.displayName?.trim()) {
    updates.push('display_name = ?');
    values.push(body.displayName.trim());
  }
  if (typeof body?.username === 'string') {
    updates.push('username = ?');
    values.push(body.username.trim());
  }
  if (typeof body?.school === 'string') {
    updates.push('school = ?');
    values.push(body.school.trim());
  }
  if (typeof body?.phone === 'string') {
    updates.push('phone = ?');
    values.push(body.phone.trim());
  }
  if (typeof body?.avatarUrl === 'string') {
    updates.push('avatar_url = ?');
    values.push(body.avatarUrl.trim());
  }
  if (body?.studyGoal?.trim()) {
    updates.push('study_goal = ?');
    values.push(body.studyGoal.trim());
  }
  if (Array.isArray(body?.favoriteSubjects)) {
    updates.push('favorite_subjects_json = ?');
    values.push(JSON.stringify(body.favoriteSubjects));
  }
  if (updates.length === 0) {
    return c.json({ error: 'ValidationError', message: 'Tidak ada field profil yang diperbarui.' }, 400);
  }
  updates.push("updated_at = datetime('now')");
  values.push(sub);

  await c.env.DB.prepare(`UPDATE users SET ${updates.join(', ')} WHERE id = ?`).bind(...values).run();
  return c.json({ ok: true, message: 'Profil berhasil diperbarui.' });
});

authRoutes.patch('/me/settings', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{
    dailyReminder?: boolean;
    reminderHour?: number;
    reminderMinute?: number;
    offlineWifiOnly?: boolean;
    soundEffects?: boolean;
    hapticFeedback?: boolean;
    autoPlayNext?: boolean;
    dataSaverMode?: boolean;
    twoFactor?: boolean;
    loginAlerts?: boolean;
    showOnLeaderboard?: boolean;
    shareProgress?: boolean;
    homeWidgetEnabled?: boolean;
    galleryAccessGranted?: boolean;
    selectedLanguage?: string;
  }>().catch(() => null);

  if (!body) {
    return c.json({ error: 'ValidationError', message: 'Payload JSON tidak valid.' }, 400);
  }

  await c.env.DB.prepare('INSERT OR IGNORE INTO user_settings (user_id) VALUES (?)').bind(sub).run();

  const boolFields: Array<[keyof typeof body, string]> = [
    ['dailyReminder', 'daily_reminder'],
    ['offlineWifiOnly', 'offline_wifi_only'],
    ['soundEffects', 'sound_effects'],
    ['hapticFeedback', 'haptic_feedback'],
    ['autoPlayNext', 'auto_play_next'],
    ['dataSaverMode', 'data_saver_mode'],
    ['twoFactor', 'two_factor'],
    ['loginAlerts', 'login_alerts'],
    ['showOnLeaderboard', 'show_on_leaderboard'],
    ['shareProgress', 'share_progress'],
    ['homeWidgetEnabled', 'home_widget_enabled'],
    ['galleryAccessGranted', 'gallery_access_granted'],
  ];

  const updates: string[] = [];
  const values: unknown[] = [];

  for (const [key, col] of boolFields) {
    const val = body[key];
    if (typeof val === 'boolean') {
      updates.push(`${col} = ?`);
      values.push(val ? 1 : 0);
    }
  }
  if (typeof body.reminderHour === 'number') {
    updates.push('reminder_hour = ?');
    values.push(Math.max(0, Math.min(23, Math.round(body.reminderHour))));
  }
  if (typeof body.reminderMinute === 'number') {
    updates.push('reminder_minute = ?');
    values.push(Math.max(0, Math.min(59, Math.round(body.reminderMinute))));
  }
  if (typeof body.selectedLanguage === 'string' && body.selectedLanguage.trim()) {
    updates.push('selected_language = ?');
    values.push(body.selectedLanguage.trim());
  }

  if (updates.length > 0) {
    updates.push("updated_at = datetime('now')");
    values.push(sub);
    await c.env.DB.prepare(`UPDATE user_settings SET ${updates.join(', ')} WHERE user_id = ?`).bind(...values).run();
  }

  return c.json({ ok: true, message: 'Pengaturan disimpan.' });
});
