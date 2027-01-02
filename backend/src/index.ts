import { Hono } from 'hono';
import { cors } from 'hono/cors';
import type { AppEnv } from './middleware/auth';
import { authRoutes } from './routes/auth';
import { courseRoutes } from './routes/courses';
import { practiceRoutes } from './routes/practice';
import { retentionRoutes } from './routes/retention';
import { aiRoutes } from './routes/ai';
import { adminRoutes } from './routes/admin';
import { extrasRoutes } from './routes/extras';
import { mediaRoutes } from './routes/media';

const app = new Hono<AppEnv>();

app.use(
  '*',
  cors({
    origin: '*',
    allowMethods: ['GET', 'POST', 'PUT', 'PATCH', 'DELETE', 'OPTIONS'],
    allowHeaders: ['Content-Type', 'Authorization', 'X-Admin-Key'],
  })
);

app.get('/', (c) => {
  return c.json({
    service: 'Scrybl API',
    status: 'online',
    runtime: 'Cloudflare Workers + D1 + R2 + Workers AI',
    docs: 'Lihat backend/README.md untuk dokumentasi lengkap seluruh endpoint.',
    health: '/health',
    media: '/media/*',
  });
});

app.get('/health', async (c) => {
  try {
    await c.env.DB.prepare('SELECT 1').first();
    return c.json({ status: 'ok', db: 'connected', timestamp: new Date().toISOString() });
  } catch (err) {
    console.error(JSON.stringify({ level: 'error', event: 'health_check_failed', message: String(err) }));
    return c.json({ status: 'degraded', db: 'error' }, 503);
  }
});

app.route('/', authRoutes);
app.route('/', courseRoutes);
app.route('/', practiceRoutes);
app.route('/', retentionRoutes);
app.route('/', aiRoutes);
app.route('/', extrasRoutes);
app.route('/', mediaRoutes);
app.route('/', adminRoutes);

app.notFound((c) => {
  return c.json({ error: 'NotFound', message: `Endpoint ${c.req.method} ${c.req.path} tidak ditemukan.` }, 404);
});

app.onError((err, c) => {
  console.error(JSON.stringify({ level: 'error', path: c.req.path, method: c.req.method, message: err.message }));
  return c.json({ error: 'InternalServerError', message: 'Terjadi kesalahan pada server.' }, 500);
});

export default app;
