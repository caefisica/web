#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  circle((0, 0), radius: (1.3, 0.38), fill: relleno, stroke: borde)
  rect((-1.3, 0), (1.3, 3.8), fill: relleno, stroke: none)
  for x in (-1.3, 1.3) { line((x, 0), (x, 3.8), stroke: borde) }
  circle((0, 3.8), radius: (1.3, 0.38), fill: fondo, stroke: borde)
  flecha((0, 3.8), (1.17, 3.96), nombre: $a$, en: 0.5, ancla: "north", sep: 0.05)
  flecha((0, 0.7), (0, 2.6), nombre: $arrow(J)$, en: 0.6, ancla: "west", color: calido, grosor: 1.4pt)
})
