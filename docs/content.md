# Content

```bash
hugo new content investigacion/guia.md
```

This copies an archetype from [`archetypes/`](../archetypes) with the front
matter to fill in:

| Archetype     | How it is chosen                                    |
| ------------- | --------------------------------------------------- |
| `blog.md`     | By itself in `content/blog/`.                       |
| `pregrado.md` | `--kind pregrado`, for [course guides](courses.md). |
| `offering.md` | `--kind offering`, for [syllabi](syllabi.md).       |
| `exam.md`     | `--kind exam`, for past [exams](exams.md).          |
| `default.md`  | Any other folder.                                   |

`blog`, `pregrado` and `default` create a draft. `bun run dev` shows drafts and
the published site does not.

## Where a page goes

```text
content/
├── _index.md                       home page
├── unmsm/
│   ├── _index.md                   list of courses
│   ├── pregrado/plan-2018/<CODE>/  courses
│   ├── tramites/                   enrolment, payments, requests, directory
│   ├── comedor/                    the dining hall
│   ├── gobierno/                   councils, elections and student unions
│   ├── vivienda/                   the residence
│   ├── docentes/                   who teaches the courses
│   └── facultad.md                 schools, departments and teachers
├── apuntes/<subject>/              notes
├── blog/<NNN-name>/                posts
├── investigacion/                  guides to publications, funds and RENACYT
├── posgrado/                       master's and doctorate at San Marcos
├── personas/<slug>/                what we write about a person
├── contacto/, para-docentes/, privacidad/
└── redes.md
```

The other folders hold an `_index.md` and an adapter, `_content.gotmpl`, which
creates their pages from `data/`: see
[sections built from data](readme.md#sections-built-from-data).

Add a new page to its menu in `config/_default/menus.toml`. The footer has its
own menu there, four groups of five links: when one goes in, another comes out.

## Names

| Item            | Rule                                      | Example                          |
| --------------- | ----------------------------------------- | -------------------------------- |
| Course folder   | Course code in capitals.                  | `CBE013`                         |
| Syllabus folder | Term, `YYYY-I` or `YYYY-II`.              | `2022-I`                         |
| Person slug     | Full name in lowercase with hyphens.      | `carlos-vladimir-landauro-saenz` |
| Blog post       | Three-digit number and a hyphenated name. | `003-faq`                        |

Hugo lowercases addresses: `CBE013` is published at
`/unmsm/pregrado/plan-2018/cbe013/`.

A page that moves leaves no redirect. Change the links to it in the same commit.

Reorder published lecture notes by changing `weight`. Keep each chapter's
folder, including any existing number, so bookmarks still work. Give new
chapters a descriptive folder name without a sequence number.

## Titles and descriptions

`description` says in one sentence what the page holds, such as "Las ecuaciones
de estado térmica y calórica". Search engines show it, and so does the index of
the section. Leave it empty when you have no such sentence.

`headline`, on the index of a top-level section, is a short statement of what
the section shows, such as "Quién contrata físicos en el Perú". Without it only
screen readers get the title, because the header already names the section.

## Sources

Link each source where you state the fact, not in a closing paragraph. When
advice comes from the experience of students, say so there.

Give a date only when the fact changes with time: "al 25 de diciembre de 2026 no
hay nueva fecha". The footer already says when the page changed.

Official PDFs move and disappear, so keep a copy in the page's folder and link
the copy. First check that it shows no DNI, student or teacher code, phone or
address. If it does, delete those numbers from the file, because covering them
is not enough, and say so on the page.

## Text

Content is Markdown with HTML allowed. Tables, images, PDFs and notices have
[shortcodes](shortcodes.md), and `math: true` turns on [formulas](formulas.md).

Write a Google Drive link as Drive gives it. The site rewrites it to the same
item in the Drive index (`driveIndex` in `params.toml`), which plays or previews
it, and sends the reader to Google when the index does not hold it.

## The home page

`layouts/_partials/home/` writes the home page and does not read the menu.

- `data/home-problems.yaml` holds the exam problems it shows. On a phone a
  problem has to fit one screen: a question of three lines at most, an answer of
  four and short options.
- `data/careers.yaml` names the people of "Adónde llegaron otros". Each needs a
  doctorate and a job in physics today.

## The faculty

`/unmsm/facultad/` reads three files:

- [`data/schools.yaml`](../data/schools.yaml): each school, with its new
  students and graduates per year.
- [`data/departments.json`](../data/departments.json): the teachers of each
  department, from the lists the faculty publishes every year. `person` is the
  slug of a teacher with a page; the others have `name`.
- [`data/directory.yaml`](../data/directory.yaml): the offices and who runs
  them. Schools and departments name theirs in `office`, so write a new director
  only here.
