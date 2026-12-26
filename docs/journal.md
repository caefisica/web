# Journal

`/revista/` lists the articles of the _Revista de Investigación de Física_ of
the UNMSM by issue. An article opens its full text, and an author with a profile
links to it.

`data/journal.json` is generated outside this repository, from Crossref, the
library archive on sisbib and OpenAlex. The journal's own site asks to confirm
that you are human, so nothing is copied from it.

| Field      | Content                                                                     |
| ---------- | --------------------------------------------------------------------------- |
| `fetched`  | Date of each copy: `crossref` and `sisbib`.                                 |
| `issues`   | `volume`, `number` (`1-2` if double), `year` and `articles`.                |
| `articles` | Title, `url` of the full text, `doi`, `pages`, `area` and `authors`.        |
| `authors`  | Name, and `slug` with a profile.                                            |
| `byline`   | Printed signature of an article from sisbib without a DOI. It links nobody. |

An author matches a profile by ORCID, or by name with the rule of the
[groups](groups.md#which-groups-enter).

`area` comes from OpenAlex and applies when the title does not
[sort the article](research.md#how-an-entry-is-sorted).

`year` is empty when it is later than that of a higher volume: some old issues
were registered in Crossref with the date of registration.
