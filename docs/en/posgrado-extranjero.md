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

## Professors

`data/abroad-people/ID.yaml` names, for the institution `ID`, the people who can
supervise a student. The page lists them under each area, so a reader sees what
each one works on before choosing.

| Field   | Content                                                                            |
| ------- | ---------------------------------------------------------------------------------- |
| `list`  | The official page that names these people.                                         |
| `also`  | The other pages of that list, if it takes more than one. Optional.                 |
| `read`  | The address with the names, if `list` loads them with JavaScript. Optional.        |
| `name`  | The name, in words that are on that page. Their order does not matter.             |
| `areas` | Their areas. Each one needs a group in `data/abroad.yaml`, or the build stops.     |
| `url`   | Their own page or their group's. Without one, the name has no link.                |
| `works` | What they research, by their page or the institution's. Left out without a source. |

Emeriti, adjuncts from another institution and people who say they no longer
take students are left out. No email addresses or phone numbers are stored. If
the check cannot read the pages that name them (behind a bot check, for
example), the page links the official list from `study` and names nobody. The
check does not get around that control.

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

A professor follows the same rule: they leave the page when `list` stops naming
them.

Some servers do not send their intermediate certificate. This check and
`bun run links` read it from `scripts/intermediates.pem`: GlobalSign for the
UFABC, until 21 November 2028, and SSL.com for the University of Texas, until 18
October 2032.

To fix it, read the page, correct `note`, `proof` and `until`, change `checked`
if you reread the whole institute, run `bun run requirements` and commit
`data/abroad-seen.json` with the change. Choose for `proof` the phrase that
holds the fact: the date, the exam or the amount. If the page has no text to
quote, leave `note` out.
