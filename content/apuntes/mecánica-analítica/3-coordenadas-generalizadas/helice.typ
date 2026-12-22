#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#let (a, b) = (1.6, 0.27)
#let q(f) = (a * calc.cos(f), 0.32 * a * calc.sin(f) + b * f)

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.5pt, dash: "dashed")
  line((0, -0.8), (0, 5.8), stroke: eje, mark: punta)
  content((0, 5.9), $z$, anchor: "south")
  line(..range(0, 181).map(i => q(i / 180 * 6 * calc.pi)), stroke: (paint: acento, thickness: 1.4pt))
  let (u, v) = (q(2 * calc.pi), q(4 * calc.pi))
  line(u, (2.7, u.at(1)), stroke: guia)
  line(v, (2.7, v.at(1)), stroke: guia)
  line((2.5, u.at(1)), (2.5, v.at(1)), stroke: eje, mark: (start: "stealth", end: "stealth", fill: tinta, scale: 0.7))
  content((2.7, (u.at(1) + v.at(1)) / 2), $2 pi b$, anchor: "west")
  let w = 4 * calc.pi
  line((0, w * b), v, stroke: guia)
  content((0.75, w * b + 0.08), $a$, anchor: "south")
  circle(v, radius: 0.17, fill: calido, stroke: none)
})
