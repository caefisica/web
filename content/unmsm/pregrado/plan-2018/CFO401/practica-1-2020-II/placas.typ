#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for y in (0, 2) { line((0, y), (6.2, y), stroke: tinta + 2.4pt) }
  line((0, 0), (1.6, 1.3), stroke: guia)
  flecha((0, 0), (0.95, 0.77), nombre: $v_0$, en: 0.6, ancla: "south-east", color: acento, grosor: 1.4pt, sep: 0.06)
  angulo((0, 0), 0deg, 39deg, radio: 0.9, nombre: $theta$, sep: 0.2)
  flecha((3.6, 0.4), (3.6, 1.6), nombre: $arrow(E)$, en: 0.5, color: calido, grosor: 1.4pt)
  cota((6.6, 0), (6.6, 2), $d$, ancla: "west")
  cota((0, -0.4), (6.2, -0.4), $L$, ancla: "north")
})
