import { Hono } from 'hono';
import { awardXpAndProgress, computeLevelInfo, getWibDateString } from '../lib/progression';
import { requireAuth, type AppEnv } from '../middleware/auth';

export const extrasRoutes = new Hono<AppEnv>();

// ─── Formula Bank (Publik) ───────────────────────────────────────
extrasRoutes.get('/formulas', async (c) => {
  const category = c.req.query('category')?.trim();
  const q = c.req.query('q')?.trim().toLowerCase();

  const stmt =
    category && category !== 'Semua'
      ? c.env.DB.prepare('SELECT id, category, title, formula, note FROM formulas WHERE category = ? ORDER BY sort_order ASC').bind(category)
      : c.env.DB.prepare('SELECT id, category, title, formula, note FROM formulas ORDER BY sort_order ASC');

  const { results } = await stmt.all<{
    id: string;
    category: string;
    title: string;
    formula: string;
    note: string;
  }>();

  const filtered = q
    ? results.filter(
        (f) =>
          f.title.toLowerCase().includes(q) ||
          f.formula.toLowerCase().includes(q) ||
          f.note.toLowerCase().includes(q)
      )
    : results;

  return c.json({ formulas: filtered });
});

// ─── Weekly Quests ───────────────────────────────────────────────
extrasRoutes.get('/quests', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const { results } = await c.env.DB.prepare(
    `SELECT q.id, q.title, q.subtitle, q.target, q.reward_xp,
            COALESCE(uq.progress, 0) AS progress,
            COALESCE(uq.claimed, 0) AS claimed
     FROM weekly_quests q
     LEFT JOIN user_weekly_quests uq ON uq.quest_id = q.id AND uq.user_id = ?
     WHERE q.is_active = 1
     ORDER BY q.sort_order ASC`
  )
    .bind(sub)
    .all<{
      id: string;
      title: string;
      subtitle: string;
      target: number;
      reward_xp: number;
      progress: number;
      claimed: number;
    }>();

  return c.json({
    quests: results.map((q) => ({
      id: q.id,
      title: q.title,
      subtitle: q.subtitle,
      progress: q.progress,
      target: q.target,
      rewardXp: q.reward_xp,
      isCompleted: q.progress >= q.target,
      claimed: Boolean(q.claimed),
    })),
  });
});

extrasRoutes.post('/quests/:id/progress', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const questId = c.req.param('id');
  const body = await c.req.json<{ delta?: number }>().catch(() => ({ delta: 1 }));
  const delta = Math.max(1, body?.delta ?? 1);

  const quest = await c.env.DB.prepare('SELECT id, target FROM weekly_quests WHERE id = ?')
    .bind(questId)
    .first<{ id: string; target: number }>();
  if (!quest) return c.json({ error: 'NotFound', message: 'Misi tidak ditemukan.' }, 404);

  const current = await c.env.DB.prepare(
    'SELECT progress FROM user_weekly_quests WHERE user_id = ? AND quest_id = ?'
  )
    .bind(sub, questId)
    .first<{ progress: number }>();

  const nextProgress = Math.min(quest.target, (current?.progress ?? 0) + delta);
  await c.env.DB.prepare(
    `INSERT INTO user_weekly_quests (user_id, quest_id, progress, updated_at)
     VALUES (?, ?, ?, datetime('now'))
     ON CONFLICT(user_id, quest_id) DO UPDATE SET progress = ?, updated_at = datetime('now')`
  )
    .bind(sub, questId, nextProgress, nextProgress)
    .run();

  return c.json({ ok: true, questId, progress: nextProgress, target: quest.target, isCompleted: nextProgress >= quest.target });
});

extrasRoutes.post('/quests/:id/claim', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const questId = c.req.param('id');

  const row = await c.env.DB.prepare(
    `SELECT q.id, q.target, q.reward_xp, COALESCE(uq.progress, 0) AS progress, COALESCE(uq.claimed, 0) AS claimed
     FROM weekly_quests q
     LEFT JOIN user_weekly_quests uq ON uq.quest_id = q.id AND uq.user_id = ?
     WHERE q.id = ?`
  )
    .bind(sub, questId)
    .first<{ id: string; target: number; reward_xp: number; progress: number; claimed: number }>();

  if (!row) return c.json({ error: 'NotFound', message: 'Misi tidak ditemukan.' }, 404);
  if (row.claimed) return c.json({ error: 'Conflict', message: 'Hadiah misi ini sudah diklaim.' }, 409);
  if (row.progress < row.target) {
    return c.json({ error: 'BadRequest', message: 'Misi belum selesai untuk diklaim.' }, 400);
  }

  await c.env.DB.prepare(
    `UPDATE user_weekly_quests SET claimed = 1, updated_at = datetime('now') WHERE user_id = ? AND quest_id = ?`
  )
    .bind(sub, questId)
    .run();

  const progression = await awardXpAndProgress(c.env.DB, sub, {
    xpDelta: row.reward_xp,
    incrementDaily: false,
    activity: 'quest',
  });

  return c.json({ ok: true, questId, xpEarned: row.reward_xp, progression });
});

