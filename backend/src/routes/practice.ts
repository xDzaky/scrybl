import { Hono } from 'hono';
import { awardXpAndProgress } from '../lib/progression';
import { requireAuth, type AppEnv } from '../middleware/auth';

export const practiceRoutes = new Hono<AppEnv>();

// ─── Mistake Vault ───────────────────────────────────────────────
practiceRoutes.get('/mistakes', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const { results } = await c.env.DB.prepare(
    `SELECT id, subject, chapter, question_preview, user_answer, correct_answer,
            aru_explanation, review_label, is_due_today, is_resolved, created_at
     FROM mistakes
     WHERE user_id = ? AND is_resolved = 0
     ORDER BY is_due_today DESC, created_at DESC`
  )
    .bind(sub)
    .all<Record<string, unknown>>();

  return c.json({
    mistakes: results.map((m) => ({
      id: m.id,
      subject: m.subject,
      chapter: m.chapter,
      questionPreview: m.question_preview,
      userAnswer: m.user_answer,
      correctAnswer: m.correct_answer,
      reviewLabel: m.review_label,
      isDueToday: Boolean(m.is_due_today),
      aruExplanation: m.aru_explanation,
    })),
  });
});

practiceRoutes.post('/mistakes', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const body = await c.req.json<{
    subject?: string;
    chapter?: string;
    questionPreview?: string;
    userAnswer?: string;
    correctAnswer?: string;
    aruExplanation?: string;
  }>().catch(() => null);

  if (!body?.subject || !body?.chapter || !body?.questionPreview || !body?.userAnswer) {
    return c.json({ error: 'ValidationError', message: 'subject, chapter, questionPreview, dan userAnswer wajib diisi.' }, 400);
  }

  const id = crypto.randomUUID();
  const explanation =
    body.aruExplanation?.trim() ||
    'Periksa kembali langkah perhitungan dan satuan yang digunakan pada soal ini.';

  await c.env.DB.prepare(
    `INSERT INTO mistakes (id, user_id, subject, chapter, question_preview, user_answer, correct_answer, aru_explanation)
     VALUES (?, ?, ?, ?, ?, ?, ?, ?)`
  )
    .bind(id, sub, body.subject, body.chapter, body.questionPreview, body.userAnswer, body.correctAnswer ?? '', explanation)
    .run();

  return c.json({ id, ok: true }, 201);
});

practiceRoutes.post('/mistakes/:id/explain', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const id = c.req.param('id');

  const mistake = await c.env.DB.prepare(
    'SELECT id, subject, chapter, question_preview, user_answer, correct_answer, aru_explanation FROM mistakes WHERE id = ? AND user_id = ?'
  )
    .bind(id, sub)
    .first<Record<string, string>>();

  if (!mistake) {
    return c.json({ error: 'NotFound', message: 'Item Mistake Vault tidak ditemukan.' }, 404);
  }

  let explanation = mistake.aru_explanation;
  if (c.env.AI) {
    try {
      const aiRes = await c.env.AI.run('@cf/meta/llama-3.1-8b-instruct' as Parameters<Ai['run']>[0], {
        messages: [
          {
            role: 'system',
            content: 'Kamu adalah Aru, mentor belajar Scrybl. Jelaskan letak kesalahan siswa dengan singkat (maks 3 kalimat) dan ramah dalam bahasa Indonesia.',
          },
          {
            role: 'user',
            content: `Mapel: ${mistake.subject} (${mistake.chapter}). Soal: ${mistake.question_preview}. Jawaban siswa: ${mistake.user_answer}. Kunci: ${mistake.correct_answer || '-'}.`,
          },
        ],
      }) as { response?: string };
      if (aiRes?.response?.trim()) {
        explanation = aiRes.response.trim();
        await c.env.DB.prepare('UPDATE mistakes SET aru_explanation = ? WHERE id = ?').bind(explanation, id).run();
      }
    } catch {
      // Gunakan penjelasan existing
    }
  }

  return c.json({ id, aruExplanation: explanation });
});

practiceRoutes.post('/mistakes/:id/review', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const id = c.req.param('id');
  const body = await c.req.json<{ resolved?: boolean }>().catch(() => ({ resolved: true }));

  await c.env.DB.prepare(
    `UPDATE mistakes
     SET is_resolved = ?, is_due_today = 0, review_label = ?
     WHERE id = ? AND user_id = ?`
  )
    .bind(body?.resolved ? 1 : 0, body?.resolved ? 'Selesai' : '3 Hari Lagi', id, sub)
    .run();

  return c.json({ ok: true, id });
});

// ─── Exams & Simulator (Bersih tanpa Aru) ────────────────────────
practiceRoutes.get('/exams', async (c) => {
  const { results } = await c.env.DB.prepare(
    `SELECT e.id, e.course_id, e.title, e.description, e.duration_minutes,
            (SELECT COUNT(*) FROM exam_questions q WHERE q.exam_id = e.id) AS question_count
     FROM exams e
     ORDER BY e.created_at DESC`
  ).all<Record<string, unknown>>();

  return c.json({
    exams: results.map((e) => ({
      id: e.id,
      courseId: e.course_id,
      title: e.title,
      description: e.description,
      durationMinutes: e.duration_minutes,
      questionCount: e.question_count,
    })),
  });
});

