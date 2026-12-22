#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Stoner model for one free electron per atom. With m the relative excess of one
// spin, in units of E_F, the energy is
//   0.3 [(1+m)^(5/3) + (1−m)^(5/3) − 2] − x m² / 3,   x = I g̃(E_F).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let e(x, m) = 0.3 * (calc.pow(1 + m, 5 / 3) + calc.pow(1 - m, 5 / 3) - 2) - x * m * m / 3
  let (ex, ey) = (4, 55)
  line((-ex - 0.3, 0), (ex + 0.5, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, -2.6), (0, 2.7), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((ex + 0.55, 0), $m$, anchor: "west")
  content((0.15, 2.7), $Delta E \/ E_F$, anchor: "west")
  for m in (-1, -0.5, 0.5, 1) {
    line((m * ex, 0), (m * ex, -0.1), stroke: 0.8pt + tinta)
  }
  for v in (-0.04, -0.02, 0.02, 0.04) {
    line((0, v * ey), (-0.1, v * ey), stroke: 0.8pt + tinta)
    content((-0.18, v * ey), text(size: 9pt)[#v], anchor: "east")
  }
  content((-ex, 0.12), text(size: 10pt, $-1$), anchor: "south-east")
  content((ex, 0.12), text(size: 10pt, $1$), anchor: "south-west")
  for (x, color, lado) in ((0.95, tinta, 0), (1.12, calido, 0), (1.22, acento, 0)) {
    let puntos = range(0, 161).map(i => {
      let m = -1 + i / 80
      (m * ex, e(x, m) * ey)
    })
    line(..puntos, stroke: 1.6pt + color)
    content((ex + 0.15, e(x, 1.0) * ey), text(fill: color, $#x$), anchor: "west")
  }
  // Minimum of x = 1.12, by bisection on the derivative.
  let (a, b) = (0.3, 0.999)
  for _ in range(40) {
    let m = (a + b) / 2
    if 0.5 * (calc.pow(1 + m, 2 / 3) - calc.pow(1 - m, 2 / 3)) - 2 * 1.12 * m / 3 < 0 { a = m } else { b = m }
  }
  for s in (-1, 1) {
    circle((s * a * ex, e(1.12, a) * ey), radius: 0.09, fill: calido, stroke: none)
    circle((s * ex, e(1.22, 1.0) * ey), radius: 0.09, fill: acento, stroke: none)
  }
})
