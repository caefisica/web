// The Pagefind engine. It is about 155 KB, so it loads when a reader shows
// that they are about to search.
import params from "@params";
import { loadVocabulary } from "./vocabulary";

export type Result = {
  url: string;
  excerpt: string;
  meta: { title?: string; section?: string };
};

export type Found = { results: { id: string; data(): Promise<Result> }[] };

export type Pagefind = {
  options(options: object): Promise<void>;
  init(): Promise<void>;
  search(query: string | null, options?: object): Promise<Found>;
  filters(): Promise<object>;
  /** Null when a later search took the place of this one. */
  debouncedSearch(
    query: string,
    options?: object,
    timeout?: number,
  ): Promise<Found | null>;
};

const cacheTag = document.getElementById("search")?.dataset.build;

let engine: Promise<Pagefind> | undefined;

export function loadPagefind(): Promise<Pagefind> {
  engine ??= start().catch((error: unknown) => {
    engine = undefined;
    throw error;
  });
  return engine;
}

async function start(): Promise<Pagefind> {
  warm().catch(() => {});
  const pagefind: Pagefind = await import(`${params.bundlePath}pagefind.js`);
  loadVocabulary().catch(() => {});

  await pagefind.options({
    excerptLength: 16,
    metaCacheTag: cacheTag,
    ranking: { metaWeights: { keywords: 10 }, pageLength: 0.2 },
  });
  await pagefind.init();

  pagefind.filters().catch(() => {});
  return pagefind;
}

// Must request the same URLs as Pagefind, which then reads them from the HTTP cache.
async function warm() {
  const get = (file: string) =>
    fetch(params.bundlePath + file).then((r) => r.arrayBuffer());
  get("pagefind-worker.js").catch(() => {});

  const entry = await fetch(
    `${params.bundlePath}pagefind-entry.json?ts=${cacheTag}`,
  ).then((r) => r.json());
  const [language] = Object.values(entry.languages) as {
    hash: string;
    wasm: string;
  }[];

  await Promise.all([
    get(`pagefind.${language.hash}.pf_meta`),
    get(`wasm.${language.wasm}.pagefind`),
  ]);
}
