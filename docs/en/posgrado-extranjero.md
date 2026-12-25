# Postgraduate study abroad

[Español](../es/posgrado-extranjero.md)

`/posgrado/` shows what physics is researched at universities and institutes
outside Peru and how to do a postgraduate degree there: the countries from the
nearest to Lima to the farthest, filtered by area. Each institute has its page
at `/posgrado/<id>/`, created by the adapter `content/posgrado/_content.gotmpl`
from `data/abroad.yaml`.

## Data

`data/abroad.yaml` is written by hand.

| Field        | Content                                                                                                                                                                 |
| ------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `short`      | The short name each area lists.                                                                                                                                         |
| `place`      | The place's `id` in `data/physicists.json`, if it has one. It links the two pages.                                                                                      |
| `lat`, `lon` | Where it stands on the map, in degrees. Only without `place`, whose coordinates are used otherwise.                                                                     |
| `country`    | Country code. Its name is in `layouts/_partials/fisicos/country.html`.                                                                                                  |
| `research`   | The official research page.                                                                                                                                             |
| `roster`     | `partial` when the list of [professors](#professors) leaves people out.                                                                                                 |
| `study`      | The degrees: name, admission page (`url`) and, in `note`, what that page asks for.                                                                                      |
| `funding`    | The funding page and what it says. Left out when the institute does not publish one.                                                                                    |
| `proof`      | Exact phrases of the page at `url` that support the `note`. A note needs them.                                                                                          |
| `until`      | The last day a `note` holds, when it names a year or a closing date.                                                                                                    |
| `groups`     | By area id of [`data/areas.yaml`](investigacion.md#areas), each group's name in Spanish and its page. A group may appear in two areas; an unknown area stops the build. |
| `checked`    | The day the institute's pages were read. Its page shows it to the reader.                                                                                               |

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
| `name`  | The name, as that page writes it.                                                  |
| `areas` | Their areas. Each one needs a group in `data/abroad.yaml`, or the build stops.     |
| `url`   | Their own page or their group's. Without one, the name has no link.                |
| `works` | What they research, by their page or the institution's. Left out without a source. |

Emeriti, adjuncts from another institution and people who say they no longer
take students are left out. No email addresses or phone numbers are stored.

The numbers of professors on `/posgrado/`, on each area and on each institute's
page come from these lists (`layouts/_partials/posgrado/professors.html`).
Within a country, the institute with most professors goes first. Someone who
works in two areas counts in both, and once in the total. When the official page
does not name everyone, the institute has `roster: partial` in
`data/abroad.yaml` and its number is shown with a `+`. An area with groups but
nobody in the list shows no number.

The weekly check does not read these lists: a name is fixed by hand when
somebody reports it or rereads the institute.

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

Several universities never answer a GitHub runner. This check and
`bun run links` then ask again through a proxy in Brazil, only for the addresses
that stayed silent. The repository secret `FETCH_PROXY` holds its address, a
Geonode rotating datacenter proxy (`http://user-country-br:password@host:port`).
Without the secret, or when its traffic runs out, a silent site stays silent.

Some servers do not send their intermediate certificate. This check and
`bun run links` read it from `scripts/intermediates.pem`: GlobalSign for the
UFABC, until 21 November 2028, SSL.com for the University of Texas, until 18
October 2032, the two of Sectigo for CICESE and San Marcos, until 21 March 2036,
and HARICA for the Universidad Autónoma de Madrid, until 31 December 2039.

To fix it, read the page, correct `note`, `proof` and `until`, change `checked`
if you reread the whole institute, run `bun run requirements` and commit
`data/abroad-seen.json` with the change. Choose for `proof` the phrase that
holds the fact: the date, the exam or the amount. If the page has no text to
quote, leave `note` out.
