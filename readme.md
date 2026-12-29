# @caefisica

[![checks](https://github.com/caefisica/web/actions/workflows/ci.yml/badge.svg)](https://github.com/caefisica/web/actions/workflows/ci.yml)
[![url health](https://github.com/caefisica/web/actions/workflows/check_broken_links.yml/badge.svg)](https://github.com/caefisica/web/actions/workflows/check_broken_links.yml)

The website of the physics students' support centre (Centro de Apoyo al
Estudiante de Física) of the Universidad Nacional Mayor de San Marcos, in Lima:
<https://web.caefisica.workers.dev/>. It is a static site in Spanish, built with
[Hugo](https://gohugo.io).

## Get started

Install [mise](https://mise.jdx.dev), and then:

```bash
git clone https://github.com/caefisica/web.git caefisica
cd caefisica
mise install
bun run dev
```

The site is at <http://localhost:1313>, drafts included.

To add a page, write a Markdown file in `content/`:

```bash
hugo new content blog/mi-entrada/index.md
```

## Features

- [Courses](docs/courses.md) of the physics degree, each with its
  [topics](docs/topics.md), [syllabi](docs/syllabi.md),
  [video courses](docs/playlists.md) and past [exams](docs/exams.md) with
  solutions.
- [Notes](docs/originals.md) shown beside the text they adapt.
- [Formulas](docs/formulas.md) in LaTeX, written as MathML at build time, and
  [figures](docs/figures.md) in Typst that follow the light and dark themes.
- A [map](docs/physicists.md) of Peruvian physicists, with a
  [page](docs/people.md) per person and per
  [institution](docs/organisations.md).
- [Research groups](docs/groups.md), [projects](docs/projects.md),
  [theses](docs/theses.md) and [journals](docs/journals.md) of physics in Peru.
- [Postgraduate programmes](docs/postgraduate-abroad.md) abroad, with their
  requirements checked every week.
- [Job calls and scholarships](docs/opportunities.md) collected every morning.
- A [search](docs/search.md) that corrects spelling and runs in the browser.

## More

- [Manual](docs/readme.md): one page per task.
- [Contributing](.github/CONTRIBUTING.md): how to send a change.
