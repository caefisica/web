#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#let a = (0.8, 0.9)
#let b = (6.4, 3.3)
#let camino(c) = range(0, 61).map(i => {
  let s = i / 60
  (
    a.at(0) + (b.at(0) - a.at(0)) * s,
    a.at(1) + (b.at(1) - a.at(1)) * s + c * calc.sin(calc.pi * s),
  )
})

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.5pt, dash: "dashed")
  line((0, 0), (7.4, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 4.8), stroke: eje, mark: punta)
  content((7.5, 0), $t$, anchor: "west")
  content((0, 4.9), $x$, anchor: "south")
  for (p, nt) in ((a, $t_1$), (b, $t_2$)) {
    line((p.at(0), 0), p, stroke: guia)
    content((p.at(0), -0.2), nt, anchor: "north")
  }
  let base = camino(0.4)
  let otro = camino(1.9)
  line(..otro, stroke: (paint: calido, thickness: 1.2pt, dash: "densely-dashed"))
  line(..base, stroke: (paint: acento, thickness: 1.4pt))
  line(base.at(30), otro.at(30), stroke: eje, mark: (start: "stealth", end: "stealth", fill: tinta, scale: 0.6))
  content((3.75, 3.4), $eta(t)$, anchor: "west")
  content((4.9, 2.55), $x(t)$, anchor: "north-west")
  content((2.75, 3.65), $x(t) + eta(t)$, anchor: "south-east")
  for p in (a, b) { circle(p, radius: 0.09, fill: tinta, stroke: none) }
})
