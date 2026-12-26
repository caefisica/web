# Architecture

[Español](../es/architecture.md)

The site is a Hugo project with no external theme: templates, styles and scripts
live here. `hugo` generates static HTML in `public/`, `pagefind` indexes it and
the Cloudflare Worker `web` serves that folder (see
[deployment](despliegue.md)). There is no server code.

```text
content/ + data/ + config/ ──▶ layouts/ ──▶ hugo ──▶ pagefind ──▶ public/ ──▶ Cloudflare
                               assets/ ──▶ esbuild + Tailwind CSS
```

## The path of a page

We follow the guide of the course `CBE013`
([`content/unmsm/pregrado/plan-2018/CBE013/_index.md`](../../content/unmsm/pregrado/plan-2018/CBE013/_index.md)),
published at `/unmsm/pregrado/plan-2018/cbe013/` (Hugo lowercases addresses).

**The content.** The guide is a branch bundle: `_index.md` carries the front
matter (`id`, `credits`, `prerequisites`, `semester`, `contributors`) and the
Markdown body; `material/`, the exams and the term folders (`2022-I/…`) are its
child pages. How `content/` is organised: [content](contenido.md).

**The template.** [`content/unmsm/_index.md`](../../content/unmsm/_index.md)
sets `type: docs` and `showInformationBox: true` in `cascade` for the whole
section, and
[`content/unmsm/pregrado/plan-2018/_index.md`](../../content/unmsm/pregrado/plan-2018/_index.md)
sets `layout: "single"` for its descendants of type `section`. Hugo resolves
`type` + `layout` to
[`layouts/docs/single.html`](../../layouts/docs/single.html), which defines the
`main` block of [`layouts/baseof.html`](../../layouts/baseof.html). `baseof`
wraps every page: `head`, header, the content inside `data-pagefind-body` and
the footer scripts.

**The partials.** The partials in
[`layouts/_partials/`](../../layouts/_partials) are grouped by function: `site/`
(header, footer, `<head>`, scripts), `docs/` (guides and syllabi), `article/`
(pieces of any article), `data/` (lookups in the content), `media/` (images and
PDFs), `ui/` (icons, dates, avatars), and `home/` and `search/` for their pages.
`single.html` calls
[`docs/layout.html`](../../layouts/_partials/docs/layout.html) with the body of
[`docs/guide.html`](../../layouts/_partials/docs/guide.html):

- `docs/layout.html` builds the frame: the section menu, whose title links its
  first page (`docs/menu-root.html`); breadcrumbs from below that section (one
  line; on narrow screens, only the link to the parent), title, body, footer,
  previous/next pagination, comments and, from `xl`, the table of contents
  (`article/toc.html`), which `toc: false` hides. The menu and the table of
  contents sit at the edges of the window. The contents column is reserved even
  when the page has no table of contents, so the text starts at the same point
  on every page. The text is at most 48rem wide. A wider formula scrolls in its
  box; in `content/`, break it into lines with `aligned`.
- [`docs/sidebar.html`](../../layouts/_partials/docs/sidebar.html) draws the
  menu with [`docs/tree.html`](../../layouts/_partials/docs/tree.html), which
  walks the section with
  [`docs/nav-node.html`](../../layouts/_partials/docs/nav-node.html). On the
  pages of a course,
  [`docs/course-menu.html`](../../layouts/_partials/docs/course-menu.html) shows
  that course only: its topics and its exams. `docs/exam-menu.html` groups the
  exams by term and names them in few words (`docs/exam-name.html`), because the
  title of the course is already above.
- [`article/byline.html`](../../layouts/_partials/article/byline.html) resolves
  each slug of `contributors` to its page `/personas/<slug>/` with
  `data/person.html` and draws date, authors and reading time.
- [`docs/course.html`](../../layouts/_partials/docs/course.html) is the body of
  a guide: its facts (`docs/course-info.html`), its introduction and its topics
  (`docs/temario.html`, from `data/temas/`).
