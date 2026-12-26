# Shortcodes

Use them inside the Markdown of `content/`. They live in
[`layouts/_shortcodes/`](../layouts/_shortcodes).

## `resource-table`

A list of [books](courses.md#books) from a YAML file in the page's folder.

```markdown
{{< resource-table resource="books-theoretical.yaml" >}}
```

## `alert`

A notice with an icon. The text goes in `text`, as HTML, or between the tags.

```markdown
{{< alert icon="📌" text="Este curso requiere Cálculo II." />}}
```

| Parameter | Values                                                                        |
| --------- | ----------------------------------------------------------------------------- |
| `icon`    | Text or emoji on the left.                                                    |
| `context` | `warning` (default), `info`, `danger`, `primary`, `dark`, `light` or `white`. |
| `text`    | The notice.                                                                   |

## `infobox-alert`

A box with an information icon. It takes `text` or inner Markdown.

```markdown
{{< infobox-alert text="En este curso verás los conceptos básicos." />}}
```

## `details`

A block that folds. The first argument is the title. The second, optional, is an
attribute of `<details>`, such as `open`.

```text
{{< details "Acerca de los libros" >}}
Texto en Markdown.
{{< /details >}}
```

## `pdf`

A PDF with its title, its size and the buttons "Ver" and "Descargar".

```markdown
{{< pdf file="plan2018.pdf" title="Plan de estudios 2018" >}}
```

| Parameter | Values                                                                  |
| --------- | ----------------------------------------------------------------------- |
| `file`    | A PDF in the page's folder, or in its section's for a single-file page. |
| `title`   | Name of the document. Defaults to the file name.                        |
| `open`    | `true` opens the viewer, for a page whose content is the document.      |

The build fails when the file is missing.

## `letter`

A request that the reader fills in and copies, or downloads as Word or PDF.

```markdown
{{< letter to="eapfis@unmsm.edu.pe" office="Director de la Escuela Profesional de Física" subject="Solicitud de apertura del curso [curso]" signers="true" >}}

Soy [nombre completo]. Solicito la apertura del curso [curso].

[[Los motivos]]

{{< /letter >}}
```

Write only the body: the shortcode adds the date, the greeting and the
signature. A blank goes in brackets, and blanks with the same name fill together
across the page. Double brackets take several lines.

| Parameter | Values                                                 |
| --------- | ------------------------------------------------------ |
| `to`      | The address that receives it.                          |
| `office`  | Who it is addressed to. It can hold blanks.            |
| `subject` | The subject, which names the file. It can hold blanks. |
| `signers` | `true` adds a sheet for a group to sign.               |

`letter-docx.ts` writes the Word file and `letter-print.ts` the printed one.
Change their design together.

## `meals`

The trays of the dining hall, from `data/menu.yaml`.

```markdown
{{% meals %}}
{{< meals last="4" >}}
{{< meals breakfast="true" >}}
```

| Parameter   | Values                                            |
| ----------- | ------------------------------------------------- |
| none        | Every lunch and dinner, by week.                  |
| `last`      | How many lunches and dinners, from the latest.    |
| `breakfast` | `true` shows the breakfasts instead of the trays. |

Each meal needs its photo at `assets/menu/<date>-<meal>.webp`, 1200 × 675
pixels, or the build fails. The WhatsApp channel they come from keeps only 30
days.

## `photos`

Small photos from the page's folder, each with its caption. They open in the
viewer.

```markdown
{{< photos "entrada.webp" "Entrada del primer piso" "cola.webp" "La cola" >}}
```

## `img` and `img-simple`

An image from the page's folder. `src` is a fragment of the file name.

```markdown
{{< img src="feynmann.jpg" alt="Feynman en el CERN" caption="© CERN" class="border-0" >}}
{{< img-simple src="3Blue1Brown.png" alt="Miniatura del video" >}}
```

| Parameter | Values                          |
| --------- | ------------------------------- |
| `src`     | Fragment of the file name.      |
| `alt`     | Alternative text.               |
| `class`   | Extra CSS classes.              |
| `caption` | Caption in HTML. Only in `img`. |

## `svg`

A drawing in Typst or SVG: see [figures](figures.md).

## `cite`

A numbered link to a source of a person's page: see [people](people.md#sources).

## `renacyt-points`

The points and levels of RENACYT, from `data/renacyt.yaml`, with a calculator.
It takes no parameters.
