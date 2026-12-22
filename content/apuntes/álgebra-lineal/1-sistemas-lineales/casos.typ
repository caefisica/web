#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  for (i, nombre) in ([una solución], [infinitas], [ninguna]).enumerate() {
    let ox = i * 3.8
    line((ox - 0.2, 0), (ox + 3, 0), stroke: 0.7pt + tenue, mark: (end: "stealth", fill: tenue))
    line((ox, -0.2), (ox, 2.7), stroke: 0.7pt + tenue, mark: (end: "stealth", fill: tenue))
    content((ox + 1.4, -0.55), nombre)
  }
  line((0.2, 2.2), (2.7, 0.4), stroke: 1.3pt + acento)
  line((0.3, 0.3), (2.6, 2.3), stroke: 1.3pt + calido)
  circle((1.413, 1.327), radius: 0.09, fill: tinta, stroke: none)

  line((4, 2.2), (6.5, 0.4), stroke: 3.4pt + acento)
  line((4, 2.2), (6.5, 0.4), stroke: 1.2pt + calido)

  line((7.8, 1.8), (9.9, 0.29), stroke: 1.3pt + acento)
  line((8.1, 2.5), (10.3, 0.92), stroke: 1.3pt + calido)
})