// ─── Study Planner (Jadwal Belajar) ──────────────────────────────
extrasRoutes.get('/study-plans', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const { results } = await c.env.DB.prepare(
    'SELECT id, day_code, subject, topic, time, done FROM study_plans WHERE user_id = ? ORDER BY time ASC, created_at ASC'
  )
    .bind(sub)
    .all<{ id: string; day_code: string; subject: string; topic: string; time: string; done: number }>();

  const grouped: Record<string, Array<{ id: string; subject: string; topic: string; time: string; done: boolean }>> = {
    Sen: [],
    Sel: [],
    Rab: [],
    Kam: [],
    Jum: [],
    Sab: [],
    Min: [],
  };

  for (const r of results) {
    if (!grouped[r.day_code]) grouped[r.day_code] = [];
    grouped[r.day_code].push({
      id: r.id,
      subject: r.subject,
      topic: r.topic,
      time: r.time,
      done: Boolean(r.done),
    });
  }

  return c.json({ plans: grouped, items: results.map((r) => ({ ...r, dayCode: r.day_code, done: Boolean(r.done) })) });
});

extrasRoutes.post('/study-plans', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{
    dayCode?: string;
    subject?: string;
    topic?: string;
    time?: string;
  }>().catch(() => null);

  const validDays = new Set(['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min']);
  if (!body?.dayCode || !validDays.has(body.dayCode) || !body.subject?.trim() || !body.topic?.trim()) {
    return c.json({ error: 'ValidationError', message: 'dayCode (Sen..Min), subject, dan topic wajib diisi.' }, 400);
  }

  const id = crypto.randomUUID();
  const time = body.time?.trim() || '19:30';
  await c.env.DB.prepare(
    'INSERT INTO study_plans (id, user_id, day_code, subject, topic, time) VALUES (?, ?, ?, ?, ?, ?)'
  )
    .bind(id, sub, body.dayCode, body.subject.trim(), body.topic.trim(), time)
    .run();

  return c.json({ id, ok: true, dayCode: body.dayCode, subject: body.subject.trim(), topic: body.topic.trim(), time, done: false }, 201);
});

extrasRoutes.patch('/study-plans/:id', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const id = c.req.param('id');
  const body = await c.req.json<{
    dayCode?: string;
    subject?: string;
    topic?: string;
    time?: string;
    done?: boolean;
  }>().catch(() => null);

  if (!body) return c.json({ error: 'ValidationError', message: 'Body JSON tidak valid.' }, 400);

  await c.env.DB.prepare(
    `UPDATE study_plans
     SET day_code = COALESCE(?, day_code),
         subject = COALESCE(?, subject),
         topic = COALESCE(?, topic),
         time = COALESCE(?, time),
         done = COALESCE(?, done)
     WHERE id = ? AND user_id = ?`
  )
    .bind(
      body.dayCode ?? null,
      body.subject ?? null,
      body.topic ?? null,
      body.time ?? null,
      typeof body.done === 'boolean' ? (body.done ? 1 : 0) : null,
      id,
      sub
    )
    .run();

  return c.json({ ok: true, id });
});

extrasRoutes.delete('/study-plans/:id', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const id = c.req.param('id');
  await c.env.DB.prepare('DELETE FROM study_plans WHERE id = ? AND user_id = ?').bind(id, sub).run();
  return c.json({ ok: true, id });
});

