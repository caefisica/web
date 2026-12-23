#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  suelo((-1, 0), 6)
  resorte((0, 0), (0, 1.5), vueltas: 6)
  rotulo((-0.25, 0.75), $k$, ancla: "east")
  resorte((2.4, 0), (2.4, 2.6), vueltas: 6)
  rotulo((2.15, 1), $k$, ancla: "east")
  line((2.4, 2.6), (2.4, 3), stroke: borde)
  circle((2.4, 4), radius: 1, fill: aceite, stroke: borde)
  line((0, 1.5), (3.9, 1.5), stroke: guia)
  line((2.4, 2.6), (3.9, 2.6), stroke: guia)
  cota((3.7, 1.5), (3.7, 2.6), $Delta L$, ancla: "west")
})
