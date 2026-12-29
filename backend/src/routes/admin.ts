import { Hono } from 'hono';
import { requireAdmin, type AppEnv } from '../middleware/auth';

export const adminRoutes = new Hono<AppEnv>();

adminRoutes.use('/admin/*', requireAdmin);

// ─── Dashboard Overview & Analytics ──────────────────────────────
adminRoutes.get('/admin/stats', async (c) => {
  const [
    users,
    courses,
    lessons,
    exams,
    attempts,
    mistakes,
    focusSessions,
    bookmarks,
    lessonTypes,
    courseBreakdown,
    topStudents,
    recentAttempts,
  ] = await Promise.all([
    c.env.DB.prepare('SELECT COUNT(*) AS count FROM users').first<{ count: number }>(),
    c.env.DB.prepare('SELECT COUNT(*) AS count, SUM(CASE WHEN is_published = 1 THEN 1 ELSE 0 END) AS published FROM courses').first<{ count: number; published: number }>(),
    c.env.DB.prepare('SELECT COUNT(*) AS count FROM lessons').first<{ count: number }>(),
    c.env.DB.prepare('SELECT COUNT(*) AS count FROM exams').first<{ count: number }>(),
    c.env.DB.prepare('SELECT COUNT(*) AS count, COALESCE(AVG(score), 0) AS avg_score FROM exam_attempts').first<{ count: number; avg_score: number }>(),
    c.env.DB.prepare('SELECT COUNT(*) AS total, SUM(CASE WHEN is_resolved = 1 THEN 1 ELSE 0 END) AS resolved, SUM(CASE WHEN is_due_today = 1 AND is_resolved = 0 THEN 1 ELSE 0 END) AS due_today FROM mistakes').first<{ total: number; resolved: number; due_today: number }>(),
    c.env.DB.prepare('SELECT COUNT(*) AS count, COALESCE(SUM(duration_minutes), 0) AS total_minutes FROM focus_sessions').first<{ count: number; total_minutes: number }>(),
    c.env.DB.prepare('SELECT COUNT(*) AS count FROM bookmarks').first<{ count: number }>(),
    c.env.DB.prepare("SELECT type, COUNT(*) AS count FROM lessons GROUP BY type").all<{ type: string; count: number }>(),
    c.env.DB.prepare(
      `SELECT c.id, c.title, c.aru_pose, c.is_published,
              (SELECT COUNT(*) FROM lessons l WHERE l.course_id = c.id) AS lesson_count
       FROM courses c
       ORDER BY c.sort_order ASC`
    ).all<{ id: string; title: string; aru_pose: string; is_published: number; lesson_count: number }>(),
    c.env.DB.prepare(
      `SELECT u.id, u.display_name, u.email, u.role, u.xp_weekly, u.xp_monthly, u.xp_total, u.streak_days,
              (SELECT COUNT(*) FROM user_lesson_progress p WHERE p.user_id = u.id AND p.status = 'mastered') AS lessons_done,
              (SELECT COUNT(*) FROM exam_attempts a WHERE a.user_id = u.id) AS exams_taken
       FROM users u
       ORDER BY u.xp_total DESC, u.streak_days DESC
       LIMIT 6`
    ).all<Record<string, unknown>>(),
    c.env.DB.prepare(
      `SELECT a.id, a.score, a.correct_count, a.total_questions, a.weak_topic, a.created_at,
              u.display_name AS user_name, e.title AS exam_title
       FROM exam_attempts a
       JOIN users u ON u.id = a.user_id
       JOIN exams e ON e.id = a.exam_id
       ORDER BY a.created_at DESC
       LIMIT 8`
    ).all<Record<string, unknown>>(),
  ]);

  const textLessons = lessonTypes.results.find((r) => r.type === 'text')?.count ?? 0;
  const videoLessons = lessonTypes.results.find((r) => r.type === 'video')?.count ?? 0;

  return c.json({
    totalUsers: users?.count ?? 0,
    totalCourses: courses?.count ?? 0,
    publishedCourses: Number(courses?.published ?? 0),
    totalLessons: lessons?.count ?? 0,
    textLessons,
    videoLessons,
    totalExams: exams?.count ?? 0,
    totalExamAttempts: attempts?.count ?? 0,
    averageExamScore: Math.round(Number(attempts?.avg_score ?? 0)),
    totalMistakes: mistakes?.total ?? 0,
    resolvedMistakes: Number(mistakes?.resolved ?? 0),
    dueMistakes: Number(mistakes?.due_today ?? 0),
    totalFocusSessions: focusSessions?.count ?? 0,
    totalFocusMinutes: Number(focusSessions?.total_minutes ?? 0),
    totalBookmarks: bookmarks?.count ?? 0,
    courseBreakdown: courseBreakdown.results.map((r) => ({
      id: r.id,
      title: r.title,
      aruPose: r.aru_pose,
      isPublished: Boolean(r.is_published),
      lessonCount: r.lesson_count,
    })),
    topStudents: topStudents.results.map((u) => ({
      id: u.id,
      displayName: u.display_name,
      email: u.email,
      role: u.role,
      xpWeekly: u.xp_weekly,
      xpMonthly: u.xp_monthly,
      xpTotal: u.xp_total,
      streakDays: u.streak_days,
      lessonsDone: u.lessons_done,
      examsTaken: u.exams_taken,
    })),
    recentAttempts: recentAttempts.results,
  });
});

