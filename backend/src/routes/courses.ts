import { Hono } from 'hono';
import { verifyJwt } from '../lib/crypto';
import { awardXpAndProgress, computeLevelInfo } from '../lib/progression';
import { requireAuth, type AppEnv } from '../middleware/auth';

export const courseRoutes = new Hono<AppEnv>();

async function optionalUserId(c: { req: { header: (k: string) => string | undefined }; env: AppEnv['Bindings'] }): Promise<string | null> {
  const auth = c.req.header('Authorization') ?? '';
  const token = auth.startsWith('Bearer ') ? auth.slice(7).trim() : '';
  if (!token || !c.env.JWT_SECRET) return null;
  const payload = await verifyJwt(token, c.env.JWT_SECRET);
  return payload?.sub ?? null;
}

courseRoutes.get('/courses', async (c) => {
  const userId = await optionalUserId(c);
  const { results: courses } = await c.env.DB.prepare(
    `SELECT c.id, c.title, c.subtitle, c.aru_pose, c.sort_order,
            (SELECT COUNT(*) FROM lessons l WHERE l.course_id = c.id) AS total_lessons
     FROM courses c
     WHERE c.is_published = 1
     ORDER BY c.sort_order ASC, c.created_at ASC`
  ).all<{
    id: string;
    title: string;
    subtitle: string;
    aru_pose: string;
    sort_order: number;
    total_lessons: number;
  }>();

  let masteredByCourse = new Map<string, number>();
  if (userId) {
    const { results: prog } = await c.env.DB.prepare(
      `SELECT l.course_id, COUNT(*) AS done
       FROM user_lesson_progress p
       JOIN lessons l ON l.id = p.lesson_id
       WHERE p.user_id = ? AND p.status = 'mastered'
       GROUP BY l.course_id`
    )
      .bind(userId)
      .all<{ course_id: string; done: number }>();
    masteredByCourse = new Map(prog.map((r) => [r.course_id, r.done]));
  }

  return c.json({
    courses: courses.map((course) => {
      const done = masteredByCourse.get(course.id) ?? 0;
      const progress = course.total_lessons > 0 ? Number((done / course.total_lessons).toFixed(2)) : 0;
      return {
        id: course.id,
        title: course.title,
        subtitle: course.subtitle,
        aruPose: course.aru_pose,
        totalLessons: course.total_lessons,
        completedLessons: done,
        progress,
      };
    }),
  });
});

courseRoutes.get('/courses/:id/mastery-path', async (c) => {
  const courseId = c.req.param('id');
  const userId = await optionalUserId(c);

  const course = await c.env.DB.prepare('SELECT id, title, subtitle, aru_pose FROM courses WHERE id = ?')
    .bind(courseId)
    .first<{ id: string; title: string; subtitle: string; aru_pose: string }>();

  if (!course) {
    return c.json({ error: 'NotFound', message: 'Mata pelajaran tidak ditemukan.' }, 404);
  }

  const levelFilter = c.req.query('level')?.trim();
  const qFilter = c.req.query('q')?.trim().toLowerCase();

  const { results: rawLessons } = await c.env.DB.prepare(
    `SELECT id, title, subtitle, type, sort_order, xp_reward, image_url, level_group, chapter_name
     FROM lessons WHERE course_id = ? ORDER BY sort_order ASC`
  )
    .bind(courseId)
    .all<{
      id: string;
      title: string;
      subtitle: string;
      type: 'text' | 'video';
      sort_order: number;
      xp_reward: number;
      image_url: string;
      level_group: string;
      chapter_name: string;
    }>();

  const lessons = rawLessons.filter((l) => {
    if (levelFilter && l.level_group.toLowerCase() !== levelFilter.toLowerCase()) return false;
    if (
      qFilter &&
      !l.title.toLowerCase().includes(qFilter) &&
      !l.subtitle.toLowerCase().includes(qFilter) &&
      !l.chapter_name.toLowerCase().includes(qFilter)
    ) {
      return false;
    }
    return true;
  });

  let progressMap = new Map<string, string>();
  if (userId) {
    const { results: prog } = await c.env.DB.prepare(
      'SELECT lesson_id, status FROM user_lesson_progress WHERE user_id = ?'
    )
      .bind(userId)
      .all<{ lesson_id: string; status: string }>();
    progressMap = new Map(prog.map((p) => [p.lesson_id, p.status]));
  }

  const nodes = lessons.map((l, idx) => {
    const status = progressMap.get(l.id) ?? (idx === 0 ? 'active' : 'locked');
    return {
      id: l.id,
      title: l.title,
      subtitle: l.subtitle || (status === 'mastered' ? 'Mastered' : status === 'active' ? 'Lanjut Belajar' : 'Tersedia'),
      status,
      isVideoLesson: l.type === 'video',
      xpReward: l.xp_reward,
      imageUrl: l.image_url || '',
      levelGroup: l.level_group || '',
      chapterName: l.chapter_name || '',
    };
  });

  return c.json({
    course: {
      id: course.id,
      title: course.title,
      subtitle: course.subtitle,
      aruPose: course.aru_pose,
    },
    nodes,
  });
});

