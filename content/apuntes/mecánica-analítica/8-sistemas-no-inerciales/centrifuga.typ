#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let q = (2.2, 2.4)
  line((0, 0), (0, 4), ..vec(acento))
  content((0.2, 4), $arrow(omega)$, anchor: "west")
  circle((0, 2.4), radius: (2.2, 0.55), stroke: guia)
  line((0, 0), q, ..vec(tinta))
  content((1.25, 1.1), $arrow(r)'$, anchor: "north-west")
  line(q, (4.4, 2.4), ..vec(calido))
  content((4.55, 2.4), [fuerza centrífuga], anchor: "west")
  circle((0, 0), radius: 0.09, fill: tinta, stroke: none)
})