// ─── Users Management ────────────────────────────────────────────
adminRoutes.get('/admin/users', async (c) => {
  const { results } = await c.env.DB.prepare(
    `SELECT u.id, u.email, u.display_name, u.study_goal, u.role,
            u.xp_weekly, u.xp_monthly, u.xp_total, u.streak_days,
            u.streak_freeze_remaining, u.created_at,
            (SELECT COUNT(*) FROM exam_attempts a WHERE a.user_id = u.id) AS exam_count,
            (SELECT COUNT(*) FROM mistakes m WHERE m.user_id = u.id AND m.is_resolved = 0) AS active_mistakes
     FROM users u
     ORDER BY u.created_at DESC
     LIMIT 200`
  ).all();

  return c.json({ users: results });
});

adminRoutes.patch('/admin/users/:id', async (c) => {
  const id = c.req.param('id');
  const body = await c.req.json<{
    displayName?: string;
    studyGoal?: string;
    role?: 'student' | 'admin';
    xpTotal?: number;
    streakDays?: number;
  }>().catch(() => null);

  if (!body) return c.json({ error: 'ValidationError', message: 'Body JSON tidak valid.' }, 400);
  if (body.role && body.role !== 'student' && body.role !== 'admin') {
    return c.json({ error: 'ValidationError', message: 'role harus student atau admin.' }, 400);
  }

  await c.env.DB.prepare(
    `UPDATE users
     SET display_name = COALESCE(?, display_name),
         study_goal = COALESCE(?, study_goal),
         role = COALESCE(?, role),
         xp_total = COALESCE(?, xp_total),
         streak_days = COALESCE(?, streak_days),
         updated_at = datetime('now')
     WHERE id = ?`
  )
    .bind(
      body.displayName?.trim() || null,
      body.studyGoal?.trim() || null,
      body.role ?? null,
      typeof body.xpTotal === 'number' ? body.xpTotal : null,
      typeof body.streakDays === 'number' ? body.streakDays : null,
      id
    )
    .run();

  return c.json({ id, ok: true });
});

adminRoutes.delete('/admin/users/:id', async (c) => {
  const id = c.req.param('id');
  await c.env.DB.prepare('DELETE FROM users WHERE id = ?').bind(id).run();
  return c.json({ id, ok: true });
});

// ─── CRUD Mata Pelajaran (Courses) ───────────────────────────────
adminRoutes.get('/admin/courses', async (c) => {
  const { results } = await c.env.DB.prepare(
    `SELECT c.id, c.title, c.subtitle, c.aru_pose, c.sort_order, c.is_published, c.created_at,
            (SELECT COUNT(*) FROM lessons l WHERE l.course_id = c.id) AS lesson_count
     FROM courses c
     ORDER BY c.sort_order ASC, c.created_at ASC`
  ).all<Record<string, unknown>>();

  return c.json({
    courses: results.map((r) => ({
      id: r.id,
      title: r.title,
      subtitle: r.subtitle,
      aruPose: r.aru_pose,
      sortOrder: r.sort_order,
      isPublished: Boolean(r.is_published),
      lessonCount: r.lesson_count,
      createdAt: r.created_at,
    })),
  });
});

