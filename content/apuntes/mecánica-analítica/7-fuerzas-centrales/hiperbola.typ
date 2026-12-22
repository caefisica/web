#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Asymptotes cross at (a e, 0) and make the angle phi* with +x.
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let curva = (paint: acento, thickness: 1.4pt)
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let (a, e) = (1.5, 1.6)
  let b = a * calc.sqrt(e * e - 1)
  line((-4.6, 0), (3.6, 0), stroke: eje, mark: punta)
  line((0, -3.9), (0, 4), stroke: eje, mark: punta)
  content((3.7, 0), $x$, anchor: "west")
  content((0.15, 4), $y$, anchor: "west")
  let c = a * e
  let k = 3.1
  line((c, 0), (c - a * k, b * k), stroke: guia)
  line((c, 0), (c - a * k, -b * k), stroke: guia)
  let f = calc.acos(-1 / e)
  arc((c + 0.6, 0), start: 0deg, stop: f, radius: 0.6, stroke: eje)
  content((c + 0.55, 0.55), $phi.alt^ast$, anchor: "south-west")
  line(..range(0, 61).map(i => {
    let s = -1.75 + 3.5 * i / 60
    (a * (e - calc.cosh(s)), b * calc.sinh(s))
  }), stroke: curva, mark: (end: "stealth", fill: acento))
  circle((0, 0), radius: 0.12, fill: calido, stroke: none)
  circle((a * (e - 1), 0), radius: 0.09, fill: tinta, stroke: none)
  content((a * (e - 1) + 0.05, -0.12), $r_"mín"$, anchor: "north-west")
})
