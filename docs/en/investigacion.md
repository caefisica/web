# Research

[Español](../es/investigacion.md)

`/investigacion/` opens with twelve areas of physics. Each has its page at
`/investigacion/<id>/` with what the site holds on it: groups, people who work
in Peru, theses and who advises them, projects, articles, talks, and the places
abroad to study it. A section without entries does not appear. Each list shows
its newest entries and links the full list, already filtered by the area.

## Areas

`data/areas.yaml` lists the areas, in the order every page shows them. Theses,
the journal, projects, talks, groups and
[postgraduate study abroad](posgrado-extranjero.md) use the same twelve.

| Field     | Content                                                               |
| --------- | --------------------------------------------------------------------- |
| `id`      | The address of the page and the value of `?area=` in the lists.       |
| `name`    | The name, in Spanish.                                                 |
| `about`   | One sentence for someone who does not know the area.                  |
| `titles`  | Regular expressions over the title, in lowercase and without accents. |
| `except`  | Optional: a title that matches it does not enter by `titles`.         |
| `sources` | By list, the labels of the original source that mean this area.       |

`content/investigacion/_content.gotmpl` creates one page per area, and
`layouts/_partials/investigacion/items.html` gathers its entries. Its drawing is
`assets/areas/<id>.svg`: a new area needs one, or the build stops.

## How an entry is sorted

`layouts/_partials/data/areas-of.html` gives the areas of each entry, in this
order:

1. `data/area-fixes.yaml`, if it names the entry.
2. `titles`: the entry enters every area that matches its title.
3. `sources`: the label it came with, only when no title matched.

An entry that none of the three sorts has no area. It stays in its list and in
search. Do not guess: a wrong area misleads more than a missing one.

Groups have no title rule, so each one is in `data/area-fixes.yaml`. A new group
needs its line there. People use `sources.people`, the area OpenAlex gives them;
an area without that label shows no people.

## Correct an area

When one entry is wrong, add its id to `data/area-fixes.yaml` with the right
areas, or with an empty list to leave it without one. When several are wrong for
the same word, change `titles` or `except`, and check in the lists what else
moved.

## Guides

Each guide is a page in `content/investigacion/` and an entry in `menus.toml`
with `params.guide = true`, which puts it in the section "Para investigar".

| Page         | What it answers                                                 |
| ------------ | --------------------------------------------------------------- |
| `buscar.md`  | Which search engine to use and how to read a paid journal.      |
| `fondos.md`  | The ProCiencia calls: amounts, requirements and dates.          |
| `renacyt.md` | How to enter the register of researchers and the points needed. |

`buscar.md` keeps its links in `links`, in groups. A group can have an `about`
that explains how to use it.

The points and levels of RENACYT are in `data/renacyt.yaml`. The
`renacyt-points` shortcode shows them and the calculator adds them up, so a
change in the regulation is made only there. `bun run test:scripts` tests the
sum.

ProCiencia publishes new rules every year. When you update `fondos.md`, change
the review date at the end of the page too.
