import { Hono } from 'hono';
import { requireAuth, type AppEnv } from '../middleware/auth';

export const aiRoutes = new Hono<AppEnv>();

aiRoutes.post('/ai/chat', requireAuth, async (c) => {
  const body = await c.req.json<{
    message?: string;
    subject?: string;
    history?: Array<{ role: 'user' | 'assistant'; content: string }>;
  }>().catch(() => null);

  const message = body?.message?.trim() ?? '';
  if (!message) {
    return c.json({ error: 'ValidationError', message: 'Field message wajib diisi.' }, 400);
  }

  let reply =
    'Oke, kita pecah pelan-pelan ya! Coba sebutkan bagian rumus atau langkah mana yang paling bikin bingung agar Aru bisa kasih contoh sederhananya.';

  if (c.env.AI) {
    try {
      const messages = [
        {
          role: 'system' as const,
          content:
            `Kamu adalah Aru, AI Mentor ramah untuk aplikasi belajar Scrybl. Jawab pertanyaan siswa dalam bahasa Indonesia yang jelas, terstruktur, dan ringkas (maks 4 kalimat) dengan analogi sederhana.${body?.subject ? ` Konteks mata pelajaran: ${body.subject}.` : ''}`,
        },
        ...(body?.history ?? []).slice(-6),
        { role: 'user' as const, content: message },
      ];

      const res = (await c.env.AI.run('@cf/meta/llama-3.1-8b-instruct' as Parameters<Ai['run']>[0], {
        messages,
      })) as { response?: string };

      if (res?.response?.trim()) {
        reply = res.response.trim();
      }
    } catch {
      // Gunakan fallback ramah jika AI sedang tidak tersedia
    }
  }

  return c.json({
    reply,
    pose: 'defaultPose',
  });
});