practiceRoutes.get('/exams/history', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const { results } = await c.env.DB.prepare(
    `SELECT a.id, a.exam_id, e.title, a.score, a.correct_count, a.total_questions,
            a.duration_seconds, a.weak_topic, a.created_at
     FROM exam_attempts a
     JOIN exams e ON e.id = a.exam_id
     WHERE a.user_id = ?
     ORDER BY a.created_at DESC
     LIMIT 30`
  )
    .bind(sub)
    .all<Record<string, unknown>>();

  const avgScore =
    results.length > 0
      ? Number((results.reduce((acc, r) => acc + Number(r.score), 0) / results.length).toFixed(1))
      : 0;

  return c.json({
    averageScore: avgScore,
    totalSessions: results.length,
    sessions: results.map((r) => ({
      id: r.id,
      examId: r.exam_id,
      title: r.title,
      score: r.score,
      correctCount: r.correct_count,
      totalQuestions: r.total_questions,
      durationSeconds: r.duration_seconds,
      weakTopic: r.weak_topic,
      createdAt: r.created_at,
    })),
  });
});

practiceRoutes.get('/exams/:id', async (c) => {
  const examId = c.req.param('id');
  const exam = await c.env.DB.prepare('SELECT id, course_id, title, description, duration_minutes FROM exams WHERE id = ?')
    .bind(examId)
    .first<Record<string, unknown>>();

  if (!exam) {
    return c.json({ error: 'NotFound', message: 'Ujian tidak ditemukan.' }, 404);
  }

  const { results: questions } = await c.env.DB.prepare(
    `SELECT id, question_number, topic, question, options_json, correct_index
     FROM exam_questions
     WHERE exam_id = ?
     ORDER BY question_number ASC`
  )
    .bind(examId)
    .all<{
      id: string;
      question_number: number;
      topic: string;
      question: string;
      options_json: string;
      correct_index: number;
    }>();

  return c.json({
    id: exam.id,
    courseId: exam.course_id,
    title: exam.title,
    description: exam.description,
    durationMinutes: exam.duration_minutes,
    aruEnabled: false,
    questions: questions.map((q) => ({
      id: q.id,
      number: q.question_number,
      topic: q.topic,
      question: q.question,
      options: JSON.parse(q.options_json) as string[],
      correctIndex: q.correct_index,
    })),
  });
});

practiceRoutes.post('/exams/:id/submit', requireAuth, async (c) => {
  const { sub } = c.get('user');
  const examId = c.req.param('id');
  const body = await c.req.json<{
    answers?: Array<{ questionNumber: number; selectedIndex: number }>;
    durationSeconds?: number;
  }>().catch(() => null);

  if (!body?.answers || !Array.isArray(body.answers)) {
    return c.json({ error: 'ValidationError', message: 'Field answers (array) wajib diisi.' }, 400);
  }

  const exam = await c.env.DB.prepare('SELECT id, title FROM exams WHERE id = ?')
    .bind(examId)
    .first<{ id: string; title: string }>();
  if (!exam) {
    return c.json({ error: 'NotFound', message: 'Ujian tidak ditemukan.' }, 404);
  }

  const { results: questions } = await c.env.DB.prepare(
    'SELECT id, question_number, topic, question, options_json, correct_index, explanation FROM exam_questions WHERE exam_id = ? ORDER BY question_number ASC'
  )
    .bind(examId)
    .all<{
      id: string;
      question_number: number;
      topic: string;
      question: string;
      options_json: string;
      correct_index: number;
      explanation: string;
    }>();

  if (questions.length === 0) {
    return c.json({ error: 'BadRequest', message: 'Ujian belum memiliki soal.' }, 400);
  }

  const answerMap = new Map(body.answers.map((a) => [a.questionNumber, a.selectedIndex]));
  let correctCount = 0;
  const wrongTopics: string[] = [];
  const mistakeStmts: D1PreparedStatement[] = [];

  for (const q of questions) {
    const selected = answerMap.get(q.question_number);
    if (selected === q.correct_index) {
      correctCount++;
    } else {
      wrongTopics.push(q.topic);
      const opts = JSON.parse(q.options_json) as string[];
      mistakeStmts.push(
        c.env.DB.prepare(
          `INSERT INTO mistakes (id, user_id, subject, chapter, question_preview, user_answer, correct_answer, aru_explanation)
           VALUES (?, ?, ?, ?, ?, ?, ?, ?)`
        ).bind(
          crypto.randomUUID(),
          sub,
          exam.title,
          q.topic,
          q.question,
          selected !== undefined && opts[selected] ? opts[selected] : 'Tidak dijawab',
          opts[q.correct_index] ?? '',
          q.explanation || 'Tinjau ulang konsep utama topik ini bersama Aru.'
        )
      );
    }
  }

  const score = Math.round((correctCount / questions.length) * 100);
  const xpEarned = Math.max(20, Math.round(score * 0.6));
  const weakTopic = wrongTopics[0] ?? 'Tidak ada — semua topik dikuasai!';
  const attemptId = crypto.randomUUID();

  await c.env.DB.batch([
    c.env.DB.prepare(
      `INSERT INTO exam_attempts (id, user_id, exam_id, score, correct_count, total_questions, duration_seconds, weak_topic, answers_json)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`
    ).bind(
      attemptId,
      sub,
      examId,
      score,
      correctCount,
      questions.length,
      body.durationSeconds ?? 0,
      weakTopic,
      JSON.stringify(body.answers)
    ),
    ...mistakeStmts,
  ]);

  const progression = await awardXpAndProgress(c.env.DB, sub, {
    xpDelta: xpEarned,
    incrementDaily: true,
    activity: 'exam',
    examScore: score,
  });

  return c.json({
    attemptId,
    examId,
    score,
    correctCount,
    totalQuestions: questions.length,
    weakTopic,
    xpEarned,
    addedToMistakeVault: mistakeStmts.length,
    progression,
  });
});
