# Postgraduate study abroad

Add an institution to `data/abroad.yaml`, its professors to
`data/abroad-people/<id>.yaml`, and check its requirements:

```bash
bun run requirements
```

Its page is `/posgrado/<id>/`. `/posgrado/` lists the countries from the nearest
to Lima to the farthest.

## What enters

An institution that publishes its research groups or lines and the admission to
a postgraduate degree in physics. Those where physicists from Peru studied come
first. News and events stay out.

## `data/abroad.yaml`

| Field        | Content                                                                                                |
| ------------ | ------------------------------------------------------------------------------------------------------ |
| `short`      | Short name, for the areas.                                                                             |
| `place`      | Its `id` in `data/physicists.json`, if it has one.                                                     |
| `lat`, `lon` | Its position, in degrees. Only without `place`.                                                        |
| `country`    | Country code. For a new one, see [the land masks](physicists.md#the-land-masks).                       |
| `research`   | Official research page.                                                                                |
| `roster`     | `partial` when the list of professors leaves people out. Their number then has a `+`.                  |
| `study`      | The degrees: name, admission page (`url`) and what it asks for (`note`).                               |
| `funding`    | The funding page and what it says. Left out when there is none.                                        |
| `proof`      | Exact phrases of the page at `url` that support the `note`. A note needs them.                         |
| `until`      | Last day a `note` holds, when it names a year or a closing date.                                       |
| `groups`     | By [area](research.md) id, each group's name in Spanish and its page. An unknown area stops the build. |
| `checked`    | Day the institution's pages were read.                                                                 |

A degree that asks for an exam we have practice for takes its id in `exam`. The
page then links the practice while the note shows. `exams`, at the top of the
file, holds the name of each exam and the address of its practice.

A `note` says only what its page states. For `proof`, choose the phrase that
holds the fact: the date, the exam or the amount. When the page has no text to
quote, leave `note` out.

## Professors

`data/abroad-people/<id>.yaml` names who can supervise a student:

| Field   | Content                                                                    |
| ------- | -------------------------------------------------------------------------- |
| `list`  | Official page that names them.                                             |
| `name`  | Name, as that page writes it.                                              |
| `areas` | Their areas. Each needs a group in `data/abroad.yaml`, or the build stops. |
| `url`   | Their own page or their group's.                                           |
| `works` | What they research, by their page or the institution's.                    |

Leave out emeriti, adjuncts from another institution and people who no longer
take students. Do not store emails or phones. No check reads these lists again.

## Requirements that change

`bun run requirements` ([`scripts/requirements.ts`](../scripts/requirements.ts))
opens each page, looks for the phrases of `proof` and writes the day each was
last there in `data/abroad-seen.json`. It ignores case, accents and punctuation.

| What happens                        | Effect on the site               |
| ----------------------------------- | -------------------------------- |
| The page drops a phrase, or is gone | The note comes down that day     |
| `until` passes                      | The note comes down that day     |
| The site does not answer            | The note stays for 28 days       |
| The check itself stops running      | Every note comes down in 28 days |

`requirements.yml` runs it every Monday. It fails when a note came down, or when
nobody has read an institution again in a year. To fix a note:

1. Read the page and correct `note`, `proof` and `until`.
2. Change `checked` if you read the whole institution again.
3. Run `bun run requirements` and commit `data/abroad-seen.json` with the
   change.

## Sites that do not answer

Some universities never answer a GitHub runner. This check and `bun run links`
then ask again through the proxy in the `FETCH_PROXY` repository secret
(`http://user:password@host:port`). Without it, a silent site stays silent.

Some servers do not send their intermediate certificate. Both checks read it
from `scripts/intermediates.pem`:

| Certificate | Sites                          | Last day         |
| ----------- | ------------------------------ | ---------------- |
| GlobalSign  | UFABC                          | 21 November 2028 |
| SSL.com     | University of Texas            | 18 October 2032  |
| Sectigo (2) | CICESE, San Marcos             | 21 March 2036    |
| HARICA      | Universidad Autónoma de Madrid | 31 December 2039 |
