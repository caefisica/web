#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // The image is centred on ox; (a, c) and (b, d) are the images of e1 and e2.
  let malla(ox, a, b, c, d, n1, n2, l1, l2) = {
    let p(x, y) = (ox + a * x + b * y, c * x + d * y)
    for i in range(-2, 3) {
      line(p(i, -2), p(i, 2), stroke: 0.6pt + tenue.transparentize(40%))
      line(p(-2, i), p(2, i), stroke: 0.6pt + tenue.transparentize(40%))
    }
    line(p(0, 0), p(1, 0), stroke: 1.6pt + acento, mark: (end: "stealth", fill: acento))
    line(p(0, 0), p(0, 1), stroke: 1.6pt + calido, mark: (end: "stealth", fill: calido))
    circle(p(0, 0), radius: 0.06, fill: tinta, stroke: none)
    content(l1, box(fill: fondo, inset: 1.5pt, text(fill: acento)[#n1]))
    content(l2, box(fill: fondo, inset: 1.5pt, text(fill: calido)[#n2]))
  }
  malla(0, 0.8, 0, 0, 0.8, $e_1$, $e_2$, (0.75, -0.32), (-0.35, 0.65))
  line((2.1, 0), (3.1, 0), stroke: 1pt + tinta, mark: (end: "stealth", fill: tinta))
  content((2.6, 0.3), $T$)
  malla(6.2, 1, 0.4, 0.3, 0.85, $T(e_1)$, $T(e_2)$, (7.35, -0.08), (5.95, 0.95))
})
