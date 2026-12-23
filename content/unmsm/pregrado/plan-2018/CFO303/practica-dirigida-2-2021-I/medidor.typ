#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  recipiente((0, 0), 6.4, 5, 4.4)
  let y = 1.3
  rect((2, y - 0.6), (3.8, y + 0.6), fill: fondo, stroke: none)
  resorte((2, y), (3.7, y), vueltas: 6, cabo: 0.15)
  rect((3.7, y - 0.6), (3.95, y + 0.6), fill: tenue, stroke: borde)
  line((4.4, y + 0.6), (2, y + 0.6), (2, y - 0.6), (4.4, y - 0.6), stroke: borde)
  line((4.1, y), (5.7, y), stroke: guia)
  cota((5.4, y), (5.4, 4.4), $h$, ancla: "west")
})