- [`docs/course-tabs.html`](../../layouts/_partials/docs/course-tabs.html) draws
  the tabs of a course. Each tab is a page with its own layout: `exams` and
  `syllabi`, which `plan-2018/_content.gotmpl` creates, and `material`, for
  notes, videos and books.
- [`article/page-footer.html`](../../layouts/_partials/article/page-footer.html)
  puts the date of the last commit and the "Edita esta página" link.
- The syllabus `2022-I/index.md` uses `layout: "offering"`:
  [`layouts/docs/offering.html`](../../layouts/docs/offering.html) passes to
  `docs/layout.html` the lecturer, from `docs/offering-lead.html`, and the body
  of `docs/offering.html`, which shows each `silabo*.pdf` of the bundle as a
  document (`media/document.html`, see the PDF viewer below).
- The title of a syllabus or an exam does not repeat the course on screen
  (`docs/short-title.html`). Paper, the browser tab and the search show the full
  title.
- The exam `examen-parcial-2022-II/index.md` uses `layout: "exam"`:
  [`layouts/docs/exam.html`](../../layouts/docs/exam.html) passes the body of
  `docs/exam.html`, which shows the facts, the statement and the authorship
  notice. Its table of contents is the numbers of the problems
  (`docs/exam-outline.html`). `docs/exams-list.html` lists the exams on the
  course's `examenes/` page, and `docs/children.html` leaves them out of the
  other lists. The list of courses
  ([`layouts/docs/courses.html`](../../layouts/docs/courses.html)) says how many
  each one has.

- `material/index.md` uses `layout: "material"`: `docs/material.html` gathers
  the notes, the videos and the books. `docs/playlists.html` reads the
  `playlists.yaml` and draws one row per list, which links its page in
  `/videos/`.

**The shortcodes.** The material pages use `resource-table`
([`layouts/_shortcodes/`](../../layouts/_shortcodes), see
[shortcodes](shortcodes.md)). `resource-table` calls `docs/resource-table.html`,
which does `Get` on the YAML inside the bundle and unmarshals it with
`transform.Unmarshal` into one row per book, with a button per link.

**The styles and the scripts.**

- A component owns its styles: `ui/card-link.html` has `ui/card-link.css` beside
  it. The template asks for them with
  [`css.html`](../../layouts/_partials/css.html), so a page that calls the
  partial gets its styles too, and a page that does not call it does not load
  them. A look without a partial of its own, such as `ui/card.css`, is asked for
  by each template that writes its classes.
- [`site/head/styles.html`](../../layouts/_partials/site/head/styles.html) links
  two fingerprinted stylesheets. The first is the same for every page:
  [`assets/css/site.css`](../../assets/css/site.css) gathers the tokens
  (`tokens.css`), the look of bare elements (`base.css`), our utilities
  (`utilities.css`) and the Tailwind utilities that the templates use, which
  Hugo lists in `hugo_stats.json` (`build.buildStats.enable`). The second joins
  the styles of the components that the page asked for: those in `ui/` go first,
  so what uses one can adjust it.
- `bun run styles` fails when a page writes a class of a component without its
  stylesheet, and when a stylesheet has a class that nobody writes.
- A component fills the space it gets. When one piece of content does not fit,
  change the content, not the frame.

- [`site/head/scripts.html`](../../layouts/_partials/site/head/scripts.html)
  inlines `site/theme-toggle.ts` to apply the theme before first paint.
- Scripts follow the same rule: `ui/list-tools.html` has `ui/list-tools.ts`
  beside it, and a template asks for it with
  [`js.html`](../../layouts/_partials/js.html).
  [`site/scripts.html`](../../layouts/_partials/site/scripts.html) then builds
  each script that the page asked for once, with `js.Build` (esbuild), through
  `site/script.html`. The build fails when a template asks for a script that
  does not exist. `assets/js/` holds only what comes from a package.
- Two scripts go on every page, after `load` and the first paint
  (`site/load-after.html`): `site/page.ts` (the drawer, instant.page and the
  visit count) and `search/dialog.ts`, the search over the Pagefind API with its
  Ctrl/⌘ K and `/` shortcuts.
