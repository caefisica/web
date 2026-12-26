# Playlists

Add the list to `material/playlists.yaml` of the course, then download its
lessons:

```yaml
- title: "Physics I: Classical Mechanics (1999)"
  channel: CosmoLearning
  lecturer: Walter Lewin
  url: https://www.youtube.com/playlist?list=…
  description: >-
    Las clases de 8.01 que Walter Lewin dictó en el MIT en 1999…
```

```bash
bun run playlists <id>
```

The list appears on the material page and gets its own page under `/videos/`,
with a player and its lessons.

| Field         | Use                                                                                 |
| ------------- | ----------------------------------------------------------------------------------- |
| `title`       | Name of the list.                                                                   |
| `url`         | The list. See the kinds below.                                                      |
| `description` | Markdown: what it covers, at what level and in what language. Always write it.      |
| `channel`     | Who publishes it.                                                                   |
| `lecturer`    | Who teaches it, as text.                                                            |
| `person`      | Slug of who teaches it, instead of `lecturer`. Links the [person](people.md).       |
| `sections`    | Drive only: the top-level folders in lesson order, when their names have no number. |
| `lists`       | Several playlists that make one course. See below.                                  |
| `skip`        | Ids of videos in the list that are not part of the course.                          |
| `videos`      | Number of videos, only for a link without its own page.                             |

## Kinds of list

| `url`                                         | `<id>`                      |
| --------------------------------------------- | --------------------------- |
| A YouTube playlist, with `list=`              | The playlist's id.          |
| A shared Drive folder, with `/drive/folders/` | The folder's id.            |
| `https://nptel.ac.in/courses/<number>`        | `nptel-<number>`.           |
| Anything else                                 | None: it opens where it is. |

When several courses cite one list, its page takes the title and description of
the first.

The subfolders of a Drive folder are its sections, in the order of the numbers
their names start with. A folder that `sections` does not name goes last.

## One course in several playlists

```yaml
- title: "Física II: elasticidad, fluidos y ondas"
  lecturer: Cesar A. Izquierdo Merlo
  url: https://www.youtube.com/user/IzquierdoCesar/playlists
  lists:
    - PLgeh_RfSoZhKFNfGzKY_luz9tRlFxLtuJ: Elasticidad
    - PLgeh_RfSoZhI8jkChMIdSVtcsuE6WSXtA: Oscilaciones
```

Each playlist is a section with its title. The `<id>` is that of the first. A
repeated video stays in the first section that holds it.

## Download the lessons

`bun run playlists` uses [yt-dlp](https://github.com/yt-dlp/yt-dlp) and writes
`data/playlists/<id>.json` for every list, or only for the ids you pass. It
skips private and deleted videos and, on Drive, files that are not video.

YouTube and Drive answer a burst of queries with a 429 error. The script then
leaves that list as it was: run it again later with its id.

A list without its JSON is shown as an external link. Delete from
`playlists.yaml` a list that is no longer online.
