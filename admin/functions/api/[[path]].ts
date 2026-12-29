interface PagesEnv {
  API_ORIGIN?: string;
}

export const onRequest = async (context: {
  request: Request;
  env: PagesEnv;
  params: { path?: string[] | string };
}): Promise<Response> => {
  const origin = (context.env.API_ORIGIN || 'https://scrybl-api.rt-market.workers.dev').replace(/\/+$/, '');
  const reqUrl = new URL(context.request.url);
  const subPath = reqUrl.pathname.replace(/^\/api/, '') || '/';
  const targetUrl = `${origin}${subPath}${reqUrl.search}`;

  const headers = new Headers(context.request.headers);
  headers.delete('host');
  headers.delete('cf-connecting-ip');
  headers.delete('cf-ray');
  headers.delete('cf-visitor');

  const init: RequestInit = {
    method: context.request.method,
    headers,
    redirect: 'manual',
  };

  if (context.request.method !== 'GET' && context.request.method !== 'HEAD') {
    init.body = context.request.body;
  }

  const upstream = await fetch(targetUrl, init);
  const resHeaders = new Headers(upstream.headers);
  resHeaders.set('X-Proxied-By', 'scrybl-admin-pages');

  return new Response(upstream.body, {
    status: upstream.status,
    statusText: upstream.statusText,
    headers: resHeaders,
  });
};
