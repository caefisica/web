#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Levels of a particle in a box of sides a and b with a fixed area. With
// r = b / a and energies in units of h^2 / (8 m a b), E = r n1^2 + n2^2 / r.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ancho, alto) = (7.5, 6.5)
  let (rmax, emax) = (1.5, 15)
  let p(r, e) = ((r - 1) / (rmax - 1) * ancho, e / emax * alto)
  let e(n1, n2, r) = r * n1 * n1 + n2 * n2 / r

  for y in (0, 5, 10, 15) {
    line(p(1, y), p(rmax, y), stroke: 0.4pt + tenue.transparentize(60%))
    content(p(1, y), text(fill: tenue)[#y], anchor: "east", padding: 0.15)
  }
  for r in (1, 1.1, 1.2, 1.3, 1.4, 1.5) {
    content(p(r, 0), text(fill: tenue)[#r], anchor: "north", padding: 0.15)
  }
  content((ancho / 2, -0.75), [$b slash a$], anchor: "north")
  content((-0.95, alto / 2), angle: 90deg, [energía])

  // `sube` moves a label off its neighbour.
  for ((n1, n2), color, sube) in (
    ((1, 1), tinta, 0), ((1, 2), acento, 0), ((2, 1), acento, -0.2),
    ((2, 2), tinta, 0.2), ((1, 3), calido, 0), ((3, 1), calido, 0),
  ) {
    line(..range(26).map(i => { let r = 1 + i * 0.02; p(r, e(n1, n2, r)) }), stroke: 1.4pt + color)
    content(p(rmax, e(n1, n2, rmax) + sube), text(fill: color)[$(#n1, #n2)$], anchor: "west", padding: 0.15)
  }
})
