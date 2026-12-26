# Organisations

`/organizaciones/<id>/` is the page of a place in `places` of
`data/physicists.json`, where someone of the [physicists map](physicists.md)
studied or works. The file is generated outside this repository.

`kind` is `universidad`, `instituto`, `estado`, `hospital` or `empresa`.
`layouts/_partials/organizaciones/kinds.html` gives their names and order.

A Peruvian place that OpenAlex records also has `research`:

| Field      | Content                                                                                                   |
| ---------- | --------------------------------------------------------------------------------------------------------- |
| `openalex` | The institution in OpenAlex. Its campuses and laboratories count as its own.                              |
| `count`    | Physics works since `research_from` with an author of the institution.                                    |
| `works`    | The most recent.                                                                                          |
| `authors`  | Who signs most of those works: `slug` with a profile here, or `url`, `country` and `at`, where they work. |

A work is physics when its main topic in OpenAlex is physics and astronomy,
geophysics, atmospheric sciences, planetary sciences or radiology, where medical
physics falls.

## What the page shows

Its people (`fisicos/place-groups.html`), those who work there today first; its
[groups](groups.md); its publications; and its [job calls](opportunities.md) for
physicists.

The page of a person, of an organisation and of a group share one form: each
section opens with an `h2` and its count, and a list of eight rows or more shows
five and a button with the rest.