adminRoutes.post('/admin/courses', async (c) => {
  const body = await c.req.json<{
    id?: string;
    title?: string;
    subtitle?: string;
    aruPose?: string;
    sortOrder?: number;
    isPublished?: boolean;
  }>().catch(() => null);

  if (!body?.title?.trim() || !body?.subtitle?.trim()) {
    return c.json({ error: 'ValidationError', message: 'title dan subtitle wajib diisi.' }, 400);
  }

  const id = body.id?.trim() || `course-${crypto.randomUUID().slice(0, 8)}`;
  await c.env.DB.prepare(
    'INSERT INTO courses (id, title, subtitle, aru_pose, sort_order, is_published) VALUES (?, ?, ?, ?, ?, ?)'
  )
    .bind(
      id,
      body.title.trim(),
      body.subtitle.trim(),
      body.aruPose?.trim() || 'defaultPose',
      body.sortOrder ?? 99,
      body.isPublished === false ? 0 : 1
    )
    .run();

  return c.json({ id, ok: true }, 201);
});

adminRoutes.put('/admin/courses/:id', async (c) => {
  const id = c.req.param('id');
  const body = await c.req.json<{
    title?: string;
    subtitle?: string;
    aruPose?: string;
    sortOrder?: number;
    isPublished?: boolean;
  }>().catch(() => null);

  if (!body) return c.json({ error: 'ValidationError', message: 'Body JSON tidak valid.' }, 400);

  await c.env.DB.prepare(
    `UPDATE courses
     SET title = COALESCE(?, title),
         subtitle = COALESCE(?, subtitle),
         aru_pose = COALESCE(?, aru_pose),
         sort_order = COALESCE(?, sort_order),
         is_published = COALESCE(?, is_published)
     WHERE id = ?`
  )
    .bind(
      body.title ?? null,
      body.subtitle ?? null,
      body.aruPose ?? null,
      body.sortOrder ?? null,
      typeof body.isPublished === 'boolean' ? (body.isPublished ? 1 : 0) : null,
      id
    )
    .run();

  return c.json({ id, ok: true });
});

adminRoutes.delete('/admin/courses/:id', async (c) => {
  const id = c.req.param('id');
  await c.env.DB.prepare('DELETE FROM courses WHERE id = ?').bind(id).run();
  return c.json({ id, ok: true });
});

// ─── CRUD Materi (Lessons) ───────────────────────────────────────
adminRoutes.get('/admin/lessons', async (c) => {
  const courseId = c.req.query('courseId');
  const query = courseId
    ? c.env.DB.prepare(
        `SELECT l.*, c.title AS course_title
         FROM lessons l
         JOIN courses c ON c.id = l.course_id
         WHERE l.course_id = ?
         ORDER BY l.sort_order ASC`
      ).bind(courseId)
    : c.env.DB.prepare(
        `SELECT l.*, c.title AS course_title
         FROM lessons l
         JOIN courses c ON c.id = l.course_id
         ORDER BY c.sort_order ASC, l.sort_order ASC`
      );

  const { results } = await query.all<Record<string, unknown>>();
  return c.json({
    lessons: results.map((l) => ({
      id: l.id,
      courseId: l.course_id,
      courseTitle: l.course_title,
      title: l.title,
      subtitle: l.subtitle,
      type: l.type,
      bodyMarkdown: l.body_markdown,
      formula: l.formula,
      highlightText: l.highlight_text,
      tapExplainAnalogy: l.tap_explain_analogy,
      aruHint: l.aru_hint,
      videoUrl: l.video_url,
      sortOrder: l.sort_order,
      xpReward: l.xp_reward,
      createdAt: l.created_at,
    })),
  });
});

adminRoutes.post('/admin/lessons', async (c) => {
  const body = await c.req.json<{
    id?: string;
    courseId?: string;
    title?: string;
    subtitle?: string;
    type?: 'text' | 'video';
    bodyMarkdown?: string;
    formula?: string;
    highlightText?: string;
    tapExplainAnalogy?: string;
    aruHint?: string;
    videoUrl?: string;
    sortOrder?: number;
    xpReward?: number;
  }>().catch(() => null);

  if (!body?.courseId || !body?.title?.trim()) {
    return c.json({ error: 'ValidationError', message: 'courseId dan title wajib diisi.' }, 400);
  }

  const id = body.id?.trim() || `lesson-${crypto.randomUUID().slice(0, 8)}`;
  await c.env.DB.prepare(
    `INSERT INTO lessons (id, course_id, title, subtitle, type, body_markdown, formula, highlight_text, tap_explain_analogy, aru_hint, video_url, sort_order, xp_reward)
     VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`
  )
    .bind(
      id,
      body.courseId,
      body.title.trim(),
      body.subtitle ?? '',
      body.type === 'video' ? 'video' : 'text',
      body.bodyMarkdown ?? '',
      body.formula ?? '',
      body.highlightText ?? '',
      body.tapExplainAnalogy ?? '',
      body.aruHint ?? '',
      body.videoUrl ?? '',
      body.sortOrder ?? 1,
      body.xpReward ?? 30
    )
    .run();

  return c.json({ id, ok: true }, 201);
});

