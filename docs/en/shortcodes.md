# Shortcodes

[Español](../es/shortcodes.md)

The shortcodes live in [`layouts/_shortcodes/`](../../layouts/_shortcodes). Use
them inside the Markdown of `content/`.

## `resource-table`

A list of books from a YAML file in the page's folder. Each row shows title,
author and publisher, and a button per link with the edition and year. The YAML
fields are in [courses](cursos.md#books).

```markdown
{{< resource-table resource="books-theoretical.yaml" >}}
```

| Parameter  | Values                                           |
| ---------- | ------------------------------------------------ |
| `resource` | Name of the YAML in the page's folder. Required. |

## `research-groups`

Research groups from the `groups` field of the page's front matter: first an
index by research line, then one row per group sorted by acronym. Without
`groups` the build fails. `content/unmsm/facultad/gi.md` uses it.

```yaml
groups:
  - acronym: GISICOF
    name: Grupo de Investigación de Sistemas Complejos Funcionalizados
    url: https://vrip.unmsm.edu.pe/gisicof
    head:
      { person: carlos-vladimir-landauro-saenz, email: clandauros@unmsm.edu.pe }
    lines:
      - Propiedades estructurales de las nanopartículas
```

| Field     | Values                                                                                                                 |
| --------- | ---------------------------------------------------------------------------------------------------------------------- |
| `acronym` | Acronym. Its lowercase form is the row's anchor (`#gisicof`).                                                          |
| `name`    | Group name. If equal to the acronym, it is shown once.                                                                 |
| `url`     | The group's page. Optional; with it the row shows a "VRIP" button.                                                     |
| `head`    | `email` and either `name` or `person`: the slug of a person, which links their page. A slug that does not exist fails. |
| `lines`   | Research lines. Optional. Write the same line with the same text in every group, or the index splits it.               |

```markdown
{{< research-groups >}}
```

## `alert`

A notice with an icon. The text goes in `text` or between the tags.

```markdown
{{< alert icon="📌" text="Este curso requiere Cálculo II." />}}
```

| Parameter | Values                                                                                        |
| --------- | --------------------------------------------------------------------------------------------- |
| `icon`    | Text or emoji shown on the left.                                                              |
| `context` | Colour variant: `warning` (default), `info`, `danger`, `primary`, `dark`, `light` or `white`. |
| `text`    | HTML content. If missing, the inner content is used.                                          |

## `infobox-alert`

A box with an information icon. It takes `text` or inner content, which is
processed as Markdown.

```markdown
{{< infobox-alert text="En este curso verás los conceptos básicos." />}}
```

## `details`

A collapsible block. The first argument is the title; the second, optional, is
copied as an attribute of `<details>` (for example `open`).

```text
{{< details "Acerca de los libros" >}}
Texto en Markdown.
{{< /details >}}
```

## `pdf`

A PDF as a document: a row with title, size, "Ver" and "Descargar"; "Ver" opens
the viewer. The build fails if the file does not exist.

```markdown
{{< pdf file="plan2018.pdf" title="Plan de estudios 2018" >}}
```

| Parameter | Values                                                                                  |
| --------- | --------------------------------------------------------------------------------------- |
| `file`    | Name of the PDF in the page's folder. A single-file page looks in its section's folder. |
| `title`   | Name of the document. Defaults to the file name.                                        |
| `open`    | `true` shows the viewer open, for a page whose content is the document.                 |

## `img` and `img-simple`

An image from the page's folder. `src` is matched as a fragment of the file
name.

```markdown
{{< img src="feynmann.jpg" alt="Feynman en el CERN" caption="© CERN" class="border-0" >}}
{{< img-simple src="3Blue1Brown.png" alt="Miniatura del video" >}}
```

| Parameter | Shortcode           | Values                     |
| --------- | ------------------- | -------------------------- |
| `src`     | `img`, `img-simple` | Fragment of the file name. |
| `alt`     | `img`, `img-simple` | Alternative text.          |
| `class`   | `img`, `img-simple` | Extra CSS classes.         |
| `caption` | `img`               | Caption in HTML.           |

## `svg`

An SVG chart from the page's folder, inlined in the HTML so that its colours
follow the light or dark theme. In the file, use the site's variables:
`var(--accent)` for data, `var(--fg)` and `var(--muted)` for text and
`var(--line)` for the grid.

```markdown
{{< svg src="poisson.svg" alt="Barras de la distribución de Poisson" caption="Distribución de Poisson." >}}
```

A figure drawn in Typst is a `.typ` file in the page's folder, named in `src`
the same way:

```markdown
{{< svg src="vector.typ" alt="Flecha que muestra el módulo de un vector" caption="Componentes de un vector." >}}
```

The file starts with the two lines below and draws with
[CeTZ](https://typst.app/universe/package/cetz) or plain Typst. Colour it with
the names [`colores.typ`](../../assets/typst/colores.typ) defines: `tinta`,
`tenue`, `acento`, `calido` and `fondo`. They become the theme's variables, so
the figure follows light and dark mode. Text at the default 12pt prints at the
size of the page's text.

```typst
#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let m = polar(3.6, -56deg)
  techo((0, 0))
  line((0, 0), m, stroke: objeto)
  masa(m, nombre: $m$)
})
```

[`dibujo.typ`](../../assets/typst/dibujo.typ) holds the parts that figures
share: arrows, angles, axes, springs, blocks, pulleys. Use them before you draw
your own. When two pages need the same figure, keep one file and name it from
the other page: `src="../examen-final-2021-I/helice.typ"`.

[`graficas.typ`](../../assets/typst/graficas.typ) plots functions: `plano` sets
the scale, `marco` draws the axes and `traza` draws a curve.
[`flujo.typ`](../../assets/typst/flujo.typ) draws flowcharts and
[`circuitos.typ`](../../assets/typst/circuitos.typ) draws electric circuits:
each part goes from one point to another with its wires.
[`esfera.typ`](../../assets/typst/esfera.typ) draws a sphere: `esfera` sets the
view, `curva-esfera` draws a curve and dashes the part behind, and `boveda`,
`celeste` and `astro` build the celestial sphere of a latitude. A figure imports
these three files after `figura.typ`.

`mise exec -- typst compile --root . --format png FILE out.png` draws a preview.

| Parameter | Values                                             |
| --------- | -------------------------------------------------- |
| `src`     | Name of the file. The build fails if it is absent. |
| `alt`     | Alternative text: describes what the chart shows.  |
| `caption` | Plain-text caption.                                |

| `caption` | Plain-text caption. |
