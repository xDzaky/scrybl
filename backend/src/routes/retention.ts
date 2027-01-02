import { Hono } from 'hono';
import { awardXpAndProgress, computeLevelInfo } from '../lib/progression';
import { requireAuth, type AppEnv } from '../middleware/auth';

export const retentionRoutes = new Hono<AppEnv>();

// ─── Streak ──────────────────────────────────────────────────────
retentionRoutes.get('/streak', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const user = await c.env.DB.prepare(
    `SELECT streak_days, streak_freeze_remaining, streak_protected, recovery_progress, recovery_target
     FROM users WHERE id = ?`
  )
    .bind(sub)
    .first<{
      streak_days: number;
      streak_freeze_remaining: number;
      streak_protected: number;
      recovery_progress: number;
      recovery_target: number;
    }>();

  if (!user) {
    return c.json({ error: 'NotFound', message: 'User tidak ditemukan.' }, 404);
  }

  return c.json({
    streakDays: user.streak_days,
    freezeRemaining: user.streak_freeze_remaining,
    isProtected: Boolean(user.streak_protected),
    recoveryMission: {
      progress: user.recovery_progress,
      target: user.recovery_target,
    },
  });
});

retentionRoutes.post('/streak/freeze', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const user = await c.env.DB.prepare('SELECT streak_freeze_remaining FROM users WHERE id = ?')
    .bind(sub)
    .first<{ streak_freeze_remaining: number }>();

  if (!user || user.streak_freeze_remaining <= 0) {
    return c.json({ error: 'BadRequest', message: 'Kuota Streak Freeze bulan ini sudah habis.' }, 400);
  }

  await c.env.DB.prepare(
    `UPDATE users
     SET streak_freeze_remaining = streak_freeze_remaining - 1,
         streak_protected = 1,
         updated_at = datetime('now')
     WHERE id = ?`
  )
    .bind(sub)
    .run();

  return c.json({
    ok: true,
    freezeRemaining: user.streak_freeze_remaining - 1,
    isProtected: true,
  });
});

retentionRoutes.post('/streak/recovery', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{ completedQuestions?: number }>().catch(() => ({ completedQuestions: 1 }));
  const delta = Math.max(1, body?.completedQuestions ?? 1);

  const user = await c.env.DB.prepare('SELECT recovery_progress, recovery_target FROM users WHERE id = ?')
    .bind(sub)
    .first<{ recovery_progress: number; recovery_target: number }>();
  if (!user) return c.json({ error: 'NotFound', message: 'User tidak ditemukan.' }, 404);

  const nextProgress = Math.min(user.recovery_target, user.recovery_progress + delta);
  const completed = nextProgress >= user.recovery_target;

  await c.env.DB.prepare(
    `UPDATE users
     SET recovery_progress = ?,
         streak_protected = CASE WHEN ? = 1 THEN 1 ELSE streak_protected END,
         updated_at = datetime('now')
     WHERE id = ?`
  )
    .bind(nextProgress, completed ? 1 : 0, sub)
    .run();

  return c.json({
    ok: true,
    progress: nextProgress,
    target: user.recovery_target,
    streakRecovered: completed,
  });
});

// ─── Focus Sessions (25/5 Pomodoro) ──────────────────────────────
retentionRoutes.get('/focus-sessions', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const { results } = await c.env.DB.prepare(
    `SELECT id, duration_minutes, break_minutes, topic, completed, xp_earned, created_at
     FROM focus_sessions WHERE user_id = ? ORDER BY created_at DESC LIMIT 20`
  )
    .bind(sub)
    .all();

  return c.json({ sessions: results });
});

retentionRoutes.post('/focus-sessions', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{
    durationMinutes?: number;
    breakMinutes?: number;
    topic?: string;
    completed?: boolean;
  }>().catch(() => null);

  const duration = Math.max(5, Math.min(120, body?.durationMinutes ?? 25));
  const breakMin = Math.max(1, Math.min(30, body?.breakMinutes ?? 5));
  const completed = body?.completed !== false;
  const xpEarned = completed ? Math.round(duration) : 5;
  const id = crypto.randomUUID();

  await c.env.DB.prepare(
    `INSERT INTO focus_sessions (id, user_id, duration_minutes, break_minutes, topic, completed, xp_earned)
     VALUES (?, ?, ?, ?, ?, ?, ?)`
  )
    .bind(id, sub, duration, breakMin, body?.topic?.trim() || 'Sesi Fokus 25/5', completed ? 1 : 0, xpEarned)
    .run();

  const progression = await awardXpAndProgress(c.env.DB, sub, {
    xpDelta: xpEarned,
    incrementDaily: completed,
    activity: 'focus',
  });

  return c.json({ id, ok: true, xpEarned, progression }, 201);
});

