# Deployment

[Español](../es/despliegue.md)

The site is published at `https://web.caefisica.workers.dev/`, the `web` Worker
of the `caefisica` Cloudflare account. It serves the `public/` folder that
`bun run build` generates (see [architecture](architecture.md)). The host comes
from `baseURL` in
[`config/_default/config.toml`](../../config/_default/config.toml); change it
only there.

## Cloudflare

[`wrangler.toml`](../../wrangler.toml) defines the Worker:

- `account_id` is the account that receives the deployment.
- `assets.directory = "./public"` serves the site.
- `main = "./worker/index.ts"` answers `/api/*` (`run_worker_first`) and the
  paths with no file, which return `404.html`. Every other path is a static file
  and does not run the script.

A deploy takes a few seconds to reach the whole network. Meanwhile a new page
can ask for its stylesheet where the previous files still are, and get a 404.
The Worker marks that 404 `no-store`, so a reload asks for the file again.

## Search log

When a reader closes the search dialog or leaves the page, `report.ts` sends the
last search to `POST /api/search`: the words, the number of results, and the
shorter search shown when nothing matched. The prefixes typed on the way are not
sent. The Worker writes them to the `searches` dataset of Workers Analytics
Engine, bound as `SEARCHES`. It stores no IP, cookie, user agent or page.
Analytics Engine keeps the data for three months.

`bun run searches [days]` prints the most frequent searches of the last 7 days
and those that found nothing. It needs `CLOUDFLARE_ANALYTICS_TOKEN`, a token
with the account permission **Account Analytics: Read**. The deploy token does
not need it.

## Visit log

In production, each page sends one view on load to `POST /api/visit`, from
`visit.ts`: its path and the host of the site that linked to it. The Worker adds
the country Cloudflare reports and writes the view to the `visits` dataset,
bound as `VISITS`. It drops bots that name themselves in the user agent. It
stores no IP, cookie, user agent or anything that joins two visits, so it counts
views, not people. The [privacy policy](../../content/privacidad/index.md)
describes this; change it when what is stored changes.

`bun run visits [days]` prints the views by day, country, linking site and page,
with the same token.

## Publishing

The `deploy` job of [`ci.yml`](../../.github/workflows/ci.yml) publishes the
site. It needs the `check` job and runs on a push to `master` or when the
workflow is launched by hand on `master`. Its steps:

1. Fails with a message if the `CLOUDFLARE_API_TOKEN` secret is missing.
2. Clones the repository with its full history, because `enableGitInfo` computes
   each page's last-modified date from git.
3. Installs the tools in `mise.toml`.
4. Runs `bun run deploy`. It installs the dependencies in `bun.lock`, builds
   once with `bun run build` and uploads `public/` to Cloudflare
   (`wrangler deploy`).

Deployments queue: a new one waits for the one in progress to finish. When
`deploy` succeeds, the `lighthouse` job audits the Cloudflare site.

### Deploy from scratch

To publish the site with your own accounts:

1. In the Cloudflare dashboard open **Workers & Pages** and copy the **Account
   ID** from _Account Details_. Paste it into `account_id` of `wrangler.toml`.
2. In Cloudflare open **My Profile > API Tokens > Create Token > Custom token**.
   Give it the account permission **Workers Scripts: Edit** on that account.
3. In GitHub open **Settings > Secrets and variables > Actions**. In _Secrets_
   create `CLOUDFLARE_API_TOKEN` with the token.
4. Change `baseURL` in `config/_default/config.toml` and the URLs of
   [`audit_lighthouse.yml`](../../.github/workflows/audit_lighthouse.yml) to the
   host of your Worker.
5. Push to `master` or launch the `checks` workflow from the **Actions** tab.

### Deploy by hand

With the token in the environment, from the repository root:

```bash
export CLOUDFLARE_API_TOKEN=<Cloudflare token>
bun run deploy
```

`bun run deploy` builds before it publishes.

## Search

`bun run build` runs `pagefind --site public` after `hugo`. Pagefind indexes the
content of pages inside the container with the `data-pagefind-body` attribute
([`layouts/baseof.html`](../../layouts/baseof.html)) and writes the index and
its API to `public/pagefind/`.
[`search/query.ts`](../../layouts/_partials/search/query.ts) queries that API,
and `results.ts` draws what it finds in the dialog of
[`search/dialog.html`](../../layouts/_partials/search/dialog.html). Each page
except the home page carries the `section` metadata with its section path, which
the result shows above the title. Where the search loads:
[architecture](architecture.md).

The page loads only `dialog.ts` with its modules, about 4 KB. The Pagefind
engine, its WebAssembly, the filter index and `search-words.json` load when a
pointer enters a search button or the dialog opens, about 155 KB. A search then
fetches the index chunk that holds its words, about 40 KB, and a fragment for
each result shown.

