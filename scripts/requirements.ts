// Reads the official pages behind the requirements in data/abroad.yaml and the
// lists of professors in data/abroad-people/, and records in
// data/abroad-seen.json the day each `proof` phrase and each name was last
// there. The site shows a requirement or a professor only while that day is
// recent, so a page that changes, disappears or stops answering takes them
// down.
//
// Exits 1 with one line per requirement or professor that needs a person.
//
// Usage: bun run requirements
import { basename } from "node:path";
import { file, Glob, write, YAML } from "bun";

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

// An official list and the people on it who can supervise a student. `also`
// holds the other pages of a list that does not fit in one. `read` is where the
// check finds the names when `list` loads them with JavaScript.
interface Roster {
  list: string;
  read?: string;
  also?: string[];
  people: { name: string }[];
}

// Page address -> phrase or name -> day it was last seen.
type Seen = Record<string, Record<string, string>>;

const source = "data/abroad.yaml";
const rosterFiles = new Glob("data/abroad-people/*.yaml");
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
const rosters: (Roster & { id: string })[] = [];
for (const path of [...rosterFiles.scanSync()].sort()) {
  for (const roster of YAML.parse(await file(path).text()) as Roster[])
    rosters.push({ id: basename(path, ".yaml"), ...roster });
}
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
async function read(url: string): Promise<string | null> {
  for (let attempt = 0; attempt < 3; attempt++) {
    try {
      const response = await fetch(url, {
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

type Test = (page: string, wanted: string) => boolean;

const hasPhrase: Test = (page, phrase) => page.includes(plain(phrase));

// A list may put the surname first or add names that ours leaves out.
const hasName: Test = (page, name) => {
  const words = new Set(page.split(" "));
  return plain(name)
    .split(" ")
    .every((word) => words.has(word));
};

interface Claim {
  id: string;
  url: string;
  // Pages where a text counts as found, all under the key of `url`.
  sources: string[];
  texts: string[];
  test: Test;
}

const items = institutions.flatMap(({ id, study, funding }) =>
  [...study, ...(funding ? [funding] : [])].map((item) => ({ id, ...item })),
);
const claims: Claim[] = [
  ...items.map(({ id, url, proof = [] }) => ({
    id,
    url,
    sources: [url],
    texts: proof,
    test: hasPhrase,
  })),
  ...rosters.map(({ id, list, read = list, also = [], people }) => ({
    id,
    url: list,
    sources: [read, ...also],
    texts: people.map(({ name }) => name),
    test: hasName,
  })),
];

const urls = new Set(
  claims.filter(({ texts }) => texts.length).flatMap(({ sources }) => sources),
);
const pages = new Map(
  await Promise.all(
    [...urls].map(async (url) => [url, await read(url)] as const),
  ),
);

const seen: Seen = {};
const problems: string[] = [];
for (const { id, url, sources, texts, test } of claims) {
  const answers = sources.map((address) => pages.get(address) ?? null);
  const unread = answers.includes(null);
  for (const text of texts) {
    const found = answers.some((page) => page !== null && test(page, text));
    const day = found ? today : unread ? before[url]?.[text] : undefined;
    if (!day) {
      const reason = unread ? "no respondió" : "ya no dice";
      problems.push(`${id}: ${url} ${reason} «${text}»`);
      continue;
    }
    seen[url] = { ...seen[url], [text]: day };
    if (daysSince(day) > maxDaysUnseen)
      problems.push(`${id}: ${url} no responde desde el ${day}: «${text}»`);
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
