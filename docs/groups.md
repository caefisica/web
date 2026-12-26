# Research groups

`/grupos/<id>/` is the page of a group in `data/groups.json`. The file is
generated outside this repository, from the UNMSM Vice-Rectorate for Research,
the PUCP directory and OpenAlex.

## Which groups enter

Every group of the Faculty of Physical Sciences of the UNMSM, and any UNMSM or
PUCP group with a coordinator or member on the [physicists map](physicists.md).
Their area goes by hand in
[`data/area-fixes.yaml`](research.md#correct-an-area).

A name links a profile when its words match those of a single one, ignoring
accents and particles. Two words are not enough.

## `data/groups.json`

| Field         | Content                                                                               |
| ------------- | ------------------------------------------------------------------------------------- |
| `id`          | University and acronym, like `unmsm-gimna`.                                           |
| `name`        | Name, without its acronym.                                                            |
| `acronym`     | Acronym, like `GIMNA`.                                                                |
| `institution` | The `id` of its [organisation](organisations.md).                                     |
| `summary`     | What it researches, in two to four sentences of our own.                              |
| `members`     | Name, `role`, degree and `slug` with a profile. The PUCP gives only the coordinator.  |
| `lines`       | Research lines (UNMSM).                                                               |
| `projects`    | Title, code and call year of each registered project (UNMSM).                         |
| `research`    | `count`: works since `works_from` by members with OpenAlex. `works`: the most recent. |

The suffix of a UNMSM project code gives its programme. `programme` keeps the
acronym and `programmes`, at the root of the file, its name. A code without a
suffix has no `programme`.

No emails, phones or offices are kept.
