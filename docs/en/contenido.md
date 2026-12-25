# Content

[Español](../es/contenido.md)

Where each file in `content/` goes and how it is named.

## Structure

```text
content/
├── unmsm/
│   ├── pregrado/plan-2018/<CODE>/     course guides
│   ├── tramites/                      enrolment, payments, requests and directory
│   ├── comedor/                       hours, tickets and trays of the dining hall
│   ├── gobierno/                      councils, elections and student unions
│   └── vivienda/                      the residence and its forms
├── investigacion/_index.md            what Investigación holds
├── investigacion/_content.gotmpl      one page per area in data/areas.yaml
├── investigacion/<guide>.md           finding publications, funds and RENACYT
├── posgrado/                          San Marcos master's and doctorate
├── apuntes/<topic>/                   notes by topic
├── blog/<NNN-name>/index.md           blog posts
├── unmsm/docentes/_index.md           list of who teaches the syllabi
├── unmsm/facultad.md                  schools, departments and teachers
├── personas/_content.gotmpl           one page per person in the registries
├── personas/<slug>/index.md           written text about a person
├── fisicos/_index.md                  the map of Peruvian physicists
├── videos/_content.gotmpl             one page per playlist in playlists.yaml
├── posgrado/_content.gotmpl           one page per institute in data/abroad.yaml
├── tesis/_content.gotmpl              one page per thesis in data/theses.json
├── grabaciones/_index.md              list of data/recordings.json
├── equipo/_index.md                   the team, from data/team.yaml
├── contacto/, para-docentes/, privacidad/
├── redes.md
└── _index.md                          home page
```

The list of courses is `unmsm/_index.md` (`layout: "courses"`), which takes the
courses of `plan-2018/` and what each one has. The five entries of
`config/_default/menus.toml` are the header, and their children the pages of
each section: add a new page there. The footer has its own menu in the same
file, four groups of five links: when a page goes in, another comes out. The
cards of the course list (`ui/section-links.html`) also show its `description`.
An entry with `quiet` is left out of the cards; the course list names it at the
end. The home page does not read the menu: `home/hero.html` opens it with the
course map, `home/sections.html` writes the other sections one by one, and the
exam problems it shows are chosen by hand in `data/home-problems.yaml`. A
problem's drawing moves on its own only when the question is about something
that moves, like a gas or a wave; the others move when someone answers. On a
phone a problem has to fit one screen, so write its question in three lines at
most, its answer in four, and short options. `data/careers.yaml` names the
people of "Adónde llegaron otros", who need a doctorate and a job in physics
today. The portraits below them are of everyone with a photo in
`data/photos.yaml`, students too.

## Names

| Item            | Rule                                      | Example                                    |
| --------------- | ----------------------------------------- | ------------------------------------------ |
| Course folder   | Course code in capitals.                  | `CBE013`                                   |
| Syllabus folder | Academic term `YYYY-I` or `YYYY-II`.      | `2022-I`                                   |
| Person slug     | Full name in lowercase with hyphens.      | `carlos-vladimir-landauro-saenz`           |
| Blog post       | Three-digit number and a hyphenated name. | `003-faq`                                  |
| Resource YAML   | Any name; the shortcode cites it.         | `books-theoretical.yaml`, `playlists.yaml` |

Hugo lowercases addresses: `CBE013` is published at
`/unmsm/pregrado/plan-2018/cbe013/`.

## Description

`description` says in one sentence what the page holds, such as "The thermal and
caloric equations of state, and the isothermal, isobaric and isochoric
processes". Search engines show it, and a section index puts it under the page
title. A course does not show it there: its row carries the code and the
credits. Without such a sentence, leave the field empty.

On a top-level section's index, the header crumb already names the section, so
`headline` is the h1: a short statement of what the section shows, such as
"Quién contrata físicos en el Perú". Without it the title stays for screen
readers only and the page opens on its content.

`unmsm/pregrado/_index.md` is not published (`build.render: never`): `/unmsm/`
lists the courses of `plan-2018/`, the only plan.

## Sources

Link each source where you state the fact, not in a closing paragraph. Do not
write the date you checked the page: the footer already says when it changed.
Give a date only when the fact changes with time, such as "as of 25 December
2026 there is no new date". When advice comes from students' experience, say so
right there.

Official PDFs move or disappear. Keep a copy in the page's folder and link the
copy: `resolucion-rectoral-011524-2024.pdf`. First check that it shows no DNI,
student or teacher code, phone or address. If it does, delete those numbers from
the PDF (covering them is not enough) and say so on the page.

A section ends with a card for each page it holds (`docs/section-index.html`),
except those its text already links.

## People

Each person has one page, `/personas/<slug>/`, and the slug is their only key.
The slug is in one of two registries:

- [`data/physicists.json`](../../data/physicists.json): the physicists on the
  map. See [physicists](fisicos.md).
- [`data/people.toml`](../../data/people.toml): everyone else, such as those who
  write the guides. Each entry has `slug`, `name` and, optionally, `about`. A
  teacher also has `faculty`, the faculty that names them in an official list:
  `/unmsm/docentes/` groups those lent by another faculty apart.

A slug cannot be in both. To write about a person, create
`content/personas/<slug>/index.md`; the template adds the registry data. The
photo goes in `static/images/personas/<slug>.webp` or `.jpg`, and its source in
[`data/photos.yaml`](../../data/photos.yaml).

