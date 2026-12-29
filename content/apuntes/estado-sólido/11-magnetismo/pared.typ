#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// A 180° wall. The angle with the easy axis is 2 atan(exp(x/L)), so the components
// of the magnetization are −tanh(x/L) and 1/cosh(x/L). The arrows show the
// direction, seen along x.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ex, ey) = (1.0, 1.5)
  let curva(f) = range(0, 121).map(i => {
    let x = -5 + 10 * i / 120
    (x * ex, f(x) * ey)
  })
  line((-5.2, 0), (5.5, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((5.55, 0), $x\/L$, anchor: "west")
  for v in (-1, 1) {
    line((-5.2, v * ey), (5.2, v * ey), stroke: (paint: tenue, thickness: 0.6pt, dash: "dotted"))
    content((-5.35, v * ey), if v > 0 { $1$ } else { $-1$ }, anchor: "east")
  }
  for x in (-4, -2, 2, 4) {
    line((x * ex, 0), (x * ex, -0.1), stroke: 0.8pt + tinta)
    content((x * ex, -0.18), text(size: 10pt, $#x$), anchor: "north")
  }
  line(..curva(x => -calc.tanh(x)), stroke: 1.6pt + acento)
  line(..curva(x => 1 / calc.cosh(x)), stroke: 1.6pt + calido)
  content((-3.4, 1.05 * ey), text(fill: acento, $M_parallel \/ M$), anchor: "south")
  content((1.35, 0.62 * ey), text(fill: calido, $M_perp \/ M$), anchor: "west")
  for i in range(0, 15) {
    let x = -4.9 + 0.7 * i
    let (c, s) = (-calc.tanh(x), 1 / calc.cosh(x))
    let y = 2.9
    line((x - 0.42 * s, y - 0.42 * c), (x + 0.42 * s, y + 0.42 * c), stroke: 1.3pt + tinta, mark: (end: "stealth", fill: tinta, scale: 0.8))
  }
})
