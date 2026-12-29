// Finds the pages of a query. A query that finds nothing useful is tried again
// with its words corrected, and then with fewer words.
import { fold } from "./fold";
import { loadPagefind, type Found, type Pagefind } from "./pagefind";
import { closestWord, startsWord } from "./vocabulary";

export type Answer = {
  found: Found;
  /** The query that was answered: the typed one, or the one that replaced it. */
  shown: string;
  how?: "corrected" | "relaxed";
};

const TYPING_MS = 120;
type Lookup = (text: string) => Promise<Found>;

/** Undefined when a later search took the place of this one. */
export async function find(
  query: string,
  isCurrent: () => boolean,
): Promise<Answer | undefined> {
  const pagefind = await loadPagefind();
  if (!isCurrent()) return;
  const typed = await pagefind.debouncedSearch(query, {}, TYPING_MS);
  if (!typed || !isCurrent()) return;

  const found = await pin(pagefind, query, typed);
  if (!isCurrent()) return undefined;

  const lookup = reuseSearches(pagefind, query, typed);
  // A missing spelling dictionary must not hide the reader's original results.
  const corrected = await correct(pagefind, query, lookup).catch(
    () => undefined,
  );
  if (!isCurrent()) return;
  if (corrected) return corrected;

  const relaxed = found.results.length
    ? undefined
    : await relax(lookup, query, isCurrent);
  return relaxed ?? { found, shown: query };
}

function reuseSearches(
  pagefind: Pagefind,
  query: string,
  typed: Found,
): Lookup {
  const searches = new Map([[query, Promise.resolve(typed)]]);
  return (text) => {
    const cached = searches.get(text);
    if (cached) return cached;

    const pending = pagefind.search(text);
    searches.set(text, pending);
    return pending;
  };
}

// Puts the pages whose exact name is the query first. A filter searched without
// a query makes Pagefind fetch every index chunk.
async function pin(
  pagefind: Pagefind,
  query: string,
  found: Found,
): Promise<Found> {
  if (!found.results.length) return found;
  const exact = await pagefind.search(query, {
    filters: { exact: fold(query) },
  });
  if (!exact.results.length) return found;

  const first = new Set(exact.results.map((r) => r.id));
  const others = found.results.filter((r) => !first.has(r.id));
  return { results: [...exact.results, ...others] };
}

async function correct(
  pagefind: Pagefind,
  query: string,
  lookup: Lookup,
): Promise<Answer | undefined> {
  const words = await Promise.all(
    query
      .split(/\s+/)
      .map(async (word) =>
        (await isKnown(lookup, word))
          ? word
          : ((await closestWord(word)) ?? word),
      ),
  );
  const shown = words.join(" ");
  if (shown === query) return undefined;

  const found = await pin(pagefind, shown, await lookup(shown));
  return found.results.length ? { found, shown, how: "corrected" } : undefined;
}

async function isKnown(lookup: Lookup, typed: string): Promise<boolean> {
  const folded = fold(typed);
  if (folded.length < 4 || (await startsWord(folded))) return true;

  // Pagefind also finds a word by its stem, so look at what it matched.
  const [best] = (await lookup(typed)).results;
  if (!best) return false;
  const { excerpt } = await best.data();
  return [...excerpt.matchAll(/<mark>(.*?)<\/mark>/g)].some(([, marked]) =>
    fold(marked).startsWith(folded),
  );
}

// Drops the words that nothing holds, and then the rarest ones, until something is found.
async function relax(
  lookup: Lookup,
  query: string,
  isCurrent: () => boolean,
): Promise<Answer | undefined> {
  const words = query.split(/\s+/);
  if (words.length < 2) return undefined;

  const alone = await Promise.all(words.map(lookup));
  const hits = new Map(words.map((w, i) => [w, alone[i].results.length]));
  const kept = words.filter((w) => hits.get(w));

  while (kept.length && isCurrent()) {
    const shown = kept.join(" ");
    const found = await lookup(shown);
    if (found.results.length) return { found, shown, how: "relaxed" };

    const rarest = kept.reduce((a, b) => (hits.get(b)! < hits.get(a)! ? b : a));
    kept.splice(kept.indexOf(rarest), 1);
  }
  return undefined;
}
