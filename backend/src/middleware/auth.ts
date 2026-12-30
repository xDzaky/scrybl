import type { Context, Next } from 'hono';
import { timingSafeEqual, verifyJwt, type JwtPayload } from '../lib/crypto';

export type AppVariables = {
  user: JwtPayload;
};

export type AppEnv = {
  Bindings: Env & {
    JWT_SECRET?: string;
    ADMIN_API_KEY?: string;
    BREVO_API_KEY?: string;
    BREVO_SENDER_EMAIL?: string;
    BREVO_SENDER_NAME?: string;
  };
  Variables: AppVariables;
};

export async function requireAuth(c: Context<AppEnv>, next: Next) {
  const authHeader = c.req.header('Authorization') ?? '';
  const token = authHeader.startsWith('Bearer ') ? authHeader.slice(7).trim() : '';
  if (!token) {
    return c.json({ error: 'Unauthorized', message: 'Bearer token wajib disertakan.' }, 401);
  }
  const secret = c.env.JWT_SECRET;
  if (!secret) {
    return c.json({ error: 'ServerMisconfigured', message: 'JWT_SECRET belum disetel.' }, 500);
  }
  const payload = await verifyJwt(token, secret);
  if (!payload) {
    return c.json({ error: 'Unauthorized', message: 'Token tidak valid atau sudah kedaluwarsa.' }, 401);
  }
  c.set('user', payload);
  await next();
}

export async function requireAdmin(c: Context<AppEnv>, next: Next) {
  const adminKeyHeader = c.req.header('X-Admin-Key') ?? '';
  const configuredKey = c.env.ADMIN_API_KEY;
  if (configuredKey && adminKeyHeader && timingSafeEqual(adminKeyHeader, configuredKey)) {
    await next();
    return;
  }

  const authHeader = c.req.header('Authorization') ?? '';
  const token = authHeader.startsWith('Bearer ') ? authHeader.slice(7).trim() : '';
  if (token && c.env.JWT_SECRET) {
    const payload = await verifyJwt(token, c.env.JWT_SECRET);
    if (payload && payload.role === 'admin') {
      c.set('user', payload);
      await next();
      return;
    }
  }

  return c.json(
    { error: 'Forbidden', message: 'Akses khusus admin. Sertakan header X-Admin-Key atau JWT role admin.' },
    403
  );
}
