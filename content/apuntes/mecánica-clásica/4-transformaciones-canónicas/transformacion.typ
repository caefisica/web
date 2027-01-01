#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The orbit of the harmonic oscillator in the two representations of the
// canonical transformation of the chapter: an ellipse in (q, p) and a
// horizontal line in (Q, P).
#let semiq = 1.05
#let semip = 1.4
#let origen-izq = (2.3, 1.5)
#let origen-der = (8.6, 0.9)
#let nivel-p = 1.05

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Left panel: the ellipse in (q, p).
  line((0.7, 1.5), (3.9, 1.5), stroke: 0.7pt + tinta, mark: (end: ">"))
  line((2.3, 0.0), (2.3, 3.1), stroke: 0.7pt + tinta, mark: (end: ">"))
  content((4.05, 1.32), text(fill: tinta)[$q$])
  content((2.05, 3.22), text(fill: tinta)[$p$])

  let puntos = ()
  for i in range(0, 121) {
    let theta = i * 3deg
    puntos.push((
      origen-izq.at(0) + semiq * calc.sin(theta),
      origen-izq.at(1) + semip * calc.cos(theta),
    ))
  }
  line(..puntos, close: true, stroke: 1.2pt + acento)

  // The sense of circulation: at the top the motion goes to the right.
  line(
    (origen-izq.at(0) - 0.3, origen-izq.at(1) + semip - 0.09),
    (origen-izq.at(0) + 0.3, origen-izq.at(1) + semip - 0.09),
    stroke: 1.1pt + acento,
    mark: (end: ">"),
  )

  // Right panel: the horizontal line in (Q, P).
  line((6.5, 0.9), (11.3, 0.9), stroke: 0.7pt + tinta, mark: (end: ">"))
  line((6.9, 0.35), (6.9, 2.6), stroke: 0.7pt + tinta, mark: (end: ">"))
  content((11.45, 0.72), text(fill: tinta)[$Q$])
  content((6.65, 2.72), text(fill: tinta)[$P$])

  line(
    (6.9, 0.9 + nivel-p),
    (11.0, 0.9 + nivel-p),
    stroke: 1.2pt + calido,
    mark: (end: ">"),
  )
  content((8.3, 0.9 + nivel-p + 0.32), text(fill: calido)[$P = "const"$])

  // The labels of the two panels.
  content((2.3, -0.55), text(fill: tenue)[la elipse de $(q, p)$])
  content((9.0, -0.55), text(fill: tenue)[la recta de $(Q, P)$])
})
