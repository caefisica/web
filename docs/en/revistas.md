# Journals

[Español](../es/revistas.md)

`/revistas/` lists the journals where physicists of Peru publish, each with a
level, and has one page per journal. The site lists what people publish, and a
long list says little without the journals behind it. The adapter
`content/revistas/_content.gotmpl` creates the pages from `data/venues.json`.

The site gives a level to journals only. It never adds the levels up into a
score or a ranking of people: the panel that sets them warns against that use.

## The level

The level comes from the Finnish
[Publication Forum](https://julkaisufoorumi.fi/en) (JUFO), whose panels of
scientists place journals of every field. OpenAlex copies it in each journal's
record.

| `level` | Meaning                                                                      |
| ------- | ---------------------------------------------------------------------------- |
| `2`     | One of the few that lead their field.                                        |
| `1`     | Specialised in research, with peer review and an editorial board of experts. |
| `0`     | The panel does not know the journal, or gave it no level.                    |

JUFO abolishes its level 3 on 1 January 2027, and those journals stay in
level 2. The file follows the new scale even where OpenAlex still gives a 3.
Most journals of Peru have no level, and the page says that this does not make
them bad.

## Data

`data/venues.json` has every place where the works on the site came out:

| Field    | Content                                                                                                                            |
| -------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| `works`  | The venue of each work in `data/physicists.json`, by the work's OpenAlex id.                                                       |
| `venues` | Each venue by its OpenAlex id. `slug` is there only when it has a page, and `people` lists who published there and how many times. |
| `people` | By a person's slug, `n` journals and the six where they publish most.                                                              |
| `team`   | Works with more authors than this are not counted.                                                                                 |

`kind` is `revista`, `congreso`, `repositorio` or `libro`. A journal gets a page
when three people of the [physicists map](fisicos.md#physicists-map) published
there, or when three physics works signed from Peru came out there. Works of
more than 50 authors do not count, because one paper of a large collaboration
would give a person a journal they did not choose.

`cites` is the mean number of citations two years after publication, and `fee`
is what the journal charges to publish an open article, in dollars. `last` is
the last year with articles in OpenAlex, when it is an old one. OpenAlex misses
issues, so the page does not say that the journal ended.

## Where it shows

- `revistas/list.html` draws the index: the levels, then the journals by how
  many people of the map published there.
- `revistas/single.html` draws a journal: its facts, who published there and its
  recent works from Peru.
- `_partials/revistas/venue.html` names the journal in every list of works, with
  its level and a link. It says when a work is in a repository, without peer
  review, or in a congress.
- `_partials/revistas/person.html` lists the journals on a person's page.

## Update

The data come from the same tools as the physicists map. Update `venues.json`
after `physicists.json`: a work without a venue there shows only the name.
