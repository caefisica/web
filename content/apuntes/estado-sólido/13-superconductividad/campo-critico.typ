#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// B_c(T) = B_c(0) [1 − (T/T_c)²] with the measured T_c and B_c(0).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let eje = (end: "stealth", fill: tinta)
  let marcas-x(vs, f, y0: 0) = for v in vs {
    line((v * f, y0), (v * f, y0 - 0.1), stroke: 0.8pt + tinta)
    content((v * f, y0 - 0.2), [#v], anchor: "north")
  }
  let marcas-y(vs, f) = for v in vs {
    line((0, v * f), (-0.1, v * f), stroke: 0.8pt + tinta)
    content((-0.2, v * f), [#v], anchor: "east")
  }
  let (ex, ey) = (1, 0.06)
  let curva(tc, b, c) = line(
    ..range(0, 101).map(i => (i / 100 * tc * ex, b * (1 - calc.pow(i / 100, 2)) * ey)),
    stroke: 1.6pt + c,
  )
  line((0, 0), (8.2, 0), stroke: 0.8pt + tinta, mark: eje)
  line((0, 0), (0, 5.6), stroke: 0.8pt + tinta, mark: eje)
  marcas-x((2, 4, 6), ex)
  marcas-y((20, 40, 60, 80), ey)
  curva(7.19, 80.3, acento)
  curva(3.72, 30.9, calido)
  curva(1.18, 10.5, tinta)
  content((5.2, 2.9), text(fill: acento)[plomo], anchor: "west")
  content((2.9, 1.05), text(fill: calido)[estaño], anchor: "west")
  content((1.05, 0.38), [aluminio], anchor: "west")
  content((4, -0.8), $T "(K)"$, anchor: "north")
  content((0.2, 5.5), $B_c "(mT)"$, anchor: "west")
})