courseRoutes.get('/lessons/:id', async (c) => {
  const lessonId = c.req.param('id');
  const lesson = await c.env.DB.prepare(
    `SELECT l.*, c.title AS course_title, c.aru_pose
     FROM lessons l
     JOIN courses c ON c.id = l.course_id
     WHERE l.id = ?`
  )
    .bind(lessonId)
    .first<Record<string, unknown>>();

  if (!lesson) {
    return c.json({ error: 'NotFound', message: 'Materi tidak ditemukan.' }, 404);
  }

  const isVideo = lesson.type === 'video';
  return c.json({
    id: lesson.id,
    courseId: lesson.course_id,
    courseTitle: lesson.course_title,
    title: lesson.title,
    subtitle: lesson.subtitle,
    type: lesson.type,
    // Sesuai aturan produk Scrybl: layar video bersih tanpa maskot Aru
    aruEnabled: !isVideo,
    aruPose: isVideo ? null : lesson.aru_pose,
    bodyMarkdown: lesson.body_markdown,
    formula: lesson.formula,
    highlightText: isVideo ? '' : lesson.highlight_text,
    tapExplainAnalogy: isVideo ? '' : lesson.tap_explain_analogy,
    aruHint: isVideo ? '' : lesson.aru_hint,
    videoUrl: lesson.video_url,
    imageUrl: lesson.image_url || '',
    levelGroup: lesson.level_group || '',
    chapterName: lesson.chapter_name || '',
    xpReward: lesson.xp_reward,
  });
});

courseRoutes.post('/lessons/:id/complete', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const lessonId = c.req.param('id');

  const lesson = await c.env.DB.prepare('SELECT id, course_id, sort_order, xp_reward FROM lessons WHERE id = ?')
    .bind(lessonId)
    .first<{ id: string; course_id: string; sort_order: number; xp_reward: number }>();

  if (!lesson) {
    return c.json({ error: 'NotFound', message: 'Materi tidak ditemukan.' }, 404);
  }

  const [existingProgress, nextLesson] = await Promise.all([
    c.env.DB.prepare('SELECT status FROM user_lesson_progress WHERE user_id = ? AND lesson_id = ?')
      .bind(sub, lessonId)
      .first<{ status: string }>(),
    c.env.DB.prepare(
      'SELECT id FROM lessons WHERE course_id = ? AND sort_order > ? ORDER BY sort_order ASC LIMIT 1'
    )
      .bind(lesson.course_id, lesson.sort_order)
      .first<{ id: string }>(),
  ]);

  const alreadyMastered = existingProgress?.status === 'mastered';

  const stmts: D1PreparedStatement[] = [
    c.env.DB.prepare(
      `INSERT INTO user_lesson_progress (user_id, lesson_id, status, completed_at, updated_at)
       VALUES (?, ?, 'mastered', datetime('now'), datetime('now'))
       ON CONFLICT(user_id, lesson_id) DO UPDATE SET status = 'mastered', completed_at = COALESCE(completed_at, datetime('now')), updated_at = datetime('now')`
    ).bind(sub, lessonId),
  ];

  if (nextLesson) {
    stmts.push(
      c.env.DB.prepare(
        `INSERT INTO user_lesson_progress (user_id, lesson_id, status, updated_at)
         VALUES (?, ?, 'active', datetime('now'))
         ON CONFLICT(user_id, lesson_id) DO NOTHING`
      ).bind(sub, nextLesson.id)
    );
  }

  await c.env.DB.batch(stmts);

  const xpToAward = alreadyMastered ? 0 : lesson.xp_reward;
  const progression = await awardXpAndProgress(c.env.DB, sub, {
    xpDelta: xpToAward,
    incrementDaily: !alreadyMastered,
    activity: 'lesson',
    courseId: lesson.course_id,
  });

  return c.json({
    ok: true,
    lessonId,
    status: 'mastered',
    alreadyMastered,
    xpEarned: xpToAward,
    nextLessonId: nextLesson?.id ?? null,
    progression: progression ?? computeLevelInfo(0),
  });
});