// ─── Study Buddy 1v1 ─────────────────────────────────────────────
retentionRoutes.get('/study-buddy/challenges', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const { results } = await c.env.DB.prepare(
    `SELECT id, opponent_name, opponent_initials, topic, question_count,
            challenger_score, opponent_score, status, xp_reward, created_at
     FROM study_buddy_challenges
     WHERE challenger_id = ?
     ORDER BY created_at DESC LIMIT 10`
  )
    .bind(sub)
    .all<Record<string, unknown>>();

  return c.json({
    challenges: results.map((ch) => ({
      id: ch.id,
      opponentName: ch.opponent_name,
      opponentInitials: ch.opponent_initials,
      topic: ch.topic,
      questionCount: ch.question_count,
      challengerScore: ch.challenger_score,
      opponentScore: ch.opponent_score,
      status: ch.status,
      xpReward: ch.xp_reward,
    })),
  });
});

retentionRoutes.post('/study-buddy/challenges', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{
    opponentName?: string;
    topic?: string;
    questionCount?: number;
  }>().catch(() => null);

  const opponentName = body?.opponentName?.trim() || 'Rafi';
  const initials = opponentName
    .split(/\s+/)
    .map((p) => p[0] ?? '')
    .join('')
    .slice(0, 2)
    .toUpperCase();
  const id = crypto.randomUUID();

  await c.env.DB.prepare(
    `INSERT INTO study_buddy_challenges (id, challenger_id, opponent_name, opponent_initials, topic, question_count)
     VALUES (?, ?, ?, ?, ?, ?)`
  )
    .bind(id, sub, opponentName, initials || 'SB', body?.topic?.trim() || 'Fungsi Kuadrat', body?.questionCount ?? 5)
    .run();

  return c.json({ id, ok: true }, 201);
});

retentionRoutes.post('/study-buddy/challenges/:id/complete', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const id = c.req.param('id');
  const body = await c.req.json<{ challengerScore?: number; opponentScore?: number }>().catch(() => null);

  const challenge = await c.env.DB.prepare(
    'SELECT id, xp_reward, status FROM study_buddy_challenges WHERE id = ? AND challenger_id = ?'
  )
    .bind(id, sub)
    .first<{ id: string; xp_reward: number; status: string }>();

  if (!challenge) {
    return c.json({ error: 'NotFound', message: 'Tantangan Study Buddy tidak ditemukan.' }, 404);
  }
  if (challenge.status === 'completed') {
    return c.json({ ok: true, id, alreadyCompleted: true, xpEarned: 0 });
  }

  const cScore = Math.max(0, Math.round(body?.challengerScore ?? 5));
  const oScore = Math.max(0, Math.round(body?.opponentScore ?? 3));

  await c.env.DB.prepare(
    `UPDATE study_buddy_challenges
     SET challenger_score = ?, opponent_score = ?, status = 'completed'
     WHERE id = ? AND challenger_id = ?`
  )
    .bind(cScore, oScore, id, sub)
    .run();

  const progression = await awardXpAndProgress(c.env.DB, sub, {
    xpDelta: challenge.xp_reward,
    incrementDaily: true,
    activity: 'buddy',
  });

  return c.json({
    ok: true,
    id,
    challengerScore: cScore,
    opponentScore: oScore,
    xpEarned: challenge.xp_reward,
    progression,
  });
});