// ─── Study Groups (Grup Belajar / Kelas) ─────────────────────────
extrasRoutes.get('/study-groups', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const { results: groups } = await c.env.DB.prepare(
    `SELECT g.code, g.name, g.subject, g.created_at
     FROM study_groups g
     JOIN study_group_members m ON m.group_code = g.code
     WHERE m.user_id = ?
     ORDER BY m.joined_at DESC`
  )
    .bind(sub)
    .all<{ code: string; name: string; subject: string; created_at: string }>();

  const enriched = await Promise.all(
    groups.map(async (g) => {
      const { results: members } = await c.env.DB.prepare(
        `SELECT u.id, u.display_name, u.xp_total,
                (SELECT COUNT(*) FROM user_lesson_progress p WHERE p.user_id = u.id AND p.status = 'mastered') AS mastered_count
         FROM study_group_members m
         JOIN users u ON u.id = m.user_id
         WHERE m.group_code = ?
         ORDER BY u.xp_total DESC`
      )
        .bind(g.code)
        .all<{ id: string; display_name: string; xp_total: number; mastered_count: number }>();

      return {
        code: g.code,
        name: g.name,
        subject: g.subject,
        members: members.map((m) => {
          const parts = m.display_name.trim().split(/\s+/).filter(Boolean);
          const initials =
            parts.length >= 2
              ? `${parts[0][0]}${parts[parts.length - 1][0]}`.toUpperCase()
              : m.display_name.slice(0, 2).toUpperCase();
          return {
            userId: m.id,
            name: m.id === sub ? `${m.display_name} (Kamu)` : m.display_name,
            initials,
            xp: m.xp_total,
            progress: Math.min(1, Number((m.mastered_count / 12).toFixed(2))),
            isMe: m.id === sub,
          };
        }),
      };
    })
  );

  return c.json({ groups: enriched });
});

extrasRoutes.post('/study-groups', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{ name?: string; subject?: string }>().catch(() => null);
  if (!body?.name?.trim()) {
    return c.json({ error: 'ValidationError', message: 'Nama grup wajib diisi.' }, 400);
  }

  const code = crypto.randomUUID().replace(/-/g, '').slice(0, 5).toUpperCase();
  const subject = body.subject?.trim() || 'Umum';

  await c.env.DB.batch([
    c.env.DB.prepare('INSERT INTO study_groups (code, name, subject, owner_id) VALUES (?, ?, ?, ?)').bind(
      code,
      body.name.trim(),
      subject,
      sub
    ),
    c.env.DB.prepare('INSERT INTO study_group_members (group_code, user_id) VALUES (?, ?)').bind(code, sub),
  ]);

  return c.json({ ok: true, code, name: body.name.trim(), subject }, 201);
});

extrasRoutes.post('/study-groups/join', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{ code?: string }>().catch(() => null);
  const code = body?.code?.trim().toUpperCase() ?? '';
  if (!code) return c.json({ error: 'ValidationError', message: 'Kode kelas wajib diisi.' }, 400);

  const group = await c.env.DB.prepare('SELECT code, name, subject FROM study_groups WHERE code = ?')
    .bind(code)
    .first<{ code: string; name: string; subject: string }>();
  if (!group) return c.json({ error: 'NotFound', message: `Grup dengan kode "${code}" tidak ditemukan.` }, 404);

  await c.env.DB.prepare('INSERT OR IGNORE INTO study_group_members (group_code, user_id) VALUES (?, ?)')
    .bind(code, sub)
    .run();

  return c.json({ ok: true, group });
});

extrasRoutes.delete('/study-groups/:code/leave', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const code = (c.req.param('code') ?? '').toUpperCase();
  await c.env.DB.prepare('DELETE FROM study_group_members WHERE group_code = ? AND user_id = ?')
    .bind(code, sub)
    .run();
  return c.json({ ok: true, code });
});

// ─── Inline Paragraph Notes (Text Lesson) ────────────────────────
extrasRoutes.get('/notes', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const { results } = await c.env.DB.prepare(
    'SELECT note_key, content, updated_at FROM paragraph_notes WHERE user_id = ? ORDER BY updated_at DESC'
  )
    .bind(sub)
    .all<{ note_key: string; content: string; updated_at: string }>();

  const notes: Record<string, string> = {};
  for (const r of results) notes[r.note_key] = r.content;
  return c.json({ notes, items: results });
});

extrasRoutes.put('/notes', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{ noteKey?: string; content?: string }>().catch(() => null);
  if (!body?.noteKey?.trim()) {
    return c.json({ error: 'ValidationError', message: 'noteKey wajib diisi.' }, 400);
  }

  const key = body.noteKey.trim();
  const content = body.content?.trim() ?? '';
  if (!content) {
    await c.env.DB.prepare('DELETE FROM paragraph_notes WHERE user_id = ? AND note_key = ?').bind(sub, key).run();
    return c.json({ ok: true, noteKey: key, deleted: true });
  }

  await c.env.DB.prepare(
    `INSERT INTO paragraph_notes (user_id, note_key, content, updated_at)
     VALUES (?, ?, ?, datetime('now'))
     ON CONFLICT(user_id, note_key) DO UPDATE SET content = ?, updated_at = datetime('now')`
  )
    .bind(sub, key, content, content)
    .run();

  return c.json({ ok: true, noteKey: key, content });
});

