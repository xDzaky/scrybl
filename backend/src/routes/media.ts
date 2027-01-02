import { Hono } from 'hono';
import { requireAdmin, type AppEnv } from '../middleware/auth';

export const mediaRoutes = new Hono<AppEnv>();

function sanitizeKey(rawPath: string): string | null {
  const decoded = decodeURIComponent(rawPath).replace(/^\/+/, '');
  if (!decoded || decoded.includes('..') || decoded.includes('\\')) return null;
  return decoded;
}

function guessContentType(key: string): string {
  const lower = key.toLowerCase();
  if (lower.endsWith('.mp4')) return 'video/mp4';
  if (lower.endsWith('.webp')) return 'image/webp';
  if (lower.endsWith('.png')) return 'image/png';
  if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
  if (lower.endsWith('.svg')) return 'image/svg+xml';
  if (lower.endsWith('.pdf')) return 'application/pdf';
  return 'application/octet-stream';
}

function parseRangeHeader(rangeHeader: string, totalSize: number): { offset: number; length: number; end: number } | null {
  const match = /^bytes=(\d*)-(\d*)$/i.exec(rangeHeader.trim());
  if (!match) return null;
  const [, startStr, endStr] = match;
  if (!startStr && !endStr) return null;

  let start: number;
  let end: number;

  if (!startStr && endStr) {
    const suffixLength = Number(endStr);
    if (!Number.isFinite(suffixLength) || suffixLength <= 0) return null;
    start = Math.max(0, totalSize - suffixLength);
    end = totalSize - 1;
  } else {
    start = Number(startStr);
    end = endStr ? Number(endStr) : totalSize - 1;
    if (!Number.isFinite(start) || !Number.isFinite(end) || start < 0 || start >= totalSize) return null;
    end = Math.min(end, totalSize - 1);
    if (end < start) return null;
  }

  return { offset: start, length: end - start + 1, end };
}

async function serveMedia(c: any, isHead: boolean) {
  if (!c.env.MEDIA) {
    return c.json({ error: 'StorageNotConfigured', message: 'R2 bucket MEDIA belum dikonfigurasi.' }, 503);
  }

  const rawPath = c.req.path.replace(/^\/media\/?/, '');
  const key = sanitizeKey(rawPath);
  if (!key) {
    return c.json({ error: 'BadRequest', message: 'Path media tidak valid.' }, 400);
  }

  const ifNoneMatch = c.req.header('If-None-Match');
  const rangeHeader = c.req.header('Range');

  if (isHead) {
    const headObj = await c.env.MEDIA.head(key);
    if (!headObj) {
      return c.json({ error: 'NotFound', message: `Media "${key}" tidak ditemukan.` }, 404);
    }
    const headers = new Headers();
    headers.set('Content-Type', headObj.httpMetadata?.contentType || guessContentType(key));
    headers.set('Content-Length', String(headObj.size));
    headers.set('Accept-Ranges', 'bytes');
    headers.set('ETag', headObj.httpEtag);
    headers.set('Cache-Control', headObj.httpMetadata?.cacheControl || 'public, max-age=31536000, immutable');
    headers.set('Access-Control-Allow-Origin', '*');
    return new Response(null, { status: 200, headers });
  }

  if (rangeHeader) {
    const headObj = await c.env.MEDIA.head(key);
    if (!headObj) {
      return c.json({ error: 'NotFound', message: `Media "${key}" tidak ditemukan.` }, 404);
    }
    const parsed = parseRangeHeader(rangeHeader, headObj.size);
    if (!parsed) {
      return new Response(null, {
        status: 416,
        headers: {
          'Content-Range': `bytes */${headObj.size}`,
          'Accept-Ranges': 'bytes',
          'Access-Control-Allow-Origin': '*',
        },
      });
    }

    const rangedObj = await c.env.MEDIA.get(key, {
      range: { offset: parsed.offset, length: parsed.length },
    });
    if (!rangedObj) {
      return c.json({ error: 'NotFound', message: `Media "${key}" tidak ditemukan.` }, 404);
    }

    const headers = new Headers();
    headers.set('Content-Type', rangedObj.httpMetadata?.contentType || guessContentType(key));
    headers.set('Content-Length', String(parsed.length));
    headers.set('Content-Range', `bytes ${parsed.offset}-${parsed.end}/${headObj.size}`);
    headers.set('Accept-Ranges', 'bytes');
    headers.set('ETag', rangedObj.httpEtag);
    headers.set('Cache-Control', rangedObj.httpMetadata?.cacheControl || 'public, max-age=31536000, immutable');
    headers.set('Access-Control-Allow-Origin', '*');
    return new Response(rangedObj.body, { status: 206, headers });
  }

  const obj = await c.env.MEDIA.get(key);
  if (!obj) {
    return c.json({ error: 'NotFound', message: `Media "${key}" tidak ditemukan.` }, 404);
  }

  if (ifNoneMatch && ifNoneMatch === obj.httpEtag) {
    return new Response(null, {
      status: 304,
      headers: {
        ETag: obj.httpEtag,
        'Cache-Control': obj.httpMetadata?.cacheControl || 'public, max-age=31536000, immutable',
        'Access-Control-Allow-Origin': '*',
      },
    });
  }

  const headers = new Headers();
  headers.set('Content-Type', obj.httpMetadata?.contentType || guessContentType(key));
  headers.set('Content-Length', String(obj.size));
  headers.set('Accept-Ranges', 'bytes');
  headers.set('ETag', obj.httpEtag);
  headers.set('Cache-Control', obj.httpMetadata?.cacheControl || 'public, max-age=31536000, immutable');
  headers.set('Access-Control-Allow-Origin', '*');
  return new Response(obj.body, { status: 200, headers });
}

