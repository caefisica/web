#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Cross-section of an n-channel field-effect transistor, not to scale.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  rect((0, -3), (10, 0), fill: tenue.transparentize(85%), stroke: 1pt + tinta)
  rect((0.6, -1), (3, 0), fill: calido.transparentize(65%), stroke: 1pt + calido)
  rect((7, -1), (9.4, 0), fill: calido.transparentize(65%), stroke: 1pt + calido)
  rect((3, -0.18), (7, 0), fill: acento, stroke: none)
  rect((2.8, 0), (7.2, 0.45), fill: fondo, stroke: 1pt + tinta)
  rect((2.8, 0.45), (7.2, 1), fill: tenue.transparentize(50%), stroke: 1pt + tinta)
  for (x, y, t) in ((1.7, 0, [fuente]), (5, 1, [compuerta]), (8.3, 0, [drenador])) {
    line((x, y), (x, 1.6), stroke: 1.2pt + tinta)
    content((x, 1.75), t, anchor: "south")
  }
  content((5, 0.225), text(size: 10pt)[óxido])
  content((5, 0.725), text(size: 10pt)[metal])
  content((1.8, -0.5), $n^+$)
  content((8.2, -0.5), $n^+$)
  content((5, -2.2), [silicio $p$])
  content((5, -0.9), text(fill: acento)[canal de electrones])
})