extrasRoutes.delete('/notes/:noteKey', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const key = decodeURIComponent(c.req.param('noteKey') ?? '');
  await c.env.DB.prepare('DELETE FROM paragraph_notes WHERE user_id = ? AND note_key = ?').bind(sub, key).run();
  return c.json({ ok: true, noteKey: key });
});

// ─── XP Shop (Themes, Avatar Frames, Streak Freeze) ───────────────
extrasRoutes.get('/shop', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const [itemsRes, user] = await Promise.all([
    c.env.DB.prepare('SELECT id, item_type, name, cost_xp, color_hex, description FROM xp_shop_items ORDER BY sort_order ASC').all<{
      id: string;
      item_type: 'theme' | 'frame' | 'freeze';
      name: string;
      cost_xp: number;
      color_hex: string;
      description: string;
    }>(),
    c.env.DB.prepare(
      'SELECT xp_total, streak_freeze_remaining, selected_accent_theme, unlocked_themes_json, selected_avatar_frame, unlocked_frames_json FROM users WHERE id = ?'
    )
      .bind(sub)
      .first<{
        xp_total: number;
        streak_freeze_remaining: number;
        selected_accent_theme: string;
        unlocked_themes_json: string;
        selected_avatar_frame: string;
        unlocked_frames_json: string;
      }>(),
  ]);

  const unlockedThemes = JSON.parse(user?.unlocked_themes_json || '["Cobalt"]') as string[];
  const unlockedFrames = JSON.parse(user?.unlocked_frames_json || '["Polos"]') as string[];

  return c.json({
    xpBalance: user?.xp_total ?? 0,
    streakFreezeCount: user?.streak_freeze_remaining ?? 0,
    selectedAccentTheme: user?.selected_accent_theme ?? 'Cobalt',
    unlockedThemes,
    selectedAvatarFrame: user?.selected_avatar_frame ?? 'Polos',
    unlockedFrames,
    items: itemsRes.results.map((i) => ({
      id: i.id,
      itemType: i.item_type,
      name: i.name,
      costXp: i.cost_xp,
      colorHex: i.color_hex,
      description: i.description,
      owned:
        i.item_type === 'theme'
          ? unlockedThemes.includes(i.name)
          : i.item_type === 'frame'
            ? unlockedFrames.includes(i.name)
            : false,
    })),
  });
});

extrasRoutes.post('/shop/purchase', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{ itemId?: string }>().catch(() => null);
  if (!body?.itemId) return c.json({ error: 'ValidationError', message: 'itemId wajib diisi.' }, 400);

  const item = await c.env.DB.prepare(
    'SELECT id, item_type, name, cost_xp FROM xp_shop_items WHERE id = ?'
  )
    .bind(body.itemId)
    .first<{ id: string; item_type: 'theme' | 'frame' | 'freeze'; name: string; cost_xp: number }>();

  if (!item) return c.json({ error: 'NotFound', message: 'Item toko tidak ditemukan.' }, 404);

  const user = await c.env.DB.prepare(
    'SELECT xp_total, streak_freeze_remaining, unlocked_themes_json, unlocked_frames_json FROM users WHERE id = ?'
  )
    .bind(sub)
    .first<{
      xp_total: number;
      streak_freeze_remaining: number;
      unlocked_themes_json: string;
      unlocked_frames_json: string;
    }>();

  if (!user) return c.json({ error: 'NotFound', message: 'User tidak ditemukan.' }, 404);

  if (user.xp_total < item.cost_xp) {
    return c.json({ error: 'BadRequest', message: `XP tidak cukup. Butuh ${item.cost_xp} XP.` }, 400);
  }

  if (item.item_type === 'freeze') {
    await c.env.DB.prepare(
      `UPDATE users
       SET xp_total = xp_total - ?, streak_freeze_remaining = streak_freeze_remaining + 1, updated_at = datetime('now')
       WHERE id = ?`
    )
      .bind(item.cost_xp, sub)
      .run();
    return c.json({ ok: true, xpBalance: user.xp_total - item.cost_xp, streakFreezeCount: user.streak_freeze_remaining + 1 });
  }

  if (item.item_type === 'theme') {
    const unlocked = new Set(JSON.parse(user.unlocked_themes_json || '["Cobalt"]') as string[]);
    unlocked.add(item.name);
    await c.env.DB.prepare(
      `UPDATE users
       SET xp_total = xp_total - ?, unlocked_themes_json = ?, selected_accent_theme = ?, updated_at = datetime('now')
       WHERE id = ?`
    )
      .bind(item.cost_xp, JSON.stringify([...unlocked]), item.name, sub)
      .run();
    return c.json({ ok: true, xpBalance: user.xp_total - item.cost_xp, selectedAccentTheme: item.name, unlockedThemes: [...unlocked] });
  }

  const unlocked = new Set(JSON.parse(user.unlocked_frames_json || '["Polos"]') as string[]);
  unlocked.add(item.name);
  await c.env.DB.prepare(
    `UPDATE users
     SET xp_total = xp_total - ?, unlocked_frames_json = ?, selected_avatar_frame = ?, updated_at = datetime('now')
     WHERE id = ?`
  )
    .bind(item.cost_xp, JSON.stringify([...unlocked]), item.name, sub)
    .run();
  return c.json({ ok: true, xpBalance: user.xp_total - item.cost_xp, selectedAvatarFrame: item.name, unlockedFrames: [...unlocked] });
});