adminRoutes.put('/admin/lessons/:id', async (c) => {
  const id = c.req.param('id');
  const body = await c.req.json<{
    courseId?: string;
    title?: string;
    subtitle?: string;
    type?: 'text' | 'video';
    bodyMarkdown?: string;
    formula?: string;
    highlightText?: string;
    tapExplainAnalogy?: string;
    aruHint?: string;
    videoUrl?: string;
    sortOrder?: number;
    xpReward?: number;
  }>().catch(() => null);

  if (!body) return c.json({ error: 'ValidationError', message: 'Body JSON tidak valid.' }, 400);

  await c.env.DB.prepare(
    `UPDATE lessons
     SET course_id = COALESCE(?, course_id),
         title = COALESCE(?, title),
         subtitle = COALESCE(?, subtitle),
         type = COALESCE(?, type),
         body_markdown = COALESCE(?, body_markdown),
         formula = COALESCE(?, formula),
         highlight_text = COALESCE(?, highlight_text),
         tap_explain_analogy = COALESCE(?, tap_explain_analogy),
         aru_hint = COALESCE(?, aru_hint),
         video_url = COALESCE(?, video_url),
         sort_order = COALESCE(?, sort_order),
         xp_reward = COALESCE(?, xp_reward)
     WHERE id = ?`
  )
    .bind(
      body.courseId ?? null,
      body.title ?? null,
      body.subtitle ?? null,
      body.type ?? null,
      body.bodyMarkdown ?? null,
      body.formula ?? null,
      body.highlightText ?? null,
      body.tapExplainAnalogy ?? null,
      body.aruHint ?? null,
      body.videoUrl ?? null,
      body.sortOrder ?? null,
      body.xpReward ?? null,
      id
    )
    .run();

  return c.json({ id, ok: true });
});

adminRoutes.delete('/admin/lessons/:id', async (c) => {
  const id = c.req.param('id');
  await c.env.DB.prepare('DELETE FROM lessons WHERE id = ?').bind(id).run();
  return c.json({ id, ok: true });
});

// ─── CRUD Ujian & Soal Ujian ─────────────────────────────────────
adminRoutes.get('/admin/exams', async (c) => {
  const { results } = await c.env.DB.prepare(
    `SELECT e.id, e.course_id, c.title AS course_title, e.title, e.description, e.duration_minutes, e.created_at,
            (SELECT COUNT(*) FROM exam_questions q WHERE q.exam_id = e.id) AS question_count,
            (SELECT COUNT(*) FROM exam_attempts a WHERE a.exam_id = e.id) AS attempt_count,
            (SELECT COALESCE(AVG(score), 0) FROM exam_attempts a WHERE a.exam_id = e.id) AS avg_score
     FROM exams e
     LEFT JOIN courses c ON c.id = e.course_id
     ORDER BY e.created_at DESC`
  ).all<Record<string, unknown>>();

  return c.json({
    exams: results.map((e) => ({
      id: e.id,
      courseId: e.course_id,
      courseTitle: e.course_title,
      title: e.title,
      description: e.description,
      durationMinutes: e.duration_minutes,
      questionCount: e.question_count,
      attemptCount: e.attempt_count,
      avgScore: Math.round(Number(e.avg_score ?? 0)),
      createdAt: e.created_at,
    })),
  });
});

adminRoutes.post('/admin/exams', async (c) => {
  const body = await c.req.json<{
    id?: string;
    courseId?: string;
    title?: string;
    description?: string;
    durationMinutes?: number;
  }>().catch(() => null);

  if (!body?.title?.trim()) {
    return c.json({ error: 'ValidationError', message: 'title wajib diisi.' }, 400);
  }

  const id = body.id?.trim() || `exam-${crypto.randomUUID().slice(0, 8)}`;
  await c.env.DB.prepare(
    'INSERT INTO exams (id, course_id, title, description, duration_minutes) VALUES (?, ?, ?, ?, ?)'
  )
    .bind(id, body.courseId || null, body.title.trim(), body.description ?? '', body.durationMinutes ?? 20)
    .run();

  return c.json({ id, ok: true }, 201);
});