courseRoutes.post('/lessons/:id/feynman-check', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const lessonId = c.req.param('id');
  const body = await c.req.json<{ explanation?: string }>().catch(() => null);
  const explanation = body?.explanation?.trim() ?? '';

  if (explanation.length < 10) {
    return c.json(
      { error: 'ValidationError', message: 'Tulis penjelasan minimal 10 karakter dengan bahasamu sendiri.' },
      400
    );
  }

  const lesson = await c.env.DB.prepare('SELECT id, title, body_markdown, formula FROM lessons WHERE id = ?')
    .bind(lessonId)
    .first<{ id: string; title: string; body_markdown: string; formula: string }>();

  if (!lesson) {
    return c.json({ error: 'NotFound', message: 'Materi tidak ditemukan.' }, 404);
  }

  let score = Math.min(95, Math.max(68, 65 + Math.floor(explanation.split(/\s+/).length * 2.5)));
  let feedback = `Konsep inti tentang "${lesson.title}" sudah cukup baik! Pastikan kamu juga mengingat poin kunci: ${lesson.formula || lesson.body_markdown.slice(0, 100)}.`;

  if (c.env.AI) {
    try {
      const aiRes = await c.env.AI.run('@cf/meta/llama-3.1-8b-instruct' as Parameters<Ai['run']>[0], {
        messages: [
          {
            role: 'system',
            content:
              'Kamu adalah Aru, mentor belajar Scrybl. Nilai penjelasan siswa (Feynman Check) dalam bahasa Indonesia yang ramah dan singkat (maks 2 kalimat). Balas HANYA JSON valid: {"score": 0-100, "feedback": "..."}.',
          },
          {
            role: 'user',
            content: `Materi: ${lesson.title}. Ringkasan: ${lesson.body_markdown}. Rumus: ${lesson.formula}. Penjelasan siswa: "${explanation}"`,
          },
        ],
      }) as { response?: string };

      if (aiRes?.response) {
        const jsonMatch = aiRes.response.match(/\{[\s\S]*\}/);
        if (jsonMatch) {
          const parsed = JSON.parse(jsonMatch[0]) as { score?: number; feedback?: string };
          if (typeof parsed.score === 'number') score = Math.max(0, Math.min(100, Math.round(parsed.score)));
          if (typeof parsed.feedback === 'string' && parsed.feedback.trim()) feedback = parsed.feedback.trim();
        }
      }
    } catch {
      // Fallback ke evaluasi deterministik
    }
  }

  await c.env.DB.prepare(
    `INSERT INTO user_lesson_progress (user_id, lesson_id, status, feynman_score, updated_at)
     VALUES (?, ?, 'active', ?, datetime('now'))
     ON CONFLICT(user_id, lesson_id) DO UPDATE SET feynman_score = ?, updated_at = datetime('now')`
  )
    .bind(sub, lessonId, score, score)
    .run();

  const passed = score >= 75;
  const xpEarned = passed ? 15 : 5;
  const progression = await awardXpAndProgress(c.env.DB, sub, {
    xpDelta: xpEarned,
    incrementDaily: false,
    activity: 'feynman',
  });

  return c.json({
    lessonId,
    score,
    passed,
    feedback,
    xpEarned,
    progression,
  });
});
