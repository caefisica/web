# Theses

`/tesis/` lists the bachelor's and master's theses and the professional
sufficiency works of the Faculty of Physical Sciences. Each has its page at
`/tesis/<number>/`, the number of its Cybertesis handle.

`data/theses.json` and `data/defences.json` are generated outside this
repository, from [Cybertesis](https://cybertesis.unmsm.edu.pe) and from the
faculty's Facebook page. The PDF is not copied: the page links the record.

## `data/theses.json`

`fetched` is the date of the copy. Each thesis has title, authors, advisers,
jury, year, degree, topics, abstract, handle, licence and:

| Field   | Content                                                                      |
| ------- | ---------------------------------------------------------------------------- |
| `area`  | First OECD code of the record. The [area](research.md) shown can be another. |
| `slugs` | Forms in which the site could name an author or adviser.                     |
| `terms` | Topics the body uses at least three times and the record does not state.     |

`terms` lets search find the thesis, under "También trata". A term in 5% of the
records or in 15% of the bodies is too general and is left out. A scan without
text has none.

`data/person-page.html` links a name to the first of its `slugs` with a page. An
adviser's ORCID is kept only when the record names one adviser, because
Cybertesis lists ORCIDs in no fixed order.

## `data/defences.json`

Each invitation has candidate, degree, title, month, jury with its roles, link
and:

| Field    | Content                                                                                           |
| -------- | ------------------------------------------------------------------------------------------------- |
| `date`   | The day it states, if it does. Otherwise the row shows the month.                                 |
| `thesis` | Cybertesis number, when an author shares two words of the name with the candidate, one a surname. |

Defences of Fluid Mechanics Engineering do not enter.

A thesis with its invitation shows the jury by role and the date. The page of
each jury member lists the defence, and the candidate's shows the invitation
until the thesis is in Cybertesis.
