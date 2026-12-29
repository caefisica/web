# Architecture

The site is a Hugo project without an external theme. Hugo writes static HTML to
`public/`, Pagefind indexes it and a Cloudflare Worker serves it.

```text
content/ + data/ ──▶ layouts/ ──▶ hugo ──▶ pagefind ──▶ public/ ──▶ Cloudflare
```

This page follows one course guide from its Markdown to the reader, and then
names the data the pages share.

## The path of a page

### Before Hugo

`bun run build` ([`package.json`](../package.json)) runs four steps. Hugo cannot
run Typst, so two of them go first:

1. [`scripts/math.ts`](../scripts/math.ts) turns every LaTeX formula into
   MathML, in `assets/math.json`. See [formulas](formulas.md).
2. [`scripts/figures.ts`](../scripts/figures.ts) turns every `.typ` figure into
   an SVG, in `assets/figuras/`. See [figures](figures.md).
3. `hugo --gc --minify` writes `public/`.
4. `pagefind --site public` writes the [search](search.md) index.

Git ignores what they write. `bun run dev` builds once and then watches the
formulas and the figures beside the Hugo server.

### The content

The guide is
[`content/unmsm/pregrado/plan-2018/CBE013/_index.md`](../content/unmsm/pregrado/plan-2018/CBE013/_index.md).
Its front matter holds the facts of the course. Its material, exams and syllabi
are child pages in the same folder.

Its layout comes from the sections above it:
[`content/unmsm/_index.md`](../content/unmsm/_index.md) cascades `type: docs`,
and [`plan-2018/_index.md`](../content/unmsm/pregrado/plan-2018/_index.md)
cascades `layout: "single"`.

### The template

Hugo joins the two into
[`layouts/docs/single.html`](../layouts/docs/single.html), which fills the
`main` block of [`layouts/baseof.html`](../layouts/baseof.html). `baseof` wraps
every page: head, header, content, footer, search and scripts.

`single.html` passes a body to
[`docs/layout.html`](../layouts/_partials/docs/layout.html), the frame of every
page of `/unmsm/` and `/apuntes/`: the section menu, the breadcrumbs, the title,
the body, the pagination and the table of contents. Each layout of
[`layouts/docs/`](../layouts/docs) passes its own body. The main ones are:

| `layout`   | Body, in `layouts/_partials/docs/`                   |
| ---------- | ---------------------------------------------------- |
| `single`   | `guide.html`, which draws `course.html` for a course |
| `material` | `material.html`: notes, videos and books             |
| `offering` | `offering.html`: the PDFs of a syllabus              |
| `exam`     | `exam.html`: facts, statement and solutions          |

`course.html` draws the facts of the front matter and the topics of
[`data/temas/`](topics.md). `article/byline.html` turns each slug of
`contributors` into a link to that person's page.

### Styles and scripts

A component owns its styles and its script, in files beside it:
`ui/list-tools.html` has `ui/list-tools.css` and `ui/list-tools.ts`. The
template asks for them with [`css.html`](../layouts/_partials/css.html) and
[`js.html`](../layouts/_partials/js.html), so a page loads only those of the
components it draws. The build fails when a file does not exist.

[`site/head/styles.html`](../layouts/_partials/site/head/styles.html) links two
stylesheets: [`site.css`](../assets/css/site.css), the same for every page, with
the tokens, the bare elements and the Tailwind utilities; and the joined styles
of the page's components, with those of `ui/` first, so that what uses one can
adjust it.

[`site/scripts.html`](../layouts/_partials/site/scripts.html) builds each
requested script once with esbuild and loads `site/page.ts` after the first
paint. [`search/script.html`](../layouts/_partials/search/script.html) puts the
dialog code beside its markup so a deploy can serve both in one response. The
search engine and index load on demand.

When you write one:

- `bun run styles` fails when a page uses a class without its stylesheet, or a
  stylesheet has a class nobody uses.
- Draw a control that needs a script from the start, and hide it with
  `@media (scripting: none)`. A script that adds it pushes the page down.
- Put the class `later` on a long body or list and ask for `ui/later.css` and
  `ui/later.ts`. The browser then lays out only what is near the screen before
  the first paint.
- `assets/js/` holds only what comes from a package.

### The server

[`wrangler.toml`](../wrangler.toml) points the Worker `web` at `public/`.
[`worker/index.ts`](../worker/index.ts) runs only for the two logs and the paths
with no file. See [deployment](deployment.md).

## Data the pages share

A section built from data has an adapter, `content/<section>/_content.gotmpl`,
which creates one page per entry of its file. Entries refer to each other by
these keys, and most builds stop when one does not exist:

| Key         | Defined in                                 | Used by                                                                   |
| ----------- | ------------------------------------------ | ------------------------------------------------------------------------- |
| Person slug | `data/physicists.json`, `data/people.toml` | Courses, exams, talks, theses, groups, projects. See [people](people.md). |
| Place id    | `places` of `data/physicists.json`         | [Organisations](organisations.md), groups, projects, postgraduate study.  |
| Area id     | `data/areas.yaml`                          | Every list with a menu of [areas](research.md).                           |
| Course code | The folder in `plan-2018/`                 | `data/temas/`                                                             |
| Playlist id | `playlists.yaml` of a course               | `data/playlists/`. See [playlists](playlists.md).                         |

Never edit by hand a JSON file of `data/`. A script of this repository or a tool
outside it writes each one, and the page of its section says which.

## Code map

| Path           | Responsibility                                                                              |
| -------------- | ------------------------------------------------------------------------------------------- |
| `content/`     | Markdown pages with their images, PDFs and YAML. See [content](content.md).                 |
| `transcripts/` | The [originals](originals.md) that chapters adapt.                                          |
| `data/`        | What the pages share, in JSON, YAML and TOML.                                               |
| `layouts/`     | Templates, with their styles and scripts.                                                   |
| `assets/`      | Site-wide CSS, icons, maps and the Typst library.                                           |
| `static/`      | Files copied as they are: favicons, portraits, fonts.                                       |
| `archetypes/`  | Front matter for `hugo new content`.                                                        |
| `config/`      | Hugo configuration and menus.                                                               |
| `scripts/`     | Steps of the build, checks and tools that write `data/`. Each file opens with what it does. |
| `harvest/`     | The Python that collects [job calls](opportunities.md).                                     |
| `worker/`      | The Worker.                                                                                 |

The partials in [`layouts/_partials/`](../layouts/_partials) go by function:
`site/` (header, footer, head), `docs/` (courses and notes), `article/` (parts
of any article), `data/` (lookups), `media/` (images and PDFs), `ui/`
(components) and one folder per section.

## Glossary

| Term            | Meaning                                                                          |
| --------------- | -------------------------------------------------------------------------------- |
| guide           | The `_index.md` of a course.                                                     |
| offering        | One term of a course: a `2022-I/` folder with its syllabus.                      |
| bundle          | A folder with an `index.md` and its resources. A branch bundle uses `_index.md`. |
| content adapter | A `_content.gotmpl`, which creates pages from data.                              |
| `cascade`       | Front matter that a section passes to all its descendants.                       |
| slug            | The key of a person, in lowercase with hyphens.                                  |
