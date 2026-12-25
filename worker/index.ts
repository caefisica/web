// The site is static assets. This script answers the /api/* paths that
// wrangler.toml routes to it first, and the paths that match no file.

type Env = {
  ASSETS: { fetch(request: Request): Promise<Response> };
  SEARCHES: Dataset;
  VISITS: Dataset;
};

type Dataset = {
  writeDataPoint(point: { blobs?: string[]; doubles?: number[] }): void;
};

// Only a beacon from the site's own pages is a reader's event.
function refuse(request: Request): Response | undefined {
  if (request.method !== "POST") return new Response(null, { status: 405 });
  if (request.headers.get("sec-fetch-site") !== "same-origin")
    return new Response(null, { status: 403 });
}

// A reader's query is a few words. The cap stops a scripted post from storing a page of text.
const MAX_QUERY = 100;

type Search = {
  query: string;
  results: number;
  shown: string;
  relaxed: number;
};

function parse(body: unknown): Search | undefined {
  if (typeof body !== "object" || body === null) return;
  const { query, results, shown, relaxed } = body as Record<string, unknown>;
  if (typeof query !== "string" || typeof results !== "number") return;
  const q = query.trim().toLowerCase().slice(0, MAX_QUERY);
  if (!q) return;
  return {
    query: q,
    results: Math.max(0, Math.floor(results)),
    shown:
      typeof shown === "string"
        ? shown.trim().toLowerCase().slice(0, MAX_QUERY)
        : "",
    relaxed: typeof relaxed === "number" ? Math.max(0, Math.floor(relaxed)) : 0,
  };
}

// Stores the words and the counts only: no IP, cookie, user agent or page.
async function logSearch(request: Request, env: Env): Promise<Response> {
  const refusal = refuse(request);
  if (refusal) return refusal;
  const search = parse(await request.json().catch(() => undefined));
  if (!search) return new Response(null, { status: 400 });
  env.SEARCHES.writeDataPoint({
    blobs: [search.query, search.shown],
    doubles: [search.results, search.relaxed],
  });
  return new Response(null, { status: 204 });
}

const BOT = /bot|crawl|spider|lighthouse|headless/i;

// Stores the page, the linking site and the country: no IP, cookie, user agent
// or anything that joins two visits.
async function logVisit(request: Request, env: Env): Promise<Response> {
  const refusal = refuse(request);
  if (refusal) return refusal;
  const body: unknown = await request.json().catch(() => undefined);
  const { path, from } = (body ?? {}) as Record<string, unknown>;
  if (typeof path !== "string" || !path.startsWith("/"))
    return new Response(null, { status: 400 });
  if (!BOT.test(request.headers.get("user-agent") ?? ""))
    env.VISITS.writeDataPoint({
      blobs: [
        path.slice(0, 200),
        typeof from === "string" ? from.slice(0, 100) : "",
        request.headers.get("cf-ipcountry") ?? "",
      ],
    });
  return new Response(null, { status: 204 });
}

// While a deploy spreads, a new page can ask for its stylesheet at a location
// that still has the old files. The 404 is not stored, so a reload asks again.
// The page is fetched by its own path: _headers would give a missing .css the
// one-year cache of a real one.
async function notFound(request: Request, env: Env): Promise<Response> {
  const page = await env.ASSETS.fetch(
    new Request(new URL("/404", request.url)),
  );
  const response = new Response(page.body, {
    status: 404,
    headers: page.headers,
  });
  response.headers.set("cache-control", "no-store");
  return response;
}

export default {
  async fetch(request: Request, env: Env): Promise<Response> {
    const { pathname } = new URL(request.url);
    if (pathname === "/api/search") return logSearch(request, env);
    if (pathname === "/api/visit") return logVisit(request, env);
    if (pathname.startsWith("/api/"))
      return new Response(null, { status: 404 });
    return notFound(request, env);
  },
};