- Hugo colours the code blocks when it builds (`_markup/render-codeblock.html`),
  so no highlighter reaches the reader.
- [`media/document.html`](../../layouts/_partials/media/document.html) draws a
  PDF as a document: title, size, "Descargar" and, with `open`, the viewer open;
  without `open`, "Ver" unfolds it. It asks for
  [`media/document.ts`](../../layouts/_partials/media/document.ts), which
  imports pdf.js only when a viewer opens and draws one page at a time on a
  `<canvas>`. Over it goes the text of the page, which
  [`media/document-selection.ts`](../../layouts/_partials/media/document-selection.ts)
  (textglide) lets the reader select and copy. The page keeps its size from the
  first paint. If the PDF does not load, the viewer shows the error and leaves
  the "Abrir en otra pestaña" link.
- `module.toml` mounts `pdfjs-dist` from `node_modules` in `assets/js/vendor/`,
  and the Jost fonts (`.woff2` only) in `static/fonts/jost/`.
  `assets/js/vendor/` is not edited. The Jost `@font-face` rules are in
  `tokens.css`, and `site/head/fonts.html` preloads the upright Jost. Until it
  arrives the text shows in a font of the device, which `tokens.css` scales to
  the width and the line of Jost, so the change moves almost nothing.
- A page with a long body or list puts the class `later` on it and asks for
  [`ui/later.css`](../../layouts/_partials/ui/later.css) and
  [`ui/later.ts`](../../layouts/_partials/ui/later.ts). The browser then lays
  out only what is near the screen before the first paint, and the script lays
  out the rest after the load, a few items at a time. A jump to a heading lays
  out everything at once, so it lands in the right place.
- A control that needs a script is in the page from the start, and its CSS hides
  it with `@media (scripting: none)`. A script that showed it would push the
  page down.

