#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  // World lines x = x0 + beta ct; light leaves A at the origin.
  let beta = 0.35
  let d = 2.2
  line((-4, 0), (5.2, 0), stroke: eje, mark: punta)
  line((0, -0.6), (0, 5.2), stroke: eje, mark: punta)
  content((5.3, 0), $x$, anchor: "west")
  content((0, 5.3), $c t$, anchor: "south")
  for (x, t) in ((-d, $B$), (0, $A$), (d, $C$)) {
    line((x, 0), (x + beta * 4.6, 4.6), stroke: (paint: acento, thickness: 1.2pt))
    content((x + beta * 4.6 + 0.05, 4.7), t, anchor: "south")
  }
  let b = d / (1 + beta)
  let c = d / (1 - beta)
  line((0, 0), (-b, b), ..vec(calido))
  line((0, 0), (c, c), ..vec(calido))
  line((-b, b), (-3.6, b), stroke: guia)
  line((c, c), (-3.6, c), stroke: guia)
  content((-3.7, b), $c t_B$, anchor: "east")
  content((-3.7, c), $c t_C$, anchor: "east")
  circle((-b, b), radius: 0.09, fill: tinta, stroke: none)
  circle((c, c), radius: 0.09, fill: tinta, stroke: none)
})