// ─── Leaderboard ─────────────────────────────────────────────────
retentionRoutes.get('/leaderboard', async (c) => {
  const period = c.req.query('period') === 'monthly' ? 'monthly' : 'weekly';
  const xpCol = period === 'monthly' ? 'xp_monthly' : 'xp_weekly';

  const { results } = await c.env.DB.prepare(
    `SELECT u.id, u.display_name, u.${xpCol} AS xp, u.xp_total, u.streak_days
     FROM users u
     LEFT JOIN user_settings s ON s.user_id = u.id
     WHERE COALESCE(s.show_on_leaderboard, 1) = 1
     ORDER BY u.${xpCol} DESC
     LIMIT 20`
  ).all<{ id: string; display_name: string; xp: number; xp_total: number; streak_days: number }>();

  return c.json({
    period,
    league: 'Liga Cobalt',
    ranks: results.map((r, i) => {
      const parts = r.display_name.trim().split(/\s+/).filter(Boolean);
      const initials =
        parts.length >= 2
          ? `${parts[0][0]}${parts[parts.length - 1][0]}`.toUpperCase()
          : r.display_name.slice(0, 2).toUpperCase();
      const levelInfo = computeLevelInfo(r.xp_total);
      return {
        rank: i + 1,
        userId: r.id,
        name: r.display_name,
        initials,
        xp: r.xp,
        xpTotal: r.xp_total,
        level: levelInfo.level,
        rankTitle: levelInfo.rankTitle,
        streak: r.streak_days,
      };
    }),
  });
});

// ─── Bookmarks ───────────────────────────────────────────────────
retentionRoutes.get('/bookmarks', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const category = c.req.query('category');
  const query =
    category && category !== 'Semua'
      ? c.env.DB.prepare('SELECT * FROM bookmarks WHERE user_id = ? AND category = ? ORDER BY created_at DESC').bind(sub, category)
      : c.env.DB.prepare('SELECT * FROM bookmarks WHERE user_id = ? ORDER BY created_at DESC').bind(sub);

  const { results } = await query.all<Record<string, unknown>>();
  return c.json({
    bookmarks: results.map((b) => ({
      id: b.id,
      lessonId: b.lesson_id,
      category: b.category,
      subject: b.subject,
      title: b.title,
      preview: b.preview,
      aruPose: b.aru_pose,
    })),
  });
});

retentionRoutes.post('/bookmarks', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{
    lessonId?: string;
    category?: string;
    subject?: string;
    title?: string;
    preview?: string;
    aruPose?: string;
  }>().catch(() => null);

  if (!body?.subject || !body?.title) {
    return c.json({ error: 'ValidationError', message: 'subject dan title wajib diisi.' }, 400);
  }

  const id = crypto.randomUUID();
  await c.env.DB.prepare(
    `INSERT INTO bookmarks (id, user_id, lesson_id, category, subject, title, preview, aru_pose)
     VALUES (?, ?, ?, ?, ?, ?, ?, ?)`
  )
    .bind(
      id,
      sub,
      body.lessonId ?? null,
      body.category ?? 'Materi Teks',
      body.subject,
      body.title,
      body.preview ?? '',
      body.aruPose ?? 'defaultPose'
    )
    .run();

  return c.json({ id, ok: true }, 201);
});

retentionRoutes.delete('/bookmarks/:id', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const id = c.req.param('id');
  await c.env.DB.prepare('DELETE FROM bookmarks WHERE id = ? AND user_id = ?').bind(id, sub).run();
  return c.json({ ok: true, id });
});

// ─── Notifications ───────────────────────────────────────────────
retentionRoutes.get('/notifications', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const { results } = await c.env.DB.prepare(
    'SELECT id, title, body, type, is_read, created_at FROM notifications WHERE user_id = ? ORDER BY created_at DESC LIMIT 30'
  )
    .bind(sub)
    .all<Record<string, unknown>>();

  return c.json({
    notifications: results.map((n) => ({
      id: n.id,
      title: n.title,
      body: n.body,
      type: n.type,
      isRead: Boolean(n.is_read),
      createdAt: n.created_at,
    })),
  });
});

retentionRoutes.post('/notifications/:id/read', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const id = c.req.param('id');
  await c.env.DB.prepare('UPDATE notifications SET is_read = 1 WHERE id = ? AND user_id = ?')
    .bind(id, sub)
    .run();
  const unread = await c.env.DB.prepare(
    'SELECT COUNT(*) as count FROM notifications WHERE user_id = ? AND is_read = 0'
  )
    .bind(sub)
    .first<{ count: number }>();
  return c.json({ ok: true, id, unreadNotifications: unread?.count ?? 0 });
});

retentionRoutes.post('/notifications/read-all', requireAuth, async (c) => {
  const { sub } = c.get('user');
  await c.env.DB.prepare('UPDATE notifications SET is_read = 1 WHERE user_id = ?').bind(sub).run();
  return c.json({ ok: true, unreadNotifications: 0 });
});
