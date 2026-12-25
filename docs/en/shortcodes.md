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

## `letter`

A request to fill in on the page and download as Word or PDF, or copy. A blank
goes in brackets, and blanks with the same name fill together in every letter on
the page. In double brackets, the blank takes several lines. Write only the
body: the shortcode adds the date, the greeting and the signature.

```markdown
{{< letter to="eapfis@unmsm.edu.pe" office="Director de la Escuela Profesional de Física" subject="Solicitud de apertura del curso [curso]" signers="true" >}}

Soy [nombre completo]. Solicito la apertura del curso [curso].

[[Los motivos]]

{{< /letter >}}
```

| Parameter | Values                                                 |
| --------- | ------------------------------------------------------ |
| `to`      | The address that receives it.                          |
| `office`  | Who it is addressed to. It can hold blanks.            |
| `subject` | The subject. It can hold blanks. It names the file.    |
| `signers` | `true` adds a sheet with the list for a group to sign. |

`layouts/_shortcodes/letter-docx.ts` writes the Word file in the browser, and
`letter-print.ts` prepares the sheet to print or save as PDF. When you change
the design of one, change the other too.

## `meals`

The trays of the dining hall, from `data/menu.yaml`. Each meal has its photo at
`assets/menu/<date>-<meal>.webp`, 1200 × 675 pixels; without it the build fails.
The WhatsApp channel they come from keeps only 30 days, so new ones have to be
copied by hand before they are deleted.

```markdown
{{% meals %}}
{{< meals last="4" >}}
{{< meals breakfast="true" >}}
```

| Parameter   | Values                                                 |
| ----------- | ------------------------------------------------------ |
| none        | Every lunch and dinner, by week.                       |
| `last`      | How many lunches and dinners to show, from the latest. |
| `breakfast` | `true` shows the breakfasts instead of the trays.      |

## `photos`

Small photos from the page's folder, two to a row, each with its text. Each one
opens in the viewer.

```markdown
{{< photos "entrada.webp" "Entrada del primer piso" "cola.webp" "La cola" >}}
```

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
