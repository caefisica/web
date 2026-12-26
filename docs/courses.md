# Add a course

```bash
hugo new content --kind pregrado unmsm/pregrado/plan-2018/CFO601/_index.md
```

This creates the course guide, a folder named with the course code. The other
pages of the course go inside it:

```text
content/unmsm/pregrado/plan-2018/CFO601/
├── _index.md                    the guide, tab "Temario"
├── material/
│   ├── index.md                 tab "Material"
│   ├── books-theoretical.yaml
│   └── playlists.yaml
├── examen-parcial-2022-II/      an exam
└── 2022-II/
    ├── index.md                 a syllabus
    └── silabo.pdf
```

`plan-2018/_content.gotmpl` creates the tabs "Exámenes" and "Sílabos" when the
course has any. A tab without a page does not appear.

- [Playlists](playlists.md)
- [Syllabi](syllabi.md)
- [Exams](exams.md)
- [Topics](topics.md)

## The guide

```yaml
---
title: "Electromagnetismo I"
description: "Electrostática, magnetostática e inducción."
id: "CFO601"
credits: 5
prerequisites: ["Física III"]
semester: 6
notes: ["/apuntes/electromagnetismo"]
contributors: ["fulgencio-villegas-silva"]
---
```

| Field           | Use                                                                           |
| --------------- | ----------------------------------------------------------------------------- |
| `title`         | Course name.                                                                  |
| `lead`          | Opening text under the title.                                                 |
| `description`   | Summary for search engines and social networks.                               |
| `id`            | Course code. Without it the page has no facts and no tabs.                    |
| `credits`       | Credits.                                                                      |
| `prerequisites` | Titles of the courses it needs. A title equal to another guide's links to it. |
| `semester`      | Term number. The list of courses groups them by it.                           |
| `notes`         | Paths under `/apuntes/`: a subject or one chapter.                            |
| `contributors`  | Slugs of [people](people.md).                                                 |
| `working`       | With `true`, shows the notice "Estamos trabajando en este curso".             |
| `organization`  | Id of an [organisation](organisations.md), whose page links this one.         |
| `math`          | With `true`, draws the LaTeX [formulas](formulas.md).                         |
| `weight`        | Page order, from lowest to highest.                                           |
| `draft`         | With `true`, the page is not published. `bun run dev` shows it.               |

A missing fact is not drawn. Write `notes` only in the guide: the exams take it
from there, and the notes link back to the course's exams. A path that does not
exist stops the build.

The body is a short introduction, or empty. Topics go in
[`data/temas/`](topics.md) and books in `material/`.

## The material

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

The page draws the `notes` of the guide, then the lists of `playlists.yaml`,
then the body. `resource` names a YAML file in the folder. Separate several
lists of books with `##` headings.

`videos`, in the front matter, is an optional sentence or two in Markdown on
which list to start with.

## Books

```yaml
- author: Mesherski
  title: Problemas de mecánica teórica
  editorial: Mir Moscú
  year: "1974"
  edition: 1ra ed.
  url: https://drive.google.com/file/d/…/view
```

For several editions, use `links` instead of `url`, `edition` and `year`:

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
