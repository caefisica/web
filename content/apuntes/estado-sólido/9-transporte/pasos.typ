#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Conductance of a channel of width a between two contacts, in units of
// 2e²/h. Channel n opens at k_F a = n pi. The narrowing is a smooth barrier,
// so channel n transmits 1 / (1 + exp((n - k_F a / pi) / s)).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (s, maximo, ex, ey) = (0.05, 5.4, 1.5, 0.85)
  let g(x) = range(1, 8).map(n => 1 / (1 + calc.exp((n - x) / s))).sum()
  for n in range(1, 6) {
    line((0, n * ey), (maximo * ex, n * ey), stroke: 0.4pt + tenue.transparentize(50%))
    line((0, n * ey), (-0.1, n * ey), stroke: 0.8pt + tinta)
    content((-0.2, n * ey), [#n], anchor: "east")
    line((n * ex, 0), (n * ex, -0.1), stroke: 0.8pt + tinta)
    content((n * ex, -0.2), [#n], anchor: "north")
  }
  line((0, 0), (maximo * ex, maximo * ey), stroke: (paint: tenue, thickness: 1pt, dash: "dashed"))
  line(..range(0, 271).map(i => { let x = maximo * i / 270; (x * ex, g(x) * ey) }), stroke: 1.5pt + acento)
  line((0, 0), (maximo * ex + 0.3, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 5.8 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((maximo * ex + 0.4, 0), $2a\/lambda_F$, anchor: "west")
  content((0.15, 5.8 * ey), $G\/G_0$, anchor: "west")
})
