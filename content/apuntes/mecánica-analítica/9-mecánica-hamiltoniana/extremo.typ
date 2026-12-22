#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  line((0, 0), (8, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 4.6), stroke: eje, mark: punta)
  content((8.1, 0), $t$, anchor: "west")
  content((0, 4.7), $q$, anchor: "south")
  let y(x, d) = 1 + 0.9 * (x - 1) - 0.085 * calc.pow(x - 1, 2) + d * (x - 1) / 5.5
  let traza(d) = range(0, 41).map(i => { let x = 1 + i * 5.5 / 40; (x, y(x, d)) })
  line((1, 0), (1, 1), stroke: guia)
  line((6.5, 0), (6.5, y(6.5, 1.1)), stroke: guia)
  line(..traza(1.1), stroke: (paint: calido, thickness: 1.4pt))
  line(..traza(0), stroke: curva)
  for p in ((1, 1), (6.5, y(6.5, 0)), (6.5, y(6.5, 1.1))) { circle(p, radius: 0.09, fill: tinta, stroke: none) }
  content((1, -0.15), $t_1$, anchor: "north")
  content((6.5, -0.15), $t_2$, anchor: "north")
  line((6.85, y(6.5, 0)), (6.85, y(6.5, 1.1)), stroke: eje, mark: (start: "stealth", end: "stealth", fill: tinta))
  content((7, y(6.5, 0.55)), $delta q$, anchor: "west")
})
