# Figures

Put a `.typ` file in the page's folder and name it in the `svg` shortcode:

```markdown
{{< svg src="vector.typ" alt="Flecha que muestra el módulo de un vector" caption="Componentes de un vector." >}}
```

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

Preview it:

```bash
mise exec -- typst compile --root . --format png FILE out.png
```

| Parameter | Values                                                                                  |
| --------- | --------------------------------------------------------------------------------------- |
| `src`     | A `.typ` or `.svg` file. It can be another page's: `../examen-final-2021-I/helice.typ`. |
| `alt`     | What the figure shows.                                                                  |
| `caption` | Plain-text caption.                                                                     |

The build fails when the file is missing or Typst cannot compile it.

## Draw

The first two lines of the example open every figure. Then draw with
[CeTZ](https://typst.app/universe/package/cetz) or plain Typst. Text at the
default 12pt prints at the size of the page's text.

Colour only with the names in [`colores.typ`](../assets/typst/colores.typ):
`tinta`, `tenue`, `acento`, `calido` and `fondo`. They follow the light and dark
themes.

`figura.typ` includes the parts that figures share. Import the others after it:

| File                                             | Draws                                                                          |
| ------------------------------------------------ | ------------------------------------------------------------------------------ |
| [`dibujo.typ`](../assets/typst/dibujo.typ)       | Arrows, angles, axes, springs, blocks and pulleys. Included.                   |
| [`graficas.typ`](../assets/typst/graficas.typ)   | Functions: `plano` sets the scale, `marco` the axes and `traza` a curve.       |
| [`flujo.typ`](../assets/typst/flujo.typ)         | Flowcharts.                                                                    |
| [`circuitos.typ`](../assets/typst/circuitos.typ) | Circuits: each part goes from one point to another with its wires.             |
| [`esfera.typ`](../assets/typst/esfera.typ)       | Spheres: `curva-esfera` dashes the part behind, `boveda` is the celestial one. |

## An SVG by hand

An `.svg` file goes into the page as it is. Use the site's variables for its
colours: `var(--accent)` for data, `var(--fg)` and `var(--muted)` for text and
`var(--line)` for the grid.

## How they are built

[`scripts/figures.ts`](../scripts/figures.ts) compiles each `.typ` file of
`content/` to an SVG at the same path under `assets/figuras/`, which git
ignores. It swaps the colours for the theme's variables and prefixes the ids, so
that two figures of a page do not clash. It skips a figure whose SVG is newer
than the figure and than every file in `assets/typst/`.
