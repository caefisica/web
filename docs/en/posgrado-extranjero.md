# Postgraduate study abroad

[Español](../es/posgrado-extranjero.md)

`/posgrado-extranjero/` shows what physics is researched at universities and
institutes outside Peru and how to do a postgraduate degree there. The index
groups the institutes by area and by country; each has its page, created by the
adapter `content/posgrado-extranjero/_content.gotmpl` from `data/abroad.yaml`.

## Data

`data/abroad.yaml` is written by hand.

| Field      | Content                                                                              |
| ---------- | ------------------------------------------------------------------------------------ |
| `areas`    | The areas, in the order they appear. An area missing here stops the build.           |
| `short`    | The short name each area lists.                                                      |
| `place`    | The place's `id` in `data/physicists.json`, if it has one. It links the two pages.   |
| `country`  | Country code. Its name is in `layouts/_partials/fisicos/country.html`.               |
| `research` | The official research page.                                                          |
| `study`    | The degrees: name, admission page (`url`) and, in `note`, what that page asks for.   |
| `funding`  | The funding page and what it says. Left out when the institute does not publish one. |
| `proof`    | Exact phrases of the page at `url` that support the `note`. A note needs them.       |
| `until`    | The last day a `note` holds, when it names a year or a closing date.                 |
| `groups`   | By area, each group's name in Spanish and its page. A group may appear in two areas. |
| `checked`  | The day the institute's pages were read. Its page shows it to the reader.            |

## What enters

An institute enters when it publishes its research groups or lines and the
admission to a postgraduate degree in physics. Those where physicists from Peru
already studied come first. A note says only what the page it links states. News
and events stay out.

## Requirements that change

A requirement comes down on its own when its official page stops saying it.
`bun run requirements`
([`scripts/requirements.ts`](../../scripts/requirements.ts)) opens each page,
looks for the phrases of `proof` and writes in `data/abroad-seen.json` the day
each was last there. The comparison ignores case, accents and punctuation. The
institute's page shows a `note` only if all its phrases were seen in the last 28
days and `until` has not passed. Otherwise it sends the reader to the official
page.

| What happens                        | Effect on the site               |
| ----------------------------------- | -------------------------------- |
| The page drops a phrase, or is gone | The note comes down that day     |
| `until` passes                      | The note comes down that day     |
| The site does not answer            | The note stays for 28 days       |
| The check itself stops running      | Every note comes down in 28 days |

`requirements.yml` runs it every Monday, publishes the result and fails when a
note came down or nobody has reread an institute in a year, so GitHub sends a
mail. The log names the institute, the page and the phrase.

To fix it, read the page, correct `note`, `proof` and `until`, change `checked`
if you reread the whole institute, run `bun run requirements` and commit
`data/abroad-seen.json` with the change. Choose for `proof` the phrase that
holds the fact: the date, the exam or the amount. If the page has no text to
quote, leave `note` out.
