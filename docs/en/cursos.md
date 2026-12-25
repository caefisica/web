# Add a course

[Español](../es/cursos.md)

```bash
hugo new content --kind pregrado unmsm/pregrado/plan-2018/CFO601/_index.md
```

A course guide is a folder in `content/unmsm/pregrado/plan-2018/` named with the
course code. The guide shows the course's facts and its topics. What grows every
year has its own page, and the tabs under the title link them:

```text
content/unmsm/pregrado/plan-2018/CFO601/
├── _index.md                    course guide (the "Temario" tab)
├── material/
│   ├── index.md                 the "Material" tab
│   ├── books-theoretical.yaml
│   └── playlists.yaml
├── examen-parcial-2022-II/      an exam
└── 2022-II/
    ├── index.md                 syllabus of the term
    └── silabo.pdf
```

`plan-2018/_content.gotmpl` creates `examenes/` ("Exámenes") and `silabos/`
("Sílabos") in each course that has any. A tab without a page does not appear.

## The guide

Front matter fields the templates use:

| Field           | Use                                                                             |
| --------------- | ------------------------------------------------------------------------------- |
| `title`         | Course name.                                                                    |
| `lead`          | Opening text under the title.                                                   |
| `description`   | Summary for search engines and social networks.                                 |
| `id`            | Course code. Without `id` the page is not a guide: it has no facts and no tabs. |
| `credits`       | Credits.                                                                        |
| `prerequisites` | Titles of the courses it needs. A title equal to another guide's links to it.   |
| `semester`      | Term number. The list of courses groups them by this value.                     |
| `notes`         | Paths under `/apuntes/`: a subject or one chapter. See below.                   |
| `contributors`  | Slugs of people. See [people](contenido.md#people).                             |
| `working`       | With `true`, shows the notice "Estamos trabajando en este curso".               |
| `organization`  | Id of an organization under `/organizaciones/`, whose page links this one.      |
| `math`          | With `true`, draws the LaTeX formulas.                                          |
| `weight`        | Page order; Hugo sorts from lowest to highest.                                  |
| `draft`         | With `true`, the page is not published. `bun run dev` shows it.                 |

The facts go on one line: code, credits, term, the courses it needs and the
notes. A missing fact is not drawn.

`notes` joins the course, its exams and its notes. The guide and each exam link
those notes, and the notes link the course's exams. Write the path only in the
guide. A path that does not exist stops the build.

The body is a short introduction, and may be missing. Do not put the list of
topics, the prerequisites or the books there: topics go in
[`data/temas/`](#topics), which draws the "Temario".

The material goes in `material/index.md`. The page draws, in this order, the
notes of `notes`, the lists of `playlists.yaml` and the body, which holds the
books and documents, with the `resource-table` shortcode:

```markdown
---
title: "Material de Electromagnetismo I"
linkTitle: "Material"
description: "Videos y libros para estudiar Electromagnetismo I."
layout: "material"
weight: 2
---

{{< resource-table resource="books-theoretical.yaml" >}}
```

`resource` is the name of a YAML file in that folder. With several lists of
books, separate each one with a `##` heading.

The `videos` field is optional: a sentence or two in Markdown on which list to
start with.

## Books

Each item of the list is a book:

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

Each item of `material/playlists.yaml` is a playlist:

```yaml
- title: "Physics I: Classical Mechanics (1999)"
  channel: CosmoLearning
  lecturer: Walter Lewin
  videos: "35"
  url: https://www.youtube.com/playlist?list=…
  description: >-
    Las clases de 8.01 que Walter Lewin dictó en el MIT en 1999…
```

The material page shows each list with the picture of its first lesson, its
`description` and its length. Always write `description`: it is what helps the
reader choose.

A YouTube playlist (a `url` with `list=`), a shared Google Drive folder (a `url`
with `/drive/folders/`) or an NPTEL course (`https://nptel.ac.in/courses/` and
its number) has its own page under `/videos/`: a player, its lessons with their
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

A channel that splits a course into one playlist per topic is written as a
single item. `lists` names the playlists in course order, each with the title of
its section, and `url` links the channel:

```yaml
- title: "Física II: elasticidad, fluidos y ondas"
  lecturer: Cesar A. Izquierdo Merlo
  url: https://www.youtube.com/user/IzquierdoCesar/playlists
  lists:
    - PLgeh_RfSoZhKFNfGzKY_luz9tRlFxLtuJ: Elasticidad
    - PLgeh_RfSoZhI8jkChMIdSVtcsuE6WSXtA: Oscilaciones
```

Its `<id>` is that of the first playlist. A repeated video stays in the first
section that holds it.

A folder that `sections` does not name goes after, by name. A list that several
courses cite has a single page, with the title and description of the first
course. Any other link (a channel, a page of links) is listed and opens where it
is.

The lessons come from `data/playlists/<id>.json`, which `bun run playlists`
writes with [yt-dlp](https://github.com/yt-dlp/yt-dlp); the `<id>` is the
playlist's, the folder's, or `nptel-` and the course's number.
`bun run playlists <id>…` updates only those lists. On Drive and NPTEL it
queries only the duration of the videos the JSON does not have yet: it does not
change, and Drive and YouTube cut a burst of queries with a 429 error. On that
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
`professor` the syllabus names no lecturer. The page is titled "Sílabo 2022-I"
and shows the lecturer and the `silabo.pdf` file in a viewer. Without a PDF it
shows "No hay sílabo disponible para este semestre".

When the course had several syllabi that term, the `syllabi` list replaces
`professor`:

```yaml
syllabi:
  - file: "silabo_ramirez.pdf"
    label: "Ramírez"
    professors: ["soledad-ramirez-carrasco"]
  - file: "silabo_saldana.pdf"
    label: "Saldaña"
    professors: ["jose-saldana-tovar"]
```

The page shows one syllabus at a time and a tab for each, named by its `label`.
`#docente-2` at the end of the address opens the second. The build fails when a
listed file is missing or a PDF in the folder is not listed. Before publishing a
syllabus, remove personal emails from the PDF, including those left in links and
metadata.

The person's page lists the courses of the syllabi that name them in `professor`
or `syllabi`, with one link per term, and the exams that name them in `author`.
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
field marks a syllabus. If `exam` names a lecturer in brackets and `author` is
missing, the build fails when someone with that surname taught the course.
Confirm the name on the original, because two lecturers can share a surname.
`original` links the file it was transcribed from. The "Exámenes" tab lists them
by term, newest first, and the list of courses says how many each one has. In a
term the midterm and the final go first, then the practices by number. The
"Anterior" and "Siguiente" links of an exam follow that order, and so does the
sidebar, where a numbered series by one lecturer takes a single row. Write each
problem as `## Problema 1`: the page draws it as a label and puts its number in
the table of contents.

An exam and a topic print with their solutions or without them.
`layouts/_partials/docs/print.ts` opens or closes them while it prints, and
`docs/exam.css` leaves out the closed ones. What is no use on paper, such as the
navigation, takes the `print:hidden` utility.

- Publish only the blank paper. An exam solved by a student, or one with a name
  or a grade, is not published.
- Copy the statement without changing it. If it has an error, say so in a
  separate note.
- Write each problem under `## Problema 1`.
- Write the solution inside `{{< details "Solución" >}}`, so the student tries
  the problem before seeing it. Check the result a second way. A problem without
  a solution is published without one.
- Draw each figure in Typst, in the folder, and describe it in `alt`. See
  [`svg`](shortcodes.md#svg). Keep an image only for a photo or a plot of
  measured data.

## Topics

`data/temas/<code>.yaml` holds the topics of a course and sorts the problems of
its exams by topic. A topic with videos or problems has a page with its notes,
the lessons that cover it and its problems with their solutions,
`/unmsm/pregrado/plan-2018/<code>/tema-<id>/`:

```yaml
topics:
  - id: lagrange
    title: "Ecuaciones de Lagrange"
    notes: ["/apuntes/mecánica-clásica/ecuaciones-de-lagrange"]
    lists: ["Mecánica analítica 2. Lagrange"]
    videos: "lagrang|coordenadas generalizadas"
  - id: oscilaciones
    title: "Oscilaciones pequeñas"
    about: "Modos normales de sistemas acoplados."
exams:
  examen-parcial-2022-II: lagrange*2 oscilaciones
  examen-final-2022-II: oscilaciones lagrange+oscilaciones
```

- `topics` follows the order of the course. `about` and `notes` are optional.
  The notes in `notes` link the topic instead of the list of exams. A topic
  without videos or problems appears in the list, without a page.
- `lists` holds the exact titles of the video courses that are about the topic
  from start to end. `videos` is a regular expression, without lookahead, that
  picks single lessons of the other ones by section and title, in lowercase and
  without accents. Prefer missing a lesson to showing one about something else.
  The build stops if either finds nothing. A course from `lists` opens at its
  first lesson. Any other course opens at the first lesson that matches, with
  the rest of the matches below it.
- `exams` is left out when the course has no exams. Otherwise it has one line
  per exam folder, with one word per problem in page order. `lagrange*2` is two
  problems in a row on the same topic and `lagrange+oscilaciones` one problem on
  two topics.
- The build stops if an exam is missing, the number of problems does not match
  or a topic is not in the list. When you add an exam to a course with topics,
  add its line.
- `_content.gotmpl` creates the pages. Text is corrected on the exam.
