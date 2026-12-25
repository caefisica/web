# Organisations

[Español](../es/organizaciones.md)

`/organizaciones/` has one page for each place in `places` of
`data/physicists.json`: the universities, institutes, state bodies, hospitals
and companies where someone from the [physicists map](fisicos.md#physicists-map)
studied or works. The adapter `content/organizaciones/_content.gotmpl` creates
the pages; there are no content files per organisation.

## Data

Each place has `kind`: `universidad`, `instituto`, `estado`, `hospital` or
`empresa`. The index is one list with a search box and a menu of kinds, in the
order of `layouts/_partials/organizaciones/kinds.html`, which also gives their
names.

A Peruvian place that OpenAlex records also has `research`:

| Field      | Content                                                                                                                                                           |
| ---------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `openalex` | The institution in OpenAlex. Its campuses and laboratories count as its own.                                                                                      |
| `count`    | Works since `research_from` with an author of the institution and a main topic in physics.                                                                        |
| `works`    | The most recent: title, DOI, year, journal and the first authors plus those who have a profile.                                                                   |
| `authors`  | The authors who appear most in those works, with `slug` if they have a profile. The rest have `url` (ORCID or OpenAlex), and `country` and `at`, where they work. |

"Physics" is the subfield of the main topic: physics and astronomy, geophysics,
atmospheric sciences, planetary sciences and radiology, where medical physics
falls.

The authors include co-authors from other institutions, often abroad. They have
no page, since the map gathers the physics of Peru, so
`organizaciones/author-row.html` shows the flag and institution of each author
and links their profile elsewhere.

## People

`layouts/_partials/fisicos/place-groups.html` splits the people of a place into
Trabajan, Trabajaron, Posgrado and Pregrado, in that order: those there today
come first. `fisicos/place-people.html` shows them on the organisation's page,
after its groups and publications. The panel of the map on `/fisicos/` reads the
list from that page, so both show the same. A profile's trajectory links each
organisation's page.

## Page

The page of an organisation and of a research group follow the contract of a
person's page (see [people](contenido.md#people)): each section opens with an
`h2` with its count, and a list of eight rows or more shows five and a button
with the rest. `organizaciones/sections.html` and `grupos/sections.html` build
the sections. An organisation with [job calls](oportunidades.md) for physicists
lists them (`organizaciones/calls.html`). A group's `summary` is the paragraph
under its title.

## Update

The data come from the same tools as the physicists map. A new organisation
enters when someone on the map studied or works there.
