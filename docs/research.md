# Research

`data/areas.yaml` lists the twelve areas of physics, in the order every page
shows them. `/investigacion/<id>/` gathers what the site holds on one: groups,
people, theses, projects, articles, talks and places abroad. Those lists filter
by the same areas, with `?area=<id>`.

| Field     | Content                                                               |
| --------- | --------------------------------------------------------------------- |
| `id`      | Its address and the value of `?area=`.                                |
| `name`    | Name, in Spanish.                                                     |
| `about`   | One sentence for someone who does not know the area.                  |
| `titles`  | Regular expressions over the title, in lowercase and without accents. |
| `except`  | Optional: a title that matches it does not enter by `titles`.         |
| `sources` | By list, the labels of the original source that mean this area.       |

A new area needs its drawing at `assets/areas/<id>.svg`, or the build stops.

## How an entry is sorted

`layouts/_partials/data/areas-of.html` takes the first that applies:

1. `data/area-fixes.yaml`, if it names the entry.
2. `titles`: every area that matches the title.
3. `sources`: the label the entry came with.

An entry that none sorts has no area and stays in its list. Do not guess: a
wrong area misleads more than a missing one.

## Correct an area

For one entry, add its id to `data/area-fixes.yaml` with the right areas, or
with an empty list. A [research group](groups.md) always needs its line there.

When several are wrong for the same word, change `titles` or `except`, and check
in the lists what else moved.

## Guides

A guide is a page in `content/investigacion/` and an entry in `menus.toml` with
`params.guide = true`.

| Page         | What it answers                                                 |
| ------------ | --------------------------------------------------------------- |
| `buscar.md`  | Which search engine to use and how to read a paid journal.      |
| `fondos/`    | The ProCiencia calls: amounts, requirements and dates.          |
| `renacyt.md` | How to enter the register of researchers and the points needed. |

ProCiencia publishes new rules every year: replace the copy in `fondos/` too.
The points of RENACYT are only in `data/renacyt.yaml`.
