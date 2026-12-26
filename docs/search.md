# Search

`bun run build` indexes the built pages with [Pagefind](https://pagefind.app).
`bun run dev` builds once first, so search works there too.

To make a page easier to find, give it the words readers use and the page never
says:

```yaml
keywords: ["boleto", "ticket"]
```

[`search/keywords.html`](../layouts/_partials/search/keywords.html) adds a
course's code, its number in digits ("Cálculo 1") and a university's acronym by
itself. These words weigh more than the title.

## What is indexed

The content inside `data-pagefind-body`, in
[`layouts/baseof.html`](../layouts/baseof.html). Put
`data-pagefind-ignore="all"` on what is not the page's own text, such as a menu.
Formulas are left out.

## When a search finds little

- **An exact name goes first.** A search equal to a keyword or a course's title
  puts that page on top, so "uni" finds the Universidad Nacional de Ingeniería
  before every page that says "universidad". This is the `exact` filter.
- **A misspelled word is corrected.** Pagefind has no typo tolerance, so Hugo
  writes `search-words.json` with the words of titles and keywords. An unknown
  word becomes the closest one: one edit away up to five letters, two for a
  longer word. The page then says "¿Quisiste decir «óptica»?".
- **An extra word is dropped.** Pagefind needs every word to match. When a
  search finds nothing, the word with the fewest results goes until some come
  back.

## Where the code is

| File                                                                | Does                                                       |
| ------------------------------------------------------------------- | ---------------------------------------------------------- |
| [`search/dialog.ts`](../layouts/_partials/search/dialog.ts)         | Opens the dialog. The only one that loads with the page.   |
| [`search/pagefind.ts`](../layouts/_partials/search/pagefind.ts)     | Loads the engine when a pointer enters a search button.    |
| [`search/query.ts`](../layouts/_partials/search/query.ts)           | Runs a search, with the rules above.                       |
| [`search/vocabulary.ts`](../layouts/_partials/search/vocabulary.ts) | Finds the closest word to one it does not know.            |
| [`search/results.ts`](../layouts/_partials/search/results.ts)       | Draws the suggestions, the results and the messages.       |
| [`search/report.ts`](../layouts/_partials/search/report.ts)         | Sends the [search log](deployment.md#searches-and-visits). |
| [`index.words.json`](../layouts/index.words.json)                   | Writes the list of words.                                  |

Keep these settings:

- `pageLength: 0.2`. The default, 0.75, puts short pages that say the word once
  above a course or a university.
- `metaCacheTag`, the tag of the build. Pagefind adds it to the address of its
  first file, and `pagefind.ts` has to ask for the same address to load the
  files in parallel.
- The `exact` filter goes only with a query. Without one, Pagefind downloads the
  whole index.
