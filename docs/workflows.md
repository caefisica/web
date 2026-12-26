# Workflows

Every workflow can be launched by hand from the **Actions** tab.

| Workflow                 | When                                                                        | Runs                                                   |
| ------------------------ | --------------------------------------------------------------------------- | ------------------------------------------------------ |
| `ci.yml`                 | Pull requests, `master` and a schedule                                      | `bun run check`; on `master`, the deploy and the audit |
| `check_broken_links.yml` | Pull requests that change `content/`; Mondays                               | `bun run links [ref]`                                  |
| `drive_links.yml`        | Pull requests that change `content/`, `config/` or `data/playlists/`; daily | `bun run drive [ref]`                                  |
| `requirements.yml`       | Pull requests that change `data/abroad.yaml` or its check; Mondays          | `bun run requirements`                                 |
| `harvest.yml`            | Every morning                                                               | `bun run harvest`                                      |
| `audit_lighthouse.yml`   | After a deploy                                                              | Lighthouse                                             |

- **`links`** checks the external links with [`lychee.toml`](../lychee.toml):
  those of the files a pull request changes, or all of them on Mondays. It
  leaves Drive to the next one.
- **`drive`** asks the Drive index for each file and folder the site links, and
  then Google, without a session. It fails when a reader could not open one: the
  file is private or gone. A pull request checks only the links it adds.
- **`requirements`** checks the
  [requirements of each university](postgraduate-abroad.md#requirements-that-change).
- **`harvest`** collects the [job calls](opportunities.md#the-daily-run).
- **Lighthouse** audits, as a phone, one page of each kind on the published
  site. It takes the median of three runs and compares it with
  [`lighthouserc.cjs`](../.github/lighthouserc.cjs): 100 in accessibility, best
  practices and SEO, 95 in performance.

The log of a failed check names the link and the page or file that holds it.
