# Projects

`/proyectos/` lists the PROCIENCIA-funded projects in physics or with physicists
on their team. A person's page shows theirs under «Proyectos con fondos
públicos».

`data/grants.json` is generated outside this repository, from the scientific
research, equipment and innovation grants of the
[PROCIENCIA Observatorio](https://observatorio.prociencia.gob.pe/subvenciones).

| Field                  | Content                                                           |
| ---------------------- | ----------------------------------------------------------------- |
| `id`                   | Grant number.                                                     |
| `programme`, `contest` | The call that funds it.                                           |
| `organisation`         | Who receives it. `place` is its [organisation](organisations.md). |
| `start`, `end`         | It is running until `end` has passed.                             |
| `amount`               | In soles.                                                         |
| `area`, `discipline`   | OCDE sub-area and discipline.                                     |
| `leader`, `members`    | Slugs of those with a [profile](people.md).                       |
| `team_total`           | Everyone on the team.                                             |
| `url`                  | Its page in the Observatorio.                                     |

## When a project enters

When its OCDE sub-area is physical sciences, or its leader or a member is on the
[physicists map](physicists.md). The Observatorio shows only the first ten
members, so a physicist further down does not count.

A name matches a profile when every surname and the first given name appear in
it, and in no other.