adminRoutes.put('/admin/exams/:id', async (c) => {
  const id = c.req.param('id');
  const body = await c.req.json<{
    courseId?: string;
    title?: string;
    description?: string;
    durationMinutes?: number;
  }>().catch(() => null);

  if (!body) return c.json({ error: 'ValidationError', message: 'Body JSON tidak valid.' }, 400);

  await c.env.DB.prepare(
    `UPDATE exams
     SET course_id = COALESCE(?, course_id),
         title = COALESCE(?, title),
         description = COALESCE(?, description),
         duration_minutes = COALESCE(?, duration_minutes)
     WHERE id = ?`
  )
    .bind(body.courseId ?? null, body.title ?? null, body.description ?? null, body.durationMinutes ?? null, id)
    .run();

  return c.json({ id, ok: true });
});

adminRoutes.delete('/admin/exams/:id', async (c) => {
  const id = c.req.param('id');
  await c.env.DB.prepare('DELETE FROM exams WHERE id = ?').bind(id).run();
  return c.json({ id, ok: true });
});

adminRoutes.get('/admin/exams/:id/questions', async (c) => {
  const examId = c.req.param('id');
  const { results } = await c.env.DB.prepare(
    `SELECT id, exam_id, question_number, topic, question, options_json, correct_index, explanation
     FROM exam_questions
     WHERE exam_id = ?
     ORDER BY question_number ASC`
  )
    .bind(examId)
    .all<{
      id: string;
      exam_id: string;
      question_number: number;
      topic: string;
      question: string;
      options_json: string;
      correct_index: number;
      explanation: string;
    }>();

  return c.json({
    questions: results.map((q) => ({
      id: q.id,
      examId: q.exam_id,
      questionNumber: q.question_number,
      topic: q.topic,
      question: q.question,
      options: JSON.parse(q.options_json) as string[],
      correctIndex: q.correct_index,
      explanation: q.explanation,
    })),
  });
});

adminRoutes.post('/admin/exams/:id/questions', async (c) => {
  const examId = c.req.param('id');
  const body = await c.req.json<{
    questionNumber?: number;
    topic?: string;
    question?: string;
    options?: string[];
    correctIndex?: number;
    explanation?: string;
  }>().catch(() => null);

  if (!body?.topic || !body?.question || !Array.isArray(body?.options) || typeof body?.correctIndex !== 'number') {
    return c.json(
      { error: 'ValidationError', message: 'topic, question, options (array), dan correctIndex wajib diisi.' },
      400
    );
  }

  const id = crypto.randomUUID();
  await c.env.DB.prepare(
    `INSERT INTO exam_questions (id, exam_id, question_number, topic, question, options_json, correct_index, explanation)
     VALUES (?, ?, ?, ?, ?, ?, ?, ?)`
  )
    .bind(
      id,
      examId,
      body.questionNumber ?? 1,
      body.topic,
      body.question,
      JSON.stringify(body.options),
      body.correctIndex,
      body.explanation ?? ''
    )
    .run();

  return c.json({ id, examId, ok: true }, 201);
});

adminRoutes.put('/admin/questions/:id', async (c) => {
  const id = c.req.param('id');
  const body = await c.req.json<{
    questionNumber?: number;
    topic?: string;
    question?: string;
    options?: string[];
    correctIndex?: number;
    explanation?: string;
  }>().catch(() => null);

  if (!body) return c.json({ error: 'ValidationError', message: 'Body JSON tidak valid.' }, 400);

  await c.env.DB.prepare(
    `UPDATE exam_questions
     SET question_number = COALESCE(?, question_number),
         topic = COALESCE(?, topic),
         question = COALESCE(?, question),
         options_json = COALESCE(?, options_json),
         correct_index = COALESCE(?, correct_index),
         explanation = COALESCE(?, explanation)
     WHERE id = ?`
  )
    .bind(
      body.questionNumber ?? null,
      body.topic ?? null,
      body.question ?? null,
      Array.isArray(body.options) ? JSON.stringify(body.options) : null,
      typeof body.correctIndex === 'number' ? body.correctIndex : null,
      body.explanation ?? null,
      id
    )
    .run();

  return c.json({ id, ok: true });
});

