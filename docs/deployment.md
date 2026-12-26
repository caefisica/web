# Deployment

A push to `master` publishes the site: the `deploy` job of
[`ci.yml`](../.github/workflows/ci.yml) runs after the checks pass. By hand,
from the repository root:

```bash
export CLOUDFLARE_API_TOKEN=<Cloudflare token>
bun run deploy
```

This builds the site and uploads `public/` to the Worker `web`, at
<https://web.caefisica.workers.dev/>. Clone the full history first, because each
page takes its date from git.

## The Worker

[`wrangler.toml`](../wrangler.toml) defines it. Cloudflare serves the files of
`public/` without running code. [`worker/index.ts`](../worker/index.ts) answers
only `/api/*` and the paths with no file, which return `404.html`.

A deploy takes a few seconds to reach the whole network, and meanwhile a new
page can ask for a stylesheet that is not there yet. The Worker marks that 404
`no-store`, so a reload asks again.

## With your own accounts

1. In Cloudflare open **Workers & Pages**, copy the **Account ID** and paste it
   into `account_id` of `wrangler.toml`.
2. Open **My Profile > API Tokens > Create Token > Custom token** and give it
   the account permission **Workers Scripts: Edit**.
3. In GitHub open **Settings > Secrets and variables > Actions** and create the
   secret `CLOUDFLARE_API_TOKEN`.
4. Change `baseURL` in
   [`config/_default/config.toml`](../config/_default/config.toml) and the URLs
   of [`audit_lighthouse.yml`](../.github/workflows/audit_lighthouse.yml).
5. Push to `master`, or launch the `checks` workflow from the **Actions** tab.

## Headers

Hugo writes `public/_headers` from
[`layouts/index.headers`](../layouts/index.headers).

The `Content-Security-Policy` comes from the lists in
[`data/fixes/headers.yml`](../data/fixes/headers.yml). Add there the origin of a
new external image, script, frame, media file or stylesheet. `bun run csp` reads
the built pages and fails for each one the policy blocks.

## Searches and visits

```bash
bun run searches [days]
bun run visits [days]
```

The first prints the most frequent searches and those that found nothing. The
second prints the page views by day, country, linking site and page. Both cover
7 days by default, and need `CLOUDFLARE_ANALYTICS_TOKEN`, a token with the
permission **Account Analytics: Read**.

The Worker writes them to Workers Analytics Engine, which keeps them for three
months:

| Address            | Sent                                                   | Dataset    |
| ------------------ | ------------------------------------------------------ | ---------- |
| `POST /api/search` | On closing the search: the words and how many results. | `searches` |
| `POST /api/visit`  | On load, in production: the path and the linking host. | `visits`   |

A view also gets the country Cloudflare reports. Bots that name themselves are
dropped. Neither stores an IP, a cookie, a user agent or anything that joins two
visits. The [privacy policy](../content/privacidad/index.md) says so: change it
when what is stored changes.

## Tool versions

[`mise.toml`](../mise.toml) pins each tool, and the workflows read it. The
version of Pagefind is in `package.json`.