Pagefind fetches its files in a chain: `pagefind.js`, its worker,
`pagefind-entry.json`, then the metadata and the WebAssembly. `pagefind.ts`
fetches the last four in parallel with `pagefind.js`, and Pagefind reads them
from the browser cache. Two settings make the URLs match and the files
cacheable:

- `metaCacheTag` is the build's tag
  ([`search/cache-tag.html`](../../layouts/_partials/search/cache-tag.html)),
  which Pagefind appends to the entry URL.
- `_headers` caches `/pagefind/` for 5 minutes, and the files with a content
  hash in their names (metadata, index, filter, fragment) for a year.

The ranking uses `pageLength: 0.2` instead of Pagefind's 0.75, because the
default ranks long hub pages (a course, a university, the study plan) under
short pages that mention the word once.

[`search/keywords.html`](../../layouts/_partials/search/keywords.html) gives a
page the words readers search for that it never says: the front matter
`keywords`, a course's code and its number in digits ("Cálculo 1"), and a
university's acronym. Search weighs them above the title. Those words and a
course's title also go, lowercase and without accents, into the `exact` filter:
a search equal to one of them puts that page first, so "uni" finds the
Universidad Nacional de Ingeniería before every page that says "universidad".
Search sends the filter with the query. A filter searched without a query makes
Pagefind fetch the whole index, about 2 MB.

Hugo also writes `public/search-words.json`
([`layouts/index.words.json`](../../layouts/index.words.json)): every word of
four letters or more in a page title or keywords, the most used first. Pagefind
has no typo tolerance and matches an unknown word through any indexed word it
starts with, so "optcia" finds pages about "opt". A searched word of four
letters or more is known when a word in that list starts with it, or its best
result marks a word that does. Search swaps an unknown word for the closest
listed word: one edit away for a word of up to five letters, two for a longer
one, and the more used word on a tie. It then shows "¿Quisiste decir «óptica»?"
with the results for the corrected search.

Pagefind requires every word to match, so one extra word can empty the list.
When a search of several words finds nothing, search drops the word with the
fewest results of its own until some results come back, and shows the shorter
search.

`bun run dev` runs `build` first, so the index also exists locally and search
works.

## Headers

Hugo generates `public/_headers` from
[`layouts/index.headers`](../../layouts/index.headers), and Cloudflare reads it.

A page that moves leaves no redirect: change the links to it in the same commit.

The `Content-Security-Policy` is built from the lists in
[`data/fixes/headers.yml`](../../data/fixes/headers.yml). `bun run csp` reads
the built pages and fails for each external image, script, frame, media or
stylesheet origin the policy blocks. `bun run check` runs it after the build.
Pagefind needs `'wasm-unsafe-eval'` in `scriptsrc`.

## Tool versions

[`mise.toml`](../../mise.toml) pins the version of each tool. The GitHub
workflows read them from there. Change a version only in `mise.toml`. The
Pagefind version is pinned in `package.json`.

## GitHub workflows

Every workflow can be launched by hand.

| Workflow                 | When                                                                                                        | What it does                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| ------------------------ | ----------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `ci.yml`                 | Pull request and push to `master`                                                                           | `check`: `bun run check`. On `master`, `deploy` publishes the site and then `lighthouse` audits it.                                                                                                                                                                                                                                                                                                                                            |
| `check_broken_links.yml` | Pull request that changes `content/`; Mondays                                                               | Runs `bun run links [ref]`: [lychee](https://lychee.cli.rs/) checks the `http` and `https` links with [`lychee.toml`](../../lychee.toml): on a pull request, those of the files it changes; on Mondays, those of all of `content/`, `data/abroad.yaml` and `data/abroad-people/`. Fails if a link does not respond, and the log names the page and the link. It uses only the workflow's `GITHUB_TOKEN`, with read permission. It skips Drive. |
| `drive_links.yml`        | Pull request that changes `content/`, `config/` or `data/playlists/`, for the links it adds; daily, for all | Runs `bun run drive [ref]`: [`scripts/drive.ts`](../../scripts/drive.ts) asks the drive index about every Drive file and folder the text links and every lesson of a Drive playlist, and requests the ones the index does not hold from Google with no session and no redirects followed. Fails if one does not answer 200, meaning it is private or gone, and the log names the link and the file that holds it.                              |
| `requirements.yml`       | Pull request that changes `data/abroad.yaml` or its check; Mondays                                          | Runs `bun run requirements`, which looks for each postgraduate requirement on its official page, and on Mondays publishes the result. Fails if one is no longer there ([Requirements that change](posgrado-extranjero.md#requirements-that-change)).                                                                                                                                                                                           |
| `audit_lighthouse.yml`   | Manual run, or the `lighthouse` job of `ci.yml` after `deploy`                                              | Lighthouse audit of `https://web.caefisica.workers.dev/` and `/blog/` against the budget in `.github/budget.json`. It measures each URL three times and compares the median of the three runs with the budget; [`.github/lighthouserc.cjs`](../../.github/lighthouserc.cjs) turns the budget into assertions on the median.                                                                                                                    |