extrasRoutes.post('/shop/equip', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{ accentTheme?: string; avatarFrame?: string }>().catch(() => null);
  if (!body?.accentTheme && !body?.avatarFrame) {
    return c.json({ error: 'ValidationError', message: 'Isi accentTheme atau avatarFrame.' }, 400);
  }

  const updates: string[] = [];
  const values: unknown[] = [];
  if (body.accentTheme) {
    updates.push('selected_accent_theme = ?');
    values.push(body.accentTheme);
  }
  if (body.avatarFrame) {
    updates.push('selected_avatar_frame = ?');
    values.push(body.avatarFrame);
  }
  updates.push("updated_at = datetime('now')");
  values.push(sub);

  await c.env.DB.prepare(`UPDATE users SET ${updates.join(', ')} WHERE id = ?`).bind(...values).run();
  return c.json({ ok: true });
});

// ─── Certificates (Sertifikat & Share Card) ───────────────────────
extrasRoutes.get('/certificates', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const user = await c.env.DB.prepare(
    'SELECT display_name, completed_subjects_json FROM users WHERE id = ?'
  )
    .bind(sub)
    .first<{ display_name: string; completed_subjects_json: string }>();

  const completed = JSON.parse(user?.completed_subjects_json || '[]') as string[];

  const { results: masteredCourses } = await c.env.DB.prepare(
    `SELECT c.id, c.title,
            (SELECT COUNT(*) FROM lessons l WHERE l.course_id = c.id) AS total_lessons,
            (SELECT COUNT(*) FROM user_lesson_progress p JOIN lessons l ON l.id = p.lesson_id WHERE p.user_id = ? AND l.course_id = c.id AND p.status = 'mastered') AS done_lessons
     FROM courses c
     WHERE c.is_published = 1`
  )
    .bind(sub)
    .all<{ id: string; title: string; total_lessons: number; done_lessons: number }>();

  const unlockedSet = new Set(completed);
  for (const mc of masteredCourses) {
    if (mc.total_lessons > 0 && mc.done_lessons >= mc.total_lessons) {
      unlockedSet.add(mc.title);
    }
  }

  return c.json({
    recipientName: user?.display_name ?? '',
    completedSubjects: [...unlockedSet],
    certificates: masteredCourses.map((mc) => ({
      courseId: mc.id,
      subject: mc.title,
      unlocked: unlockedSet.has(mc.title),
      completedLessons: mc.done_lessons,
      totalLessons: mc.total_lessons,
    })),
  });
});

