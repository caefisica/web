#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  line((0, 0), (3.4, 0), stroke: eje, mark: punta)
  line((0, 0), (0, 3.2), stroke: eje, mark: punta)
  content((3.5, 0), $x$, anchor: "west")
  content((0, 3.3), $y$, anchor: "south")
  content((0.9, 2.4), $K$)
  line((5, 0.8), (12.4, 0.8), stroke: eje, mark: punta)
  line((5, 0.8), (5, 4), stroke: eje, mark: punta)
  content((12.5, 0.8), $x'$, anchor: "west")
  content((5, 4.1), $y'$, anchor: "south")
  content((5.9, 3.2), $K'$)
  line((7.2, 3.2), (8.8, 3.2), ..vec(acento))
  content((8.9, 3.2), $V$, anchor: "west")
  for (x, t) in ((6.2, $B$), (8.6, $A$), (11, $C$)) {
    circle((x, 0.8), radius: 0.09, fill: tinta, stroke: none)
    content((x, 0.5), t, anchor: "north")
  }
  line((8.4, 1.2), (6.7, 1.2), ..vec(calido))
  line((8.8, 1.2), (10.5, 1.2), ..vec(calido))
})
