#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// −μ₀M against the applied field, in units of B_c. Schematic type II curve with
// B_c1 = 0.5 and B_c2 = 2.5; its shape is chosen so both areas are equal.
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
  let (ex, ey) = (2.7, 4)
  let (b1, b2) = (0.5, 2.5)
  line((0, 0), (2.85 * ex, 0), stroke: 0.8pt + tinta, mark: eje)
  line((0, 0), (0, 1.2 * ey), stroke: 0.8pt + tinta, mark: eje)
  line((0, 0), (ex, ey), (ex, 0), stroke: 1.6pt + calido)
  line(
    (0, 0),
    ..range(0, 101).map(i => {
      let s = calc.pow(i / 100, 2)
      ((b1 + s * (b2 - b1)) * ex, b1 * (0.25 * (1 - s) + 0.75 * (1 - i / 100)) * ey)
    }),
    stroke: 1.6pt + acento,
  )
  line((b1 * ex, 0), (b1 * ex, b1 * ey), stroke: (paint: tenue, thickness: 0.8pt, dash: "dotted"))
  content((b1 * ex, -0.15), $B_(c 1)$, anchor: "north")
  content((ex, -0.15), $B_c$, anchor: "north")
  content((b2 * ex, -0.15), $B_(c 2)$, anchor: "north")
  content((1.05 * ex, 0.8 * ey), text(fill: calido)[tipo I], anchor: "west")
  content((1.35 * ex, 0.25 * ey), text(fill: acento)[tipo II], anchor: "west")
  content((1.5 * ex, -0.8), [campo aplicado], anchor: "north")
  content((0.2, 1.17 * ey), $-mu_0 M$, anchor: "west")
})