adminRoutes.delete('/admin/questions/:id', async (c) => {
  const id = c.req.param('id');
  await c.env.DB.prepare('DELETE FROM exam_questions WHERE id = ?').bind(id).run();
  return c.json({ id, ok: true });
});

// ─── Mistake Vault & Activity Monitoring ─────────────────────────
adminRoutes.get('/admin/mistakes', async (c) => {
  const { results } = await c.env.DB.prepare(
    `SELECT m.id, m.subject, m.chapter, m.question_preview, m.user_answer, m.correct_answer,
            m.aru_explanation, m.review_label, m.is_due_today, m.is_resolved, m.created_at,
            u.display_name AS user_name, u.email AS user_email
     FROM mistakes m
     JOIN users u ON u.id = m.user_id
     ORDER BY m.created_at DESC
     LIMIT 100`
  ).all();

  return c.json({ mistakes: results });
});

adminRoutes.delete('/admin/mistakes/:id', async (c) => {
  const id = c.req.param('id');
  await c.env.DB.prepare('DELETE FROM mistakes WHERE id = ?').bind(id).run();
  return c.json({ id, ok: true });
});

adminRoutes.get('/admin/activity', async (c) => {
  const [attempts, focus, challenges] = await Promise.all([
    c.env.DB.prepare(
      `SELECT a.id, a.score, a.correct_count, a.total_questions, a.duration_seconds, a.weak_topic, a.created_at,
              u.display_name AS user_name, e.title AS exam_title
       FROM exam_attempts a
       JOIN users u ON u.id = a.user_id
       JOIN exams e ON e.id = a.exam_id
       ORDER BY a.created_at DESC LIMIT 30`
    ).all(),
    c.env.DB.prepare(
      `SELECT f.id, f.duration_minutes, f.break_minutes, f.topic, f.completed, f.xp_earned, f.created_at,
              u.display_name AS user_name
       FROM focus_sessions f
       JOIN users u ON u.id = f.user_id
       ORDER BY f.created_at DESC LIMIT 30`
    ).all(),
    c.env.DB.prepare(
      `SELECT ch.id, ch.opponent_name, ch.topic, ch.challenger_score, ch.opponent_score, ch.status, ch.xp_reward, ch.created_at,
              u.display_name AS challenger_name
       FROM study_buddy_challenges ch
       JOIN users u ON u.id = ch.challenger_id
       ORDER BY ch.created_at DESC LIMIT 30`
    ).all(),
  ]);

  return c.json({
    examAttempts: attempts.results,
    focusSessions: focus.results,
    studyBuddyChallenges: challenges.results,
  });
});

// ─── Broadcast Notifikasi ────────────────────────────────────────
adminRoutes.post('/admin/notifications/broadcast', async (c) => {
  const body = await c.req.json<{
    title?: string;
    body?: string;
    type?: string;
    userId?: string;
  }>().catch(() => null);

  if (!body?.title?.trim() || !body?.body?.trim()) {
    return c.json({ error: 'ValidationError', message: 'title dan body wajib diisi.' }, 400);
  }

  if (body.userId?.trim()) {
    const id = crypto.randomUUID();
    await c.env.DB.prepare(
      'INSERT INTO notifications (id, user_id, title, body, type) VALUES (?, ?, ?, ?, ?)'
    )
      .bind(id, body.userId.trim(), body.title.trim(), body.body.trim(), body.type?.trim() || 'announcement')
      .run();
    return c.json({ ok: true, sentCount: 1 }, 201);
  }

  const { results: users } = await c.env.DB.prepare('SELECT id FROM users').all<{ id: string }>();
  if (users.length === 0) return c.json({ ok: true, sentCount: 0 }, 201);

  const stmts = users.map((u) =>
    c.env.DB.prepare('INSERT INTO notifications (id, user_id, title, body, type) VALUES (?, ?, ?, ?, ?)').bind(
      crypto.randomUUID(),
      u.id,
      body.title!.trim(),
      body.body!.trim(),
      body.type?.trim() || 'announcement'
    )
  );

  await c.env.DB.batch(stmts);
  return c.json({ ok: true, sentCount: users.length }, 201);
});
