#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The thin sector swept in dt is almost a triangle.
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let r(t) = 5 - 1.1 * calc.sin(2 * t)
  let en(t) = (r(t) * calc.cos(t), r(t) * calc.sin(t))
  let (a, b) = (24deg, 40deg)
  line((0, 0), ..range(0, 9).map(i => en(a + (b - a) * i / 8)), close: true, stroke: none, fill: acento.transparentize(75%))
  line(..range(0, 41).map(i => en(4deg + i * 1.7deg)), stroke: curva)
  line((0, 0), en(a), stroke: eje)
  line((0, 0), en(b), stroke: eje)
  arc((1.6 * calc.cos(a), 1.6 * calc.sin(a)), start: a, stop: b, radius: 1.6, stroke: eje)
  content((1.05, 1.2), $dif phi.alt$, anchor: "south-east")
  content((3.2, 1.3), $r$, anchor: "north-west")
  content((en(32deg).at(0) + 0.25, en(32deg).at(1) + 0.1), $r dif phi.alt$, anchor: "west")
  circle((0, 0), radius: 0.09, fill: tinta, stroke: none)
  content((-0.15, 0), $O$, anchor: "east")
})
