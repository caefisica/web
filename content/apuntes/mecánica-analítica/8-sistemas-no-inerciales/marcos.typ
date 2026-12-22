#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *
  let eje = (paint: tinta, thickness: 0.6pt)
  let punta = (end: "stealth", fill: tinta)
  let vec(c) = (stroke: (paint: c, thickness: 1.4pt), mark: (end: "stealth", fill: c))
  let marco(o, nombre) = group({
    translate(o)
    line((0, 0), (2, 0), stroke: eje, mark: punta)
    line((0, 0), (0, 2), stroke: eje, mark: punta)
    line((0, 0), (-1.1, -0.85), stroke: eje, mark: punta)
    content((-0.25, 1.9), nombre, anchor: "east")
  })
  marco((0, 0), $K$)
  marco((4.4, 0.9), $K'$)
  let q = (7.4, 3.2)
  line((0, 0), (4.4, 0.9), ..vec(tenue))
  line((0, 0), q, ..vec(acento))
  line((4.4, 0.9), q, ..vec(calido))
  circle(q, radius: 0.1, fill: tinta, stroke: none)
  content((2.9, 0.35), $arrow(R)$, anchor: "north")
  content((2.9, 1.4), $arrow(r)$, anchor: "south-east")
  content((6, 2), $arrow(r)'$, anchor: "north-west")
})