// ─── Hydration Cepat untuk Flutter (1 Request) ───────────────────
extrasRoutes.get('/sync/state', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const [user, settings, notes, plans, quests, unread] = await Promise.all([
    c.env.DB.prepare(
      `SELECT id, email, display_name, username, school, phone, avatar_url, study_goal, favorite_subjects_json,
              xp_total, xp_today, xp_today_date, xp_weekly, xp_monthly, daily_completed, daily_target, accuracy_percent,
              streak_days, streak_freeze_remaining, selected_accent_theme, unlocked_themes_json,
              selected_avatar_frame, unlocked_frames_json, completed_subjects_json
       FROM users WHERE id = ?`
    )
      .bind(sub)
      .first<Record<string, unknown>>(),
    c.env.DB.prepare('SELECT * FROM user_settings WHERE user_id = ?').bind(sub).first<Record<string, unknown>>(),
    c.env.DB.prepare('SELECT note_key, content FROM paragraph_notes WHERE user_id = ?')
      .bind(sub)
      .all<{ note_key: string; content: string }>(),
    c.env.DB.prepare('SELECT id, day_code, subject, topic, time, done FROM study_plans WHERE user_id = ?')
      .bind(sub)
      .all<{ id: string; day_code: string; subject: string; topic: string; time: string; done: number }>(),
    c.env.DB.prepare(
      `SELECT q.id, q.title, q.subtitle, q.target, q.reward_xp,
              COALESCE(uq.progress, 0) AS progress, COALESCE(uq.claimed, 0) AS claimed
       FROM weekly_quests q
       LEFT JOIN user_weekly_quests uq ON uq.quest_id = q.id AND uq.user_id = ?
       ORDER BY q.sort_order ASC`
    )
      .bind(sub)
      .all<Record<string, unknown>>(),
    c.env.DB.prepare(
      'SELECT COUNT(*) as count FROM notifications WHERE user_id = ? AND is_read = 0'
    )
      .bind(sub)
      .first<{ count: number }>(),
  ]);

  if (!user) return c.json({ error: 'NotFound', message: 'User tidak ditemukan.' }, 404);

  const paragraphNotes: Record<string, string> = {};
  for (const n of notes.results) paragraphNotes[n.note_key] = n.content;

  const today = getWibDateString(0);
  const isTodaySynced = !user.xp_today_date || user.xp_today_date === today;
  const effectiveXpToday = isTodaySynced ? Number(user.xp_today ?? 0) : 0;
  const effectiveDailyCompleted = isTodaySynced ? Number(user.daily_completed ?? 0) : 0;
  const levelInfo = computeLevelInfo(Number(user.xp_total ?? 0));

  return c.json({
    profile: {
      id: user.id,
      email: user.email,
      displayName: user.display_name,
      username: user.username || '',
      school: user.school || '',
      phone: user.phone || '',
      avatarUrl: user.avatar_url || '',
      studyGoal: user.study_goal,
      favoriteSubjects: JSON.parse(String(user.favorite_subjects_json || '[]')),
      totalXp: user.xp_total,
      xpToday: effectiveXpToday,
      xpWeekly: user.xp_weekly,
      xpMonthly: user.xp_monthly,
      ...levelInfo,
      dailyCompleted: effectiveDailyCompleted,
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
    },
    settings: {
      dailyReminder: Boolean(settings?.daily_reminder ?? 1),
      reminderHour: Number(settings?.reminder_hour ?? 19),
      reminderMinute: Number(settings?.reminder_minute ?? 30),
      offlineWifiOnly: Boolean(settings?.offline_wifi_only ?? 1),
      soundEffects: Boolean(settings?.sound_effects ?? 0),
      hapticFeedback: Boolean(settings?.haptic_feedback ?? 1),
      autoPlayNext: Boolean(settings?.auto_play_next ?? 1),
      dataSaverMode: Boolean(settings?.data_saver_mode ?? 0),
      twoFactor: Boolean(settings?.two_factor ?? 0),
      loginAlerts: Boolean(settings?.login_alerts ?? 1),
      showOnLeaderboard: Boolean(settings?.show_on_leaderboard ?? 1),
      shareProgress: Boolean(settings?.share_progress ?? 1),
      homeWidgetEnabled: Boolean(settings?.home_widget_enabled ?? 0),
      galleryAccessGranted: Boolean(settings?.gallery_access_granted ?? 0),
      selectedLanguage: String(settings?.selected_language ?? 'Bahasa Indonesia'),
    },
    paragraphNotes,
    studyPlans: plans.results.map((p) => ({
      id: p.id,
      dayCode: p.day_code,
      subject: p.subject,
      topic: p.topic,
      time: p.time,
      done: Boolean(p.done),
    })),
    weeklyQuests: quests.results.map((q) => ({
      id: q.id,
      title: q.title,
      subtitle: q.subtitle,
      progress: q.progress,
      target: q.target,
      rewardXp: q.reward_xp,
      claimed: Boolean(q.claimed),
    })),
  });
});
