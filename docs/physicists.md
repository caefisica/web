# Physicists map

`/fisicos/` draws a globe with the institutions where the people of
`data/physicists.json` studied or worked, and finds them by name, institution or
area. The file is generated outside this repository: to correct a person, open
an issue.

## Who enters

Someone who:

- has a finished degree in physics, astrophysics, biophysics or geophysics from
  a university in Peru;
- works in physics with another training, as a researcher or a specialist in a
  physical science;
- is on the staff of the Physics Section of the PUCP, whatever their degree.

Meteorology and physical oceanography count as physics. Routine forecasting,
geology without geophysics, physical education, physical therapy and teaching do
not. A degree in progress does not count.

## `data/physicists.json`

`fetched` is the date of the copy. `places` lists the institutions with their
coordinates, null when they have none. `programs` lists the schools and stay
programmes that at least two people went to; each has a page at
`/programas/<id>/`. `people` has one entry per person:

| Field       | Content                                                                                    |
| ----------- | ------------------------------------------------------------------------------------------ |
| `source`    | Where the entry comes from: `ctivitae`, `pucp`, `orcid` or `web`, which has `site`.        |
| `degree`    | Highest degree, or null.                                                                   |
| `track`     | Training: physics, geophysics, engineering or other.                                       |
| `studied`   | Degrees, with institution, level, years and, when published, `thesis`.                     |
| `works`     | Current posts.                                                                             |
| `jobs`      | All posts.                                                                                 |
| `visits`    | Research stays (`visit`) and schools (`school`), with `program` when `programs` holds it.  |
| `path`      | The route on the globe: each stop, with what they did there.                               |
| `area`      | Area according to OpenAlex, or null with few publications.                                 |
| `fields`    | Optional: the fields named in their LinkedIn "About".                                      |
| `orcid`     | Their ORCID, or null.                                                                      |
| `links`     | Optional: other profiles, each with `kind` and `url`.                                      |
| `wikipedia` | Optional: their article, when Wikidata carries their ORCID or we checked it is about them. |

Someone in a graduate programme has "Estudiante de…" in `works`, so they show
among those at that institution today.

## The route

The route follows each degree and post by its first year. In one year the degree
goes first, and an entry without a year follows the previous one.

A stop needs a row in `places`: universities, research centres, observatories,
hospitals and technical state agencies. Companies, schools, ministries and banks
stay in the trajectory of the person's page. A stay is a stop; a school is not,
because its row names who organised it and not where it met.

`/fisicos/#ruta-<slug>` opens a person and draws only their route.

## The land masks

```bash
bun run landmask
```

Run it when `data/physicists.json` gains an institution outside Peru or
`data/abroad.yaml` a place. It writes `assets/maps/land.bin`, with a detailed
coast around each one.

For a new country in `data/abroad.yaml`:

1. Add it to `COUNTRY_NUMBERS` in `scripts/atlas.ts` and its capital to
   `data/capitals.yaml`.
2. Run `bun run landmask` and `bun run outlines`, which writes
   `data/outlines.json`.

`land.bin` is little-endian. It starts with the number of masks, a `u8`, and
each mask has:

| Field         | Type     | Content                                       |
| ------------- | -------- | --------------------------------------------- |
| `country`     | 2 × `u8` | Two-letter code; two zeros for all land.      |
| south, west   | `i32`    | Edges of the mask, in hundredths of a degree. |
| cells         | `u16`    | Cells per degree.                             |
| width, height | `u16`    | Size of the mask in cells.                    |
| length        | `u32`    | Bytes its rows take.                          |
| rows          |          | South to north.                               |

A row is a run of LEB128 varints: lengths of cells outside and inside in turn,
starting outside and adding up to the width. A cell is inside when its centre is
inside the polygons.

## The globe on other pages

Every map of the site is [`ui/globe.ts`](../layouts/_partials/ui/globe.ts), with
its parts in `ui/globe/`. `layouts/fisicos/list.ts` adds the search, the routes
and the panel of `/fisicos/`. `ui/place-map.html` puts it beside a list of
places, on the home page, on each area and on each institution abroad.
