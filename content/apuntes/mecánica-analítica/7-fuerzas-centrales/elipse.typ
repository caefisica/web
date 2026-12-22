#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Focus at the origin; centre at (-x0, 0).
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let (a, e) = (3, 0.55)
  let b = a * calc.sqrt(1 - e * e)
  let x0 = a * e
  circle((0, 0), radius: a * (1 - e), stroke: guia)
  circle((0, 0), radius: a * (1 + e), stroke: guia)
  line((-5.3, 0), (5.4, 0), stroke: eje, mark: punta)
  line((0, -5), (0, 5.2), stroke: eje, mark: punta)
  content((5.5, 0), $x$, anchor: "west")
  content((0.15, 5.2), $y$, anchor: "west")
  circle((-x0, 0), radius: (a, b), stroke: curva)
  let cota = (stroke: (paint: tinta, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: tinta))
  line((-x0, 0), (-x0, b), ..cota)
  content((-x0 - 0.12, 1.2), $b$, anchor: "east")
  line((-x0 - a, -0.35), (-x0, -0.35), ..cota)
  content((-x0 - a / 2, -0.45), $a$, anchor: "north")
  line((-x0, -0.35), (0, -0.35), ..cota)
  content((-x0 / 2, -0.45), $x_0$, anchor: "north")
  circle((-x0, 0), radius: 0.07, fill: tinta, stroke: none)
  circle((0, 0), radius: 0.12, fill: calido, stroke: none)
  circle((a - x0, 0), radius: 0.09, fill: tinta, stroke: none)
  circle((-a - x0, 0), radius: 0.09, fill: tinta, stroke: none)
  content((a - x0 + 0.12, 0.12), $r_"mín"$, anchor: "south-west")
  content((-a - x0 - 0.12, 0.12), $r_"máx"$, anchor: "south-east")
})
