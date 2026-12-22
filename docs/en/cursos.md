# Add a course

[Español](../es/cursos.md)

```bash
hugo new content --kind pregrado unmsm/pregrado/plan-2018/CFO601/_index.md
```

A course guide is a folder in `content/unmsm/pregrado/plan-2018/` named with the
course code. It holds the guide, the resource YAML files and one folder per term
with the syllabus:

```text
content/unmsm/pregrado/plan-2018/CFO601/
├── _index.md                           course guide
├── books-theoretical-practical.yaml    books
├── books-documents.yaml                books
└── 2022-II/
    ├── index.md                        syllabus of the term
    └── silabo.pdf
```

## The guide

Front matter fields the templates use:

| Field           | Use                                                                                               |
| --------------- | ------------------------------------------------------------------------------------------------- |
| `title`         | Course name.                                                                                      |
| `lead`          | Opening text under the title.                                                                     |
| `description`   | Summary for search engines and social networks.                                                   |
| `id`            | Course code. Without `id` the information box does not appear.                                    |
| `credits`       | Credits, in the information box.                                                                  |
| `prerequisites` | List of texts; joined with " y " in the information box.                                          |
| `semester`      | Term number. The side menu groups courses by this value.                                          |
| `notes`         | Paths under `/apuntes/`: a subject or one chapter. See below.                                     |
| `contributors`  | Slugs of people. See [people](contenido.md#people).                                               |
| `working`       | With `true`, shows the notice "Estamos trabajando en este curso".                                 |
| `organization`  | Id of an organization under `/organizaciones/`; the guide links it and that page lists the guide. |
| `math`          | With `true`, draws the LaTeX formulas.                                                            |
| `weight`        | Page order; Hugo sorts from lowest to highest.                                                    |
| `draft`         | With `true`, the page is not published. `bun run dev` shows it.                                   |

The information box (code, credits, prerequisites, lecturers and syllabi)
appears on the pages of `content/unmsm/` that have an `id`:
`content/unmsm/_index.md` turns on `showInformationBox` for its descendants. The
"Profesores" row gathers the `professor` of the guide's syllabi, without
repeats. The "Sílabos" row links, newest term first, each syllabus that has a
`silabo*.pdf`. A row without data is not drawn.

`notes` joins the course, its exams and its notes. The guide and each exam link
those notes in the "Apuntes" row, and the notes link the course's exams. Write
the path only in the guide. A path that does not exist stops the build.

The body is Markdown. Books and playlists are inserted with the `resource-table`
shortcode:

```markdown
## Libros recomendados

{{< resource-table resource="books-theoretical.yaml" type="book" >}}

## Listas de reproducción

{{< resource-table resource="playlists.yaml" type="playlist" >}}
```

`resource` is the name of a YAML file in the course folder.

## Books

`type="book"`. Each item of the list is a book:

```yaml
- author: Mesherski
  title: Problemas de mecánica teórica
  editorial: Mir Moscú
  year: "1974"
  edition: 1ra ed.
  url: https://drive.google.com/file/d/…/view
```

If a book has several editions, replace `url`, `edition` and `year` with a
`links` list; each link carries `url`, `edition` and `year`:

```yaml
- author: Autor
  title: Título
  editorial: Editorial
  links:
    - url: https://example.com/2da
      edition: 2da ed.
      year: "2010"
    - url: https://example.com/3ra
      edition: 3ra ed.
      year: "2015"
```

## Playlists

`type="playlist"`:

```yaml
- title: "Physics I: Classical Mechanics (1999)"
  channel: CosmoLearning
  lecturer: Walter Lewin
  videos: "35"
  url: https://www.youtube.com/playlist?list=…
  description: >-
    Las clases de 8.01 que Walter Lewin dictó en el MIT en 1999…
```

Each entry also appears in `/videos/`, grouped by course. A YouTube playlist (a
`url` with `list=`) or a shared Google Drive folder (a `url` with
`/drive/folders/`) has its own page there: a player, its lessons with their
duration and `description`, which is written in Markdown and says what the list
covers, at what level and in what language. `person`, the slug of who teaches it
(see [people](contenido.md#people)), replaces `lecturer`: the page links the
person and the person's page lists the lesson. The subfolders of a Drive folder
are sections of the list, in the order of the numbers their names start with. If
the top-level folders carry no number, `sections` lists them in lesson order:

```yaml
- title: Mecánica
  url: https://drive.google.com/drive/folders/…
  sections:
    - Vectores
    - Cinemática
```

A folder that `sections` does not name goes after, by name. A list that several
courses cite has a single page, with the title and description of the first
course. Any other link (a channel, a page of links) is listed and opens where it
is.

The lessons come from `data/playlists/<id>.json`, which `bun run playlists`
writes with [yt-dlp](https://github.com/yt-dlp/yt-dlp); the `<id>` is the
playlist's or the folder's. `bun run playlists <id>…` updates only those lists.
On Drive it queries only the files the JSON does not have yet: a file's duration
does not change, and Drive cuts a burst of queries with a 429 error. On that
error the script does not write the list. The script skips private or deleted
videos, and on Drive the files that are not video. It also skips those that
`skip` names by id: videos the author uploaded to the list that do not belong to
the course, because the whole list is downloaded each time. A list without JSON
is listed as an external link. A list that YouTube or Drive no longer serves is
deleted from `playlists.yaml`. `videos` is shown only for links without a page;
for the others the JSON counts.

## Syllabi

A syllabus is a term folder inside the course ([naming](contenido.md#names)),
with an `index.md` and, optionally, a PDF whose name starts with `silabo`:

```bash
hugo new content --kind offering unmsm/pregrado/plan-2018/CFO601/2024-I/index.md
```

```yaml
---
title: "Electromagnetismo I — 2024-I"
professor: "fulgencio-villegas-silva"
semester: "2024-I"
date: 2022-08-01T00:00:00
draft: false
layout: "offering"
---
```

`professor` is a person's slug (see [people](contenido.md#people)). Without
`professor` the syllabus shows no "Docente" row. The syllabus page shows the
term, the lecturer and each `silabo*.pdf` file in a viewer. Without a PDF it
shows "No hay sílabo disponible para este semestre".

When two lecturers taught the course that term, each PDF is named
`silabo_<surname>.pdf` and the page titles it "Sílabo de Surname". Before
publishing a syllabus, remove personal emails from the PDF, including those left
in links and metadata.

The person's page lists the courses of the syllabi that name them in
`professor`, with one link per term, and the exams that name them in `author`.
`/unmsm/docentes/` lists everyone named in either. `/para-docentes/` tells them
how to send a syllabus, correct a solution or ask for an exam to be removed.

## Exams

A past exam is a page inside its course's folder. The folder is named
`examen-parcial-2022-II`, `examen-final-2022-II` or `practica-1-2022-II`:

```bash
hugo new content --kind exam unmsm/pregrado/plan-2018/CFO405/examen-parcial-2022-II/index.md
```

```yaml
---
title: "Mecánica Clásica I: examen parcial 2022-II"
exam: "Examen parcial"
semester: "2022-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/ID/view"
date: 2026-12-22
draft: false
math: true
layout: "exam"
---
```

`author` is the slug of the lecturer who set it. Do not use `professor`: that
field marks a syllabus. `original` links the file it was transcribed from. The
course guide lists its exams by term, newest first, and `/unmsm/examenes/` lists
the courses that have any. In a term the midterm and the final go first, then
the practices by number. The "Anterior" and "Siguiente" links of an exam follow
that order.

An exam and a topic print with their solutions or without them.
`assets/js/print.ts` opens or closes them while it prints, and
`components/print.css` leaves out the closed ones and the navigation. What is no
use on paper takes the `print:hidden` utility.

- Publish only the blank paper. An exam solved by a student, or one with a name
  or a grade, is not published.
- Copy the statement without changing it. If it has an error, say so in a
  separate note.
- Write each problem under `## Problema 1`.
- Write the solution inside `{{< details "Solución" >}}`, so the student tries
  the problem before seeing it. Check the result a second way. A problem without
  a solution is published without one.
- Keep each figure as an image in the folder and describe it in `alt`.

## Topics

`data/temas/<code>.yaml` sorts the problems of a course's exams by topic. The
guide then shows "Practica por tema" and each topic has a page with its problems
and solutions, `/unmsm/pregrado/plan-2018/<code>/tema-<id>/`:

```yaml
topics:
  - id: lagrange
    title: "Ecuaciones de Lagrange"
    notes: ["/apuntes/mecánica-clásica/ecuaciones-de-lagrange"]
  - id: oscilaciones
    title: "Oscilaciones pequeñas"
exams:
  examen-parcial-2022-II: lagrange*2 oscilaciones
  examen-final-2022-II: oscilaciones lagrange+oscilaciones
```

- `topics` follows the order of the course. `notes` is optional: those notes
  link the topic instead of the list of exams.
- `exams` has one line per exam folder, with one word per problem in page order.
  `lagrange*2` is two problems in a row on the same topic and
  `lagrange+oscilaciones` one problem on two topics.
- The build stops if an exam is missing, the number of problems does not match,
  a topic is not in the list or a topic has no problems. When you add an exam to
  a course with topics, add its line.
- `_content.gotmpl` creates the pages. Text is corrected on the exam.