The page puts the name at the top and, under it, an intro in written copy only:
`role` on a written page, else `about` from `data/people.toml`. A person in
`data/physicists.json` without `role` has no intro; their current post and their
highest degree with its institution, such as "Doctorado, TU Chemnitz", are
facts. The facts follow in one row of label and value cells, between two rules,
and the sections come after them. Each section starts with
`<h2 id="…">Title <span class="count">N</span></h2>`. A list of eight rows or
more shows five and a button with the rest.

These fields name a person by slug:

| Where                                              | Field          |
| -------------------------------------------------- | -------------- |
| Syllabus                                           | `professor`    |
| Guide and blog post                                | `contributors` |
| List in `playlists.yaml`                           | `person`       |
| Speaker in `data/recordings.json`                  | `slug`         |
| Research group (`gi.md`)                           | `head.person`  |
| Member in [`data/team.yaml`](../../data/team.yaml) | `person`       |

A slug in neither registry stops the build. A playlist without `person` shows
the `lecturer` text without a link.

[`/equipo/`](../../layouts/equipo/list.html) draws the org chart from
`data/team.yaml`, then the other authors with their number of publications, and
how to collaborate. [`/unmsm/docentes/`](../../layouts/docentes/list.html) lists
each syllabus `professor` and each exam `author` with their courses.
[`/fisicos/`](fisicos.md#physicists-map) finds everyone by name.

## The faculty

[`/unmsm/facultad/`](../../layouts/facultad/single.html) shows the schools, the
students per year and the teachers of each department. Its data is in three
files:

- [`data/schools.yaml`](../../data/schools.yaml): each school, with its new
  students and graduates per year.
- [`data/departments.json`](../../data/departments.json): each department with
  its teachers, from the lists the faculty publishes every year. `person` is the
  slug of a teacher with a page; the others have `name`. `category` is
  principal, associate or assistant, and `hours` is `exclusive`, `full` or
  `part`. The person's page shows this post under "En San Marcos".
- [`data/directory.yaml`](../../data/directory.yaml): the offices and who runs
  them. A school and a department name theirs in `office`, so a new director is
  written once, there.

## Create a file

`hugo new content` copies an archetype from [`archetypes/`](../../archetypes).
Hugo picks the archetype by the first folder of the target; for others, pass
`--kind`:

| Archetype     | How it is chosen                      |
| ------------- | ------------------------------------- |
| `blog.md`     | Automatic in `content/blog/`.         |
| `pregrado.md` | `--kind pregrado`, for course guides. |
| `offering.md` | `--kind offering`, for syllabi.       |
| `exam.md`     | `--kind exam`, for past exams.        |
| `default.md`  | Any other folder.                     |

```bash
hugo new content --kind pregrado unmsm/pregrado/plan-2018/CFO999/_index.md
```

The `blog`, `pregrado` and `default` archetypes create the page with
`draft: true`; `offering` and `exam`, with `draft: false`. `bun run dev` shows
drafts; the site build (`bun run build`) does not publish them.

## Chapters with an original

A chapter that adapts another text has two views on one page: the chapter, and
the original at `/original/` plus its address. Do not create a page for the
original.

1. Put the original in `transcripts/<source>/`, split into files `pXX-cYY.md`.
2. Add `source: <source>` to the chapter's front matter.
3. In the course's `_index.md`, cascade `outputs: ["html", "original"]` and the
   `originalCredit` line that heads each original.
4. State the author and the licence once, in the course's text.

The review bot at [review.rising.sh](https://review.rising.sh) writes the files;
do not edit them by hand. Each one's front matter gives `status` (`machine`,
`disputed`, `blurry` or `checked`) and `page`. The text of a `checked` file is
Markdown without HTML, and the `checked` files that follow each other read as
one text. Any other file shows its page, its status and a link to the review
site, with only its formulas processed; a `blurry` one shows no text.

## Text format

Content is Markdown processed by goldmark. Unescaped HTML is on
(`unsafe = true`), and so are GitHub-style heading ids (`markup.toml`). To
insert tables, images, PDFs and notices, use the [shortcodes](shortcodes.md).
For formulas, add `math: true` to the front matter and write LaTeX: `$...$` or
`\(...\)` inside text, `$$...$$` or `\[...\]` for a block. Goldmark leaves what
is between those delimiters alone, so write `\\` and `_` without escaping them.
`bun run fix` can still read a formula as Markdown: write `\ast` for an
asterisk, `\vec r_1` instead of `\vec{r}_1` when another subscript follows in
the paragraph, and do not start a line of a formula with `+` or `-`. The build
fails on a block formula that has such a line and on a subscript that turned
into an asterisk. When a block spans several lines, `bun run fix` puts each `$$`
on a line of its own.

Typst draws the formulas when the site is built. If it cannot read one, the
build fails and names the file and the formula. Equations are not numbered
automatically: write `\tag{3}` inside a block to give it the number 3, and
`$\eqref{3}$` in the text to link to it.

The calculated numbers of the notes have their calculation in
`scripts/numbers/`, one file per subject. Each entry quotes the sentence, with
the number in double brackets. If you change the sentence or the number, change
the entry, and run `bun run numbers` to compare them. If you add an example with
numbers, add its entry.

A link to a Google Drive file or folder (`/file/d/…` or `/drive/folders/…`) in
the text or in a book list leads to the same item in the Drive index
(`driveIndex` in `params.toml`), which plays or previews it. When the index does
not hold the item, it sends the reader to Google Drive. Write the link as Drive
gives it; [`render-link.html`](../../layouts/_markup/render-link.html) and
[`drive-url.html`](../../layouts/_partials/site/drive-url.html) rewrite it.
