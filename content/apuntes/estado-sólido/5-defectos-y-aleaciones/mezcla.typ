#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Free energy of mixing per atom over k T for three values of w / k T:
// g = (w / k T) x (1 - x) + x ln x + (1 - x) ln(1 - x).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ancho, alto) = (8, 5)
  let (abajo, arriba) = (-0.5, 0.15)
  let p(x, y) = (x * ancho, (y - abajo) / (arriba - abajo) * alto)
  let g(x, w) = if x <= 0 or x >= 1 { 0 } else { w * x * (1 - x) + x * calc.ln(x) + (1 - x) * calc.ln(1 - x) }

  for y in (-0.5, -0.4, -0.3, -0.2, -0.1, 0, 0.1) {
    line(p(0, y), p(1, y), stroke: 0.4pt + tenue.transparentize(60%))
    content(p(0, y), text(fill: tenue)[$#y$], anchor: "east", padding: 0.15)
  }
  for x in (0, 0.25, 0.5, 0.75, 1) {
    content(p(x, abajo), text(fill: tenue)[#x], anchor: "north", padding: 0.15)
  }
  content((ancho / 2, -0.8), [concentración $x$], anchor: "north")
  content((-1.25, alto / 2), angle: 90deg, $g_"mez" slash k_B T$)

  for (w, color) in ((1, tinta), (2, tenue), (3, acento)) {
    line(..range(101).map(i => { let x = i / 100; p(x, g(x, w)) }), stroke: 1.5pt + color)
    content(p(0.5, g(0.5, w)), text(fill: color)[$w = #if w > 1 { $#w$ } k_B T$], anchor: "south", padding: 0.13)
  }

  // The minima for w = 3 k T, by bisection of the slope on (0.01, 0.4).
  let (lo, hi) = (0.01, 0.4)
  for _ in range(40) {
    let m = (lo + hi) / 2
    if 3 * (1 - 2 * m) + calc.ln(m / (1 - m)) < 0 { lo = m } else { hi = m }
  }
  line(p(lo, g(lo, 3)), p(1 - lo, g(lo, 3)), stroke: (paint: calido, thickness: 1.3pt, dash: "dashed"))
  for (x, n, lado) in ((lo, $x'$, "south-west"), (1 - lo, $x''$, "south-east")) {
    circle(p(x, g(lo, 3)), radius: 0.08, fill: calido, stroke: none)
    content(p(x, g(lo, 3)), text(fill: calido)[#n], anchor: lado, padding: 0.12)
  }
})
