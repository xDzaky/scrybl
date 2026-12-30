import { Hono } from 'hono';
import { hashPassword, signJwt, verifyPassword } from '../lib/crypto';
import { requireAuth, type AppEnv } from '../middleware/auth';

export const authRoutes = new Hono<AppEnv>();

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
      streakDays: user.streak_days,
    },
  });
});

authRoutes.post('/auth/forgot-password', async (c) => {
  const body = await c.req.json<{ email?: string }>().catch(() => null);
  const email = body?.email?.trim().toLowerCase() ?? '';
  if (!email || !email.includes('@')) {
    return c.json({ error: 'ValidationError', message: 'Email valid wajib diisi.' }, 400);
  }
  return c.json({
    ok: true,
    message: 'Jika email terdaftar, tautan reset password akan dikirimkan.',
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
