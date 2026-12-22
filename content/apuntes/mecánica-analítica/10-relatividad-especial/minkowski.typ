#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  // Rapidity 0.45; u is the length of one unit.
  let f = 0.45
  let u = 2.6
  line((-0.6, 0), (5.6, 0), stroke: eje, mark: punta)
  line((0, -0.6), (0, 5.6), stroke: eje, mark: punta)
  content((5.7, 0), $x$, anchor: "west")
  content((0, 5.7), $c t$, anchor: "south")
  line((0, 0), (5, 5), stroke: guia)
  content((5.05, 5.05), [luz], anchor: "south-west")
  let m = calc.tanh(f)
  line((0, 0), (5.3, 5.3 * m), ..vec(acento))
  line((0, 0), (5.3 * m, 5.3), ..vec(acento))
  content((5.4, 5.3 * m), $x'$, anchor: "west")
  content((5.3 * m, 5.4), $c t'$, anchor: "south")
  let h = (paint: calido, thickness: 1.2pt)
  line(..range(0, 41).map(i => { let a = i * 0.03; (u * calc.sinh(a), u * calc.cosh(a)) }), stroke: h)
  line(..range(0, 41).map(i => { let a = i * 0.03; (u * calc.cosh(a), u * calc.sinh(a)) }), stroke: h)
  for p in ((0, u), (u, 0), (u * calc.sinh(f), u * calc.cosh(f)), (u * calc.cosh(f), u * calc.sinh(f))) {
    circle(p, radius: 0.09, fill: tinta, stroke: none)
  }
  content((-0.2, u), $1$, anchor: "east")
  content((u, -0.25), $1$, anchor: "north")
  content((u * calc.sinh(f) + 0.1, u * calc.cosh(f) - 0.15), $1$, anchor: "north-west")
  content((u * calc.cosh(f) + 0.2, u * calc.sinh(f) - 0.1), $1$, anchor: "north-west")
})
