// Reads the official pages behind the requirements in data/abroad.yaml and
// records in data/abroad-seen.json the day each `proof` phrase was last there.
// The site shows a requirement only while its proof is recent, so a page that
// changes, disappears or stops answering takes its requirement down.
//
// Exits 1 with one line per requirement that a person has to reread.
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

const source = "data/abroad.yaml";
const output = "data/abroad-seen.json";
// The layout reads the same limit: _partials/posgrado-extranjero/requirement.html.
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
      if (response.ok) return plain(await pageText(await response.text()));
    } catch {
      // Tried again below.
    }
  }
  return null;
}

const phrases = new Map<string, Set<string>>();
for (const { study, funding } of institutions) {
  for (const { url, proof = [] } of [...study, ...(funding ? [funding] : [])]) {
    if (proof.length)
      phrases.set(url, new Set([...(phrases.get(url) ?? []), ...proof]));
  }
}

const unanswered = new Set<string>();
const seen: Seen = Object.fromEntries(
  await Promise.all(
    [...phrases].map(async ([url, wanted]) => {
      const text = await read(url);
      if (text === null) unanswered.add(url);
      const days = [...wanted].flatMap((phrase) => {
        const day =
          text === null
            ? before[url]?.[phrase]
            : text.includes(plain(phrase)) && today;
        return day ? [[phrase, day]] : [];
      });
      return [url, Object.fromEntries(days)];
    }),
  ),
);
await write(output, `${JSON.stringify(seen, null, 2)}\n`);

const problems: string[] = [];
for (const { id, checked, study, funding } of institutions) {
  for (const { url, proof = [], until } of [
    ...study,
    ...(funding ? [funding] : []),
  ]) {
    for (const phrase of proof) {
      const day = seen[url]?.[phrase];
      if (!day) {
        const reason = unanswered.has(url) ? "no respondió" : "ya no dice";
        problems.push(`${id}: ${url} ${reason} «${phrase}»`);
      } else if (daysSince(day) > maxDaysUnseen) {
        problems.push(`${id}: ${url} no responde desde el ${day}`);
      }
    }
    if (until && until < today)
      problems.push(`${id}: ${url} venció el ${until}`);
  }
  if (daysSince(checked) > maxDaysUnread) {
    problems.push(`${id}: nadie relee sus páginas desde el ${checked}`);
  }
}

for (const url of unanswered) console.warn(`::warning::Sin respuesta: ${url}`);
for (const problem of problems) console.error(`::error::${problem}`);
console.log(`${phrases.size} páginas leídas, ${problems.length} problemas.`);
if (problems.length) process.exit(1);
