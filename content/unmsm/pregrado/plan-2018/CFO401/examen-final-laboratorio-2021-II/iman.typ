#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((0, 0), (2.2, 0), stroke: guia)
  rect((2.2, -0.25), (5.2, 0.25), fill: relleno, stroke: borde)
  rotulo((2.2, 0.25), [N], ancla: "south-east", sep: 0.08)
  rotulo((5.2, 0.25), [S], ancla: "south-west", sep: 0.08)
  for x in (2.6, 4.8) {
    line((x, 0), (x, 0.9), stroke: guia)
    punto((x, 0), radio: 0.07)
  }
  cota((2.6, 0.8), (4.8, 0.8), $L$)
  line((0, 0), (0, -0.95), stroke: guia)
  line((3.7, 0.25), (3.7, -0.95), stroke: guia)
  cota((0, -0.8), (3.7, -0.8), $d$, ancla: "north")
  line((-1.5, 0), (-1.5, 1.2), (0, 1.2), stroke: guia)
  flecha((0, 0), (-1.5, 0), nombre: $B_p$, ancla: "east", color: acento, grosor: 1.4pt)
  flecha((0, 0), (0, 1.2), nombre: $B_x$, ancla: "south", color: acento, grosor: 1.4pt)
  flecha((0, 0), (-1.5, 1.2), nombre: $B_t$, ancla: "south-east", color: calido, grosor: 1.4pt, sep: 0.06)
  angulo((0, 0), 141.3deg, 180deg, radio: 0.7, nombre: $phi.alt$, sep: 0.2)
  punto((0, 0), nombre: $P$, ancla: "north-west", radio: 0.07, sep: 0)
})
