#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The Fermi sphere at rest and in a field E along -x. The real shift is about
// 1e-9 of the radius, so the figure exaggerates it.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (r, d) = (1.7, 0.45)
  circle((d, 0), radius: r, fill: acento.transparentize(80%), stroke: 1.4pt + acento)
  circle((0, 0), radius: r, stroke: (paint: tenue, thickness: 0.9pt, dash: "dashed"))
  line((-2.4, 0), (3, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, -2.1), (0, 2.3), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((3.1, 0), $k_x$, anchor: "west")
  content((0.12, 2.3), $k_y$, anchor: "west")
  line((0, 0), (d, 0), stroke: 1.6pt + calido)
  circle((d, 0), radius: 0.06, fill: calido, stroke: none)
  content((d + 0.05, -0.12), text(fill: calido)[$delta bold(k)$], anchor: "north")
  line((-2.4, -1.7), (-3.4, -1.7), stroke: 1.2pt + calido, mark: (end: "stealth", fill: calido))
  content((-2.9, -1.55), text(fill: calido)[$bold(E)$], anchor: "south")
})
