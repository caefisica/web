#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((0, -0.75), (0, 0.75), stroke: guia)
  line((0, 0), (5.6, 0), stroke: guia)
  line((5, -0.7), (5, 2), stroke: guia)
  for y in (0.75, -0.75) {
    for r in (0.25, 0.45) { circle((0, y), radius: r, stroke: acento + 0.8pt) }
    punto((0, y))
  }
  rect((4.83, 2), (5.17, 2.65), fill: relleno, stroke: borde)
  flecha((5, 2.65), (5, 3.5), nombre: [norte], ancla: "west", color: calido, grosor: 1.2pt)
  cota((-0.8, -0.75), (-0.8, 0.75), [300 m], ancla: "east")
  cota((5.5, 0), (5.5, 2), [400 m], ancla: "west")
  rotulo((2.5, 0), [1000 m], ancla: "north")
})
