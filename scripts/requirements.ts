// Reads the official pages behind the requirements in data/abroad.yaml and
// records in data/abroad-seen.json the day each `proof` phrase was last there.
// The site shows a requirement only while that day is recent, so a page that
// changes, disappears or stops answering takes it down.
//
// Several universities never answer a CI runner. FETCH_PROXY, a proxy address
// with its credentials, is asked about a page only after it ignored us.
//
// Exits 1 with one line per requirement that needs a person.
//
// Usage: bun run requirements
import { file, write, YAML } from "bun";

interface Item {
  name?: string;
  url: string;
  note?: string;
  proof?: string[];
  until?: string;
}

interface Institution {
  id: string;
  checked: string;
  study: Item[];
  funding?: Item;
}

// Page address -> phrase -> day it was last seen.
type Seen = Record<string, Record<string, string>>;

const proxy = process.env.FETCH_PROXY;
const source = "data/abroad.yaml";
const output = "data/abroad-seen.json";
// The layouts read the same limit: _partials/posgrado-extranjero/seen.html.
const maxDaysUnseen = 28;
const maxDaysUnread = 365;

const today = new Date().toISOString().slice(0, 10);
const daysSince = (day: string) =>
  (Date.parse(today) - Date.parse(day)) / 86_400_000;

const { institutions } = YAML.parse(await file(source).text()) as {
  institutions: Institution[];
};
const before: Seen = (await file(output).exists())
  ? await file(output).json()
  : {};

// HTMLRewriter leaves entities encoded. Accents and punctuation do not count
// in the comparison, so a letter entity is its letter and any other a space.
const plain = (text: string) =>
  text
    .replace(/&([a-z])(?:acute|grave|circ|tilde|uml|cedil|ring);/gi, "$1")
    .replace(/&#(x?)([\da-f]+);/gi, (_, hex, code) =>
      String.fromCodePoint(Number.parseInt(code, hex ? 16 : 10)),
    )
    .replace(/&[a-z]+;/gi, " ")
    .normalize("NFD")
    .replace(/\p{M}/gu, "")
    .toLowerCase()
    .replace(/[^\p{L}\p{N}]+/gu, " ")
    .trim();

// A site that builds its page in the browser answers with JSON, or with HTML
// inside an XML CDATA section, which HTMLRewriter would skip as a comment.
function markup(body: string, type: string): string {
  if (type.includes("json")) return JSON.stringify(JSON.parse(body));
  if (type.includes("xml")) return body.replace(/<!\[CDATA\[|\]\]>/g, " ");
  return body;
}

async function pageText(html: string): Promise<string> {
  let text = "";
  await new HTMLRewriter()
    .on("script, style, noscript", {
      element: (element) => void element.remove(),
    })
    .on("*", { element: () => void (text += " ") })
    .onDocument({ text: (chunk) => void (text += chunk.text) })
    .transform(new Response(html))
    .text();
  return text;
}

// null when the site did not answer, which says nothing about the page. A page
// the site reports as gone is an empty text: its phrases are no longer there.
async function ask(url: string, through?: string): Promise<string | null> {
  for (let attempt = 0; attempt < 3; attempt++) {
    try {
      const response = await fetch(url, {
        proxy: through,
        headers: {
          "user-agent": "Mozilla/5.0 (X11; Linux x86_64) Chrome/140.0",
        },
        signal: AbortSignal.timeout(20_000),
      });
      if (response.status === 404 || response.status === 410) return "";
      if (response.ok) {
        const type = response.headers.get("content-type") ?? "";
        return plain(await pageText(markup(await response.text(), type)));
      }
    } catch {
      // Tried again below.
    }
  }
  return null;
}

async function read(url: string): Promise<string | null> {
  const direct = await ask(url);
  if (direct !== null || !proxy) return direct;

  const proxied = await ask(url, proxy);
  if (proxied !== null) console.log(`Respondió por el proxy: ${url}`);
  return proxied;
}

const items = institutions.flatMap(({ id, study, funding }) =>
  [...study, ...(funding ? [funding] : [])].map((item) => ({ id, ...item })),
);

const urls = new Set(
  items.filter(({ proof }) => proof?.length).map(({ url }) => url),
);
const pages = new Map(
  await Promise.all(
    [...urls].map(async (url) => [url, await read(url)] as const),
  ),
);

const seen: Seen = {};
const problems: string[] = [];
for (const { id, url, proof = [] } of items) {
  const page = pages.get(url) ?? null;
  for (const phrase of proof) {
    const found = page?.includes(plain(phrase));
    const day = found
      ? today
      : page === null
        ? before[url]?.[phrase]
        : undefined;
    if (!day) {
      const reason = page === null ? "no respondió" : "ya no dice";
      problems.push(`${id}: ${url} ${reason} «${phrase}»`);
      continue;
    }
    seen[url] = { ...seen[url], [phrase]: day };
    if (daysSince(day) > maxDaysUnseen)
      problems.push(`${id}: ${url} no responde desde el ${day}: «${phrase}»`);
  }
}
await write(output, `${JSON.stringify(seen, null, 2)}\n`);

for (const { id, url, until } of items) {
  if (until && until < today) problems.push(`${id}: ${url} venció el ${until}`);
}
for (const { id, checked } of institutions) {
  if (daysSince(checked) > maxDaysUnread)
    problems.push(`${id}: nadie relee sus páginas desde el ${checked}`);
}

for (const [url, page] of pages) {
  if (page === null) console.warn(`::warning::Sin respuesta: ${url}`);
}
for (const problem of problems) console.error(`::error::${problem}`);
console.log(`${pages.size} páginas leídas, ${problems.length} problemas.`);
if (problems.length) process.exit(1);
