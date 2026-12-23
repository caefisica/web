#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  circle((0, 0), radius: (0.6, 1.5), fill: relleno, stroke: borde)
  rect((0, -1.5), (5, 1.5), fill: relleno, stroke: none)
  line((0, 1.5), (5, 1.5), stroke: borde)
  line((0, -1.5), (5, -1.5), stroke: borde)
  for y in (-0.6, 0.6) { line((0, y), (4.6, y), stroke: guia) }
  circle((5, 0), radius: (0.6, 1.5), fill: fondo, stroke: borde)
  circle((5, 0), radius: (0.24, 0.6), fill: acento.transparentize(60%), stroke: borde)
  for y in (-1.05, 1.05) { flecha((3.9, y), (1.1, y), color: calido, grosor: 1.1pt) }
  content((2.5, 0), text(calido, $K$))
  for y in (-0.35, 0, 0.35) { flecha((5, y), (6.3, y), color: acento, grosor: 1.1pt) }
  rotulo((6.3, 0), text(acento, $J$), ancla: "west")
  line((0, 1.6), (0, 2.1), stroke: guia)
  line((5, 1.6), (5, 2.1), stroke: guia)
  cota((0, 2), (5, 2), $h$)
})
