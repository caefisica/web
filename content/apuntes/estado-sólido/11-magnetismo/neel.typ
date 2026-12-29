#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Two sublattices of spin 1/2 in mean field, in units of C / T_N, with t = T/T_N:
//   above: 1/(t+1);  parallel: 1/(t cosh²(m/t) + 1);  perpendicular: 1/2.
// m solves m = tanh(m/t).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ex, ey) = (3.4, 7.5)
  line((0, 0), (2.7 * ex, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 0.62 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((ex, 0), (ex, 0.5 * ey), stroke: (paint: tenue, thickness: 0.7pt, dash: "dotted"))
  let paralela = range(1, 161).map(i => {
    let m = 1 - calc.pow(10, -i / 20)
    let t = 2 * m / calc.ln((1 + m) / (1 - m))
    (t * ex, ey / (t * calc.pow(calc.cosh(m / t), 2) + 1))
  })
  line((ex, ey / 2), ..paralela, (0, 0), stroke: 1.6pt + acento)
  line((0, ey / 2), (ex, ey / 2), stroke: 1.6pt + calido)
  line(..range(0, 81).map(i => {
    let t = 1 + 1.6 * i / 80
    (t * ex, ey / (t + 1))
  }), stroke: 1.6pt + tinta)
  content((0.42 * ex, 0.52 * ey), text(fill: calido, $chi_perp$), anchor: "south")
  content((0.62 * ex, 0.2 * ey), text(fill: acento, $chi_parallel$), anchor: "west")
  content((1.95 * ex, 0.36 * ey), $chi = C\/(T + T_N)$, anchor: "south-west")
  for (t, n) in ((1, $T_N$), (2, $2 T_N$)) {
    line((t * ex, 0), (t * ex, -0.1), stroke: 0.8pt + tinta)
    content((t * ex, -0.2), n, anchor: "north")
  }
  content((2.75 * ex, 0), $T$, anchor: "west")
  content((0.15, 0.62 * ey), $chi$, anchor: "west")
  // The order below T_N: every neighbour points the other way.
  for i in range(0, 4) {
    for j in range(0, 3) {
      let (x, y) = (1.65 * ex + i * 0.75, 0.53 * ey + j * 0.75)
      let s = if calc.rem(i + j, 2) == 0 { 1 } else { -1 }
      line((x, y - s * 0.24), (x, y + s * 0.24), stroke: 1.2pt + if s > 0 { acento } else { calido }, mark: (end: "stealth", fill: if s > 0 { acento } else { calido }, scale: 0.8))
    }
  }
})
