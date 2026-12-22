#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.5pt, dash: "dashed")
  let (l, th) = (4, 32deg)
  let m = (l * calc.sin(th), -l * calc.cos(th))
  line((-1.6, 0), (1.6, 0), stroke: (paint: tinta, thickness: 1pt))
  for i in range(0, 9) { line((-1.6 + 0.4 * i, 0), (-1.4 + 0.4 * i, 0.22), stroke: (paint: tenue, thickness: 0.5pt)) }
  line((0, 0), (3.4, 0), stroke: eje, mark: punta)
  content((3.5, 0), $x$, anchor: "west")
  line((0, 0), (0, -4.4), stroke: eje, mark: punta)
  content((0, -4.5), $y$, anchor: "north")
  line((0, 0), m, stroke: (paint: acento, thickness: 1.4pt))
  arc((0, -1.4), start: -90deg, stop: -90deg + th, radius: 1.4, stroke: eje)
  content((1.7 * calc.sin(th / 2), -1.75 * calc.cos(th / 2)), $theta$)
  content((l / 2 * calc.sin(th) + 0.2, -l / 2 * calc.cos(th)), $l$, anchor: "south-west")
  circle(m, radius: 0.24, fill: calido, stroke: none)
  content((m.at(0) + 0.4, m.at(1)), $m$, anchor: "west")
})
