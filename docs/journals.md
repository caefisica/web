# Journals

`/revistas/` lists the journals where physicists of Peru publish, each with its
level, and `/revistas/<slug>/` is the page of one. `data/venues.json` is
generated outside this repository, after `data/physicists.json`.

Give a level only to a journal. Never add levels up into a score or a ranking of
people: the panel that sets them warns against it.

## The level

It comes from the Finnish [Publication Forum](https://julkaisufoorumi.fi/en)
(JUFO), through OpenAlex.

| `level` | Meaning                                                       |
| ------- | ------------------------------------------------------------- |
| `2`     | One of the few that lead their field.                         |
| `1`     | Specialised in research, with peer review and expert editors. |
| `0`     | The panel does not know the journal, or gave it no level.     |

JUFO abolishes its level 3 on 1 January 2027. The file already uses 2 for it.

## `data/venues.json`

| Field    | Content                                                                               |
| -------- | ------------------------------------------------------------------------------------- |
| `works`  | Venue of each work in `data/physicists.json`, by the work's OpenAlex id.              |
| `venues` | Each venue by its OpenAlex id, with `people`: who published there and how many times. |
| `people` | By slug, `n` journals and the six where they publish most.                            |
| `team`   | Works with more authors than this do not count.                                       |

In a venue:

| Field   | Content                                                     |
| ------- | ----------------------------------------------------------- |
| `kind`  | `revista`, `congreso`, `repositorio` or `libro`.            |
| `slug`  | Present when it has a page.                                 |
| `cites` | Mean number of citations two years after publication.       |
| `fee`   | What it charges to publish an open article, in dollars.     |
| `last`  | Last year with articles in OpenAlex, when it is an old one. |

A journal has a page when three people of the [physicists map](physicists.md)
published there, or three physics works signed from Peru came out there.

`_partials/revistas/venue.html` names the venue in every list of works. It says
when a work is in a repository, without peer review, or in a congress. A work
that is not in `works` shows only the name.