mediaRoutes.get('/media/*', (c) => serveMedia(c, false));
mediaRoutes.on('HEAD', '/media/*', (c) => serveMedia(c, true));

// ─── Admin Media Helpers ─────────────────────────────────────────
mediaRoutes.get('/admin/media/list', requireAdmin, async (c) => {
  if (!c.env.MEDIA) {
    return c.json({ error: 'StorageNotConfigured', message: 'R2 bucket MEDIA belum dikonfigurasi.' }, 503);
  }
  const prefix = c.req.query('prefix') || undefined;
  const cursor = c.req.query('cursor') || undefined;
  const limit = Math.min(500, Math.max(1, Number(c.req.query('limit') || 100)));

  const list = await c.env.MEDIA.list({ prefix, cursor, limit });
  return c.json({
    objects: list.objects.map((o) => ({
      key: o.key,
      size: o.size,
      etag: o.etag,
      uploaded: o.uploaded,
      url: `https://scrybl-admin.pages.dev/api/media/${o.key}`,
    })),
    truncated: list.truncated,
    cursor: list.truncated ? list.cursor : null,
  });
});

mediaRoutes.post('/admin/media/upload', requireAdmin, async (c) => {
  if (!c.env.MEDIA) {
    return c.json({ error: 'StorageNotConfigured', message: 'R2 bucket MEDIA belum dikonfigurasi.' }, 503);
  }
  const rawKey = c.req.query('key') ?? '';
  const key = sanitizeKey(rawKey);
  if (!key) {
    return c.json({ error: 'ValidationError', message: 'Query parameter ?key=... wajib diisi dan valid.' }, 400);
  }

  const contentType = c.req.header('Content-Type') || guessContentType(key);
  const body = c.req.raw.body;
  if (!body) {
    return c.json({ error: 'ValidationError', message: 'Body file kosong.' }, 400);
  }

  const uploaded = await c.env.MEDIA.put(key, body, {
    httpMetadata: {
      contentType,
      cacheControl: 'public, max-age=31536000, immutable',
    },
  });

  return c.json(
    {
      ok: true,
      key: uploaded?.key ?? key,
      size: uploaded?.size ?? 0,
      url: `https://scrybl-admin.pages.dev/api/media/${key}`,
    },
    201
  );
});
