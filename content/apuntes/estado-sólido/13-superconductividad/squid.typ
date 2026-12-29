#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Largest current without voltage through two equal junctions in a ring,
// 2 I₀ |cos(πΦ/Φ₀)|.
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
  let (ex, ey) = (1.3, 3.4)
  line((-3 * ex, 0), (3.3 * ex, 0), stroke: 0.8pt + tinta, mark: eje)
  line((0, 0), (0, ey + 0.9), stroke: 0.8pt + tenue, mark: (end: "stealth", fill: tenue))
  marcas-x((-2, -1, 0, 1, 2), ex)
  line(
    ..range(0, 501).map(i => {
      let f = -2.5 + i / 100
      (f * ex, calc.abs(calc.cos(calc.pi * f)) * ey)
    }),
    stroke: 1.6pt + acento,
  )
  content((0.15, ey + 0.35), $2 I_0$, anchor: "west")
  content((0.25, -0.8), $Phi \/ Phi_0$, anchor: "north")
})
