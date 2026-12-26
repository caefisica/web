# People

Each person has one page, `/personas/<slug>/`. The slug is their only key, and
it is in one of two registries, never in both:

- [`data/physicists.json`](../data/physicists.json): the people of the
  [physicists map](physicists.md). It is not edited by hand.
- [`data/people.toml`](../data/people.toml): everyone else.

```toml
[[people]]
slug = "ana-perez-quispe"
name = "Ana Pérez Quispe"
about = "Estudiante de Física"
```

A teacher from another faculty also has `faculty`, which groups them apart on
`/unmsm/docentes/`.

## Name a person

These fields take a slug. A slug in neither registry stops the build.

| Where                                           | Field          |
| ----------------------------------------------- | -------------- |
| [Syllabus](syllabi.md)                          | `professor`    |
| [Exam](exams.md)                                | `author`       |
| Guide and blog post                             | `contributors` |
| [Playlist](playlists.md)                        | `person`       |
| [Talk](talks.md)                                | `slug`         |
| Member in [`data/team.yaml`](../data/team.yaml) | `person`       |

## Write about a person

Create `content/personas/<slug>/index.md`. The template adds what the registry
says. Write it like an encyclopedia article, where each fact links a public
source:

```markdown
---
title: "Ana Pérez Quispe"
description: "Física de la óptica cuántica. Es profesora de la PUCP."
role: "Profesora de la PUCP"
fields: ["Óptica cuántica"]
timeline:
  - years: "2015"
    text: "Volvió a la PUCP."
    cite: ["orcid"]
sources:
  - key: "orcid"
    title: "ORCID"
    url: "https://orcid.org/…"
---

Volvió a la PUCP en 2015 {{</* cite "orcid" */>}}.
```

| Field            | Content                                                             |
| ---------------- | ------------------------------------------------------------------- |
| `role`           | Current post and institution, under the name.                       |
| `fields`         | Research fields. A list shows the first two.                        |
| `studied`        | Universities where they studied.                                    |
| `collaborations` | Experiments or collaborations.                                      |
| `timeline`       | `years`, `text` and `cite`. It replaces the trajectory of the JSON. |
| `sources`        | `key`, `title` and `url`, in the order they are numbered.           |
| `openalex`       | `ids` and `maxAuthors`: see [publications](#publications).          |
| `images`         | The [photo](#photo). Without it the page shows the initials.        |

## Sources

A `cite` whose key is not in `sources` stops the build.

Use the ORCID record, the university's page, a university press release or the
OpenAlex profile. A LinkedIn profile needs an account to read, so cite it only
for degrees and posts with no open source. From LinkedIn take degrees, posts and
the fields named in "About", in our own words. Leave out its text, publications,
photos and contact details.

## Photo

Use only a photo with a free licence or one the person sent. Those of
universities and the press have rights reserved. Property P18 of a Wikidata item
points to the photo in Wikimedia Commons.

Save it as `static/images/personas/<slug>.webp` or `.jpg`, square, 288 pixels
wide, with the face in the centre. Then add its credit to
[`data/photos.yaml`](../data/photos.yaml), or the build fails:

```yaml
adolfo-maximo-poma-bernaola:
  author: PomaResearch
  license: CC BY-SA 4.0
  licenseUrl: https://creativecommons.org/licenses/by-sa/4.0/
  source: https://commons.wikimedia.org/wiki/File:Adolfo_Poma_Bernaola.jpg
```

A photo the person sent has `sent: true` and shows no credit.

## Publications

```bash
bun run researchers
```

This queries OpenAlex for each written page with `openalex` and writes
`data/researchers/<slug>.json`: total works and citations, and the six most
cited works. `ids` adds up the profiles of one author. `maxAuthors` leaves out
the papers of large collaborations, signed by hundreds of people.

## Press

`data/press.yaml` lists articles, videos and podcasts by a person or about them.
Their page shows them under "En la prensa".

| Field     | Content                                                               |
| --------- | --------------------------------------------------------------------- |
| `person`  | Slug.                                                                 |
| `outlet`  | Who made the piece or the interview, even if someone else uploads it. |
| `author`  | Present when the person signed it.                                    |
| `video`   | Present on a video.                                                   |
| `podcast` | Present on a podcast episode.                                         |

An article enters when it names the person with an institution of their profile;
the same name is not enough. A video or podcast enters when it is an interview,
or a short piece or testimony published by an institution. A talk goes in
[talks](talks.md). Greetings, the person's own channel and copies uploaded by
others do not enter.
