#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// A thermocouple: two wires of B go from a voltmeter at T0 to junctions at T1
// and T2 joined by a wire of A.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (x1, x2, alto) = (-3, 3, 2.4)
  line((-0.75, 0), (x1, 0), (x1, alto), stroke: 1.6pt + calido)
  line((0.75, 0), (x2, 0), (x2, alto), stroke: 1.6pt + calido)
  line((x1, alto), (x2, alto), stroke: 1.6pt + acento)
  content((0, alto + 0.12), text(fill: acento)[metal A], anchor: "south")
  content((-1.9, 0.12), text(fill: calido)[metal B], anchor: "south")
  content((1.9, 0.12), text(fill: calido)[metal B], anchor: "south")
  circle((x1, alto), radius: 0.11, fill: tinta, stroke: none)
  circle((x2, alto), radius: 0.11, fill: tinta, stroke: none)
  content((x1 - 0.2, alto), $T_1$, anchor: "east")
  content((x2 + 0.2, alto), $T_2$, anchor: "west")
  circle((0, 0), radius: 0.5, stroke: 1pt + tinta)
  content((0, 0), $U$)
  circle((-0.62, 0), radius: 0.12, fill: fondo, stroke: 1pt + tinta)
  circle((0.62, 0), radius: 0.12, fill: fondo, stroke: 1pt + tinta)
  content((0, -0.62), $T_0$, anchor: "north")
})