**The formulas.** Hugo cannot run Typst, so
[`scripts/math.ts`](../../scripts/math.ts) runs first. It finds every LaTeX
formula in `content/`, in `transcripts/` and in the publication titles of
`data/`, translates it with the
[MiTeX](https://typst.app/universe/package/mitex) package and exports it as
MathML with Typst. [`scripts/mathml.ts`](../../scripts/mathml.ts) then corrects
what browsers draw differently from Typst. The result is `assets/math.json`,
which git ignores: the MathML of each formula, under a key made from its type
and text.

- [`_markup/render-passthrough.html`](../../layouts/_markup/render-passthrough.html)
  receives from goldmark the formulas of a page with `math: true`, and
  `math/formula.html` places the MathML of each one. In transcriptions,
  `math/text.html` finds them in the text. Its pattern and the key are repeated
  in `scripts/math.ts`: change them together. `research/title.html` draws the
  formulas of a publication title the same way.
- The browser draws the formulas, without a script. Their text can be selected,
  and a screen reader reads the MathML. The LaTeX goes in `data-tex`:
  `math/formula.ts` puts it in the copied text.
- The fonts in `static/fonts/math/` are parts of New Computer Modern Math that
  [`scripts/math-font.py`](../../scripts/math-font.py) cuts by the
  `unicode-range` of each rule in `math/formula.css`. A page loads only the
  parts it uses. A character outside the ranges shows in another font: add it to
  a range and run the script again. The script also seats each accent mark on
  the baseline with a width, and makes fraction and root bars one pixel thick:
  without this, Safari and Chrome draw a `\vec` beside its letter and Safari
  drops the bars. The width of each character is in the `hmtx` table and in its
  outline, and the script makes them equal: Windows reads the one in the
  outline. Each file name carries a hash of its content, because browsers keep
  the fonts for a month.
- No browser breaks a line inside `<math>`, so `scripts/mathml.ts` splits a long
  inline formula into several. A block formula wider than the column scrolls.
- The site search leaves formulas out, because their letters in a row are not
  words. Feed readers remove MathML, so the RSS feed uses a page's `description`
  when its summary has formulas.
- A formula that Typst cannot read stops the build. In a transcription or a
  publication title its source is shown instead: the first is still under
  review, and the second comes from the publisher.
- Typst's HTML output is experimental. When you raise the Typst version in
  `mise.toml` or the MiTeX version in `scripts/math.ts`, look at a page with
  formulas.

**The figures.** [`scripts/figures.ts`](../../scripts/figures.ts) compiles each
`.typ` file in `content/` to an SVG under `assets/figuras/`, at the same path,
which git ignores. It swaps the colours of
[`assets/typst/colores.typ`](../../assets/typst/colores.typ) for the theme's
variables, prefixes the SVG's ids so two figures on a page do not clash, sizes
it in pixels and rounds its coordinates to a hundredth of a point, which takes a
third off its weight. It skips a figure whose SVG is newer than the figure and
than every file in `assets/typst/`. The `svg` shortcode inlines the result
([shortcodes](shortcodes.md#svg)). A figure that Typst cannot compile stops the
build.

**The build.** `bun run build` runs `scripts/math.ts`, `scripts/figures.ts`,
`hugo --gc --minify` and `pagefind --site public`. `bun run dev` keeps
`scripts/math.ts` watching `content/` and `transcripts/`, and
`scripts/figures.ts` watching `content/` and `assets/typst/`, beside the Hugo
server. Hugo writes the pages, `_headers` and `sitemap.xml` to `public/`;
Pagefind indexes `data-pagefind-body` and writes `public/pagefind/`. The menu,
the breadcrumbs, the footer and the pagination carry
`data-pagefind-ignore="all"`, so results show only the page's text.

**The server.** [`wrangler.toml`](../../wrangler.toml) defines the Worker `web`:
`assets.directory = "./public"` serves it. Its script, `worker/index.ts`,
answers `/api/search` and `/api/visit`, which log searches and page views, and
the paths with no file, which return `404.html`. The host comes from `baseURL`
in [`config/_default/config.toml`](../../config/_default/config.toml). Details:
[deployment](despliegue.md).

## Code map

| Path            | Responsibility                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| --------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `content/`      | Markdown pages, resource YAML and PDFs. See [content](contenido.md).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| `transcripts/`  | The originals that chapters adapt, written by the review bot. See [content](contenido.md#chapters-with-an-original).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| `layouts/`      | Hugo Go templates, shortcodes and partials.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| `assets/`       | CSS, TypeScript, fonts and icons that Hugo compiles.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| `static/`       | Files copied as they are: favicons, images, fonts.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| `data/`         | JSON and YAML read with `hugo.Data`: CSP headers, months, home page and members.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| `config/`       | Hugo configuration per environment.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| `archetypes/`   | Templates for `hugo new`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| `scripts/`      | `openalex.ts` and `playlists.ts` write `data/researchers/` and `data/playlists/`, the second with one file for each video host in `playlists/`; `landmask.ts`, `assets/maps/land.bin`; `outlines.ts`, `data/outlines.json`, both from the atlas that `atlas.ts` reads; `math.ts` and `mathml.ts` write the formulas to `assets/math.json`, and `math-font.py` their fonts; `figures.ts` compiles the Typst figures to `assets/figuras/`; `csp.ts` checks the built pages against the CSP; `formulas.ts` checks that the notes and the exams show no formula as LaTeX; `numbers.ts` recalculates the numbers of the worked examples with the calculations in `numbers/` and fails when the text gives another; `images.ts` checks that Markdown breaks no image tag; `views.ts` checks that `ui/views.css` shows every view radio; `links.ts` checks the external links of the pages and of `data/abroad.yaml` when they change; `harvest-age.ts` fails when a source of opportunities has not been harvested for over three days; `searches.ts` and `visits.ts` print the search and visit logs. |
| `worker/`       | The Worker script: `/api/search` and `/api/visit` write the search and visit logs. See [deployment](despliegue.md).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| `.github/`      | Workflows, issue templates and `CONTRIBUTING.md`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| `wrangler.toml` | Deployment. See [deployment](despliegue.md).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |

## Configuration

`config/_default/` has `config.toml` (outputs, permalinks), `markup.toml`,
`menus.toml`, `module.toml` and `params.toml`.

- The site uses no taxonomies (`disableKinds`). The `blog` permalink is in
  `[permalinks]`.
- `home` also produces `_headers` (output format `HEADERS`), generated by
  `layouts/index.headers`. The CSP comes from `data/fixes/headers.yml`.
- `layouts/sitemap.xml` generates `/sitemap.xml`. A page with
  `sitemap_exclude: true` in its front matter is left out.
- `params.toml` turns on the site's features in `options` (dark mode,
  highlighting).
- Markdown images (`_markup/render-image.html`) and those of the `img` shortcode
  go through [`media/picture.html`](../../layouts/_partials/media/picture.html),
  which builds the `srcset` with the widths in `params.toml` and uses the
  browser's lazy loading (`loading="lazy"`).
- A photo that opens large is a link to its file with `data-photo`, `data-width`
  and `data-height`. A page that has one loads the viewer
  ([`media/viewer.html`](../../layouts/_partials/media/viewer.html) and
  `media/viewer.ts`), which goes through all its photos. The value of
  `data-photo` is the caption; when it is empty, the `figcaption` is.
  `media/picture.html` sets them.

Other folders in `layouts/`: each section uses the folder with its name.
`personas` has no content files except the written pages: its adapter
`content/personas/_content.gotmpl` creates one page per person in
`data/physicists.json` and `data/people.toml` (see
[people](contenido.md#people)). That page gathers their courses with
`data/person-courses.html` and numbers its sources with `data/cite-marks.html`.
`equipo` and `docentes` (`/unmsm/docentes/`) list people; `fisicos` is the map.
`facultad` is the page of the faculty (see
[the faculty](contenido.md#the-faculty)). `videos` has no content files: its
adapter `content/videos/_content.gotmpl` creates one page per playlist in the
courses' `playlists.yaml` (see [courses](cursos.md#playlists)), and
`layouts/_partials/ui/player.ts` plays each lesson on the same page.
`grabaciones` has none either: its adapter creates one page per series and one
per talk from `data/recordings.json` (see [talks](grabaciones.md)).
`organizaciones` creates one page per place in `data/physicists.json` (see
[organisations](organizaciones.md)), and `grupos`, one per group in
`data/groups.json` (see [research groups](grupos.md)). `posgrado` creates one
per institute in `data/abroad.yaml` (see
[postgraduate study abroad](posgrado-extranjero.md)). `revista` is a single page
that lists `data/journal.json` (see [journal](revista.md)), `revistas` creates
one per journal in `data/venues.json` (see [journals](revistas.md)),
`oportunidades` is one that lists `data/opportunities.json` plus, through its
adapter, one per employer with physics calls (see
[opportunities](oportunidades.md)), and `proyectos` one that lists
`data/grants.json` (see [projects](proyectos.md)).

## Glossary

| Term                | Meaning                                                                                               |
| ------------------- | ----------------------------------------------------------------------------------------------------- |
| bundle              | A folder with an `index.md` and its resources (YAML, PDFs, images). A branch bundle uses `_index.md`. |
| guide               | The `_index.md` of a course: its facts, its introduction and its topics.                              |
| syllabus (offering) | One term of a course: a `2022-I/` folder with `layout: "offering"` and its `silabo*.pdf`.             |
| exam (`exam`)       | A transcribed past exam: an `examen-parcial-2022-II/` folder with `layout: "exam"`.                   |
| partial             | A reusable template in `layouts/_partials/`, called with `partial`.                                   |
| shortcode           | A tag in the Markdown body, defined in `layouts/_shortcodes/`.                                        |
| content adapter     | `_content.gotmpl`: creates pages from a file in `data/` instead of one `.md` per page.                |
| `cascade`           | Front matter that a section passes to all its descendants.                                            |
| slug                | A person's key in `data/physicists.json` or `data/people.toml`; their page is `/personas/<slug>/`.    |
