# Talks

`/grabaciones/`, "Charlas" in the menu, lists seminars, colloquia, Faculty
Council sessions and thesis defences of the UNMSM, the PUCP, the UNI and the
UNT. The site hosts no video: each talk plays from its original site.

`data/recordings.json` is generated outside this repository. To correct a talk,
open an issue.

| Address                       | Page                                    |
| ----------------------------- | --------------------------------------- |
| `/grabaciones/`               | Every talk by year, then the series.    |
| `/grabaciones/<series>/`      | The talks of one organiser.             |
| `/grabaciones/<series>/<id>/` | One talk.                               |
| `/grabaciones/<id>/`          | A talk of no series, such as a defence. |

## Origins

| Origin       | What enters                                                                               | Own fields                                                     |
| ------------ | ----------------------------------------------------------------------------------------- | -------------------------------------------------------------- |
| `youtube`    | Videos of 15 minutes or more of a channel that is a series, without classes or workshops. | `invitation`, if one matches.                                  |
| `facebook`   | Videos of 15 minutes or more of the faculty's page, with a public copy on Drive.          | `post`                                                         |
| `educast`    | The video archive of the PUCP.                                                            | `url` (mp4), `page`, `poster`                                  |
| `drive`      | Recordings a seminar links on its own site.                                               | `url`, `page`                                                  |
| `invitation` | Talks announced without video, with title and speaker.                                    | `elsewhere`: up to three videos of the speaker on the subject. |

`layouts/_partials/ui/player.ts` loads the player of YouTube or Drive when the
reader presses the button; until then the page asks those sites for nothing.
`layouts/_partials/ui/video.ts` plays the mp4 of Educast.

## Rules

- Two uploads of one day with the same title and almost the same length are one
  record. With different lengths they are parts, and are numbered.
- A video takes the title and speakers of its invitation: same speaker, less
  than three months apart. An invitation with such a video does not enter.
- An `id` is unique ignoring case, because Hugo lowercases addresses.
- `date` is the day the invitation states. Without it the row shows the month.

A speaker has a `slug` when their name matches one person: the same first name,
and each word of the name in the slug. With two matches the name has no link.

## Related content

`data/related.json`, also generated outside, gives each talk and each
[thesis](theses.md) up to three talks, theses and [articles](journal.md) on its
subject. Generate it after `recordings.json`, `theses.json` and `journal.json`.
The page skips an id that no longer exists.
