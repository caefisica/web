#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Electronic specific heat over γT_c. The superconducting curve is T dS/dT with
// the BCS entropy and the gap Δ(T) of the gap equation, integrated numerically.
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
  let (ex, ey) = (5, 1.9)
  let bcs = (
    (0, 0), (0.1, 0), (0.15, 0), (0.2, 0.006), (0.25, 0.027), (0.3, 0.071), (0.35, 0.139),
    (0.4, 0.231), (0.45, 0.343), (0.5, 0.473), (0.55, 0.619), (0.6, 0.779), (0.65, 0.952),
    (0.7, 1.135), (0.75, 1.329), (0.8, 1.532), (0.85, 1.744), (0.9, 1.964), (0.95, 2.191),
    (1, 2.426),
  )
  line((0, 0), (1.5 * ex, 0), stroke: 0.8pt + tinta, mark: eje)
  line((0, 0), (0, 2.8 * ey), stroke: 0.8pt + tinta, mark: eje)
  marcas-x((0.5, 1), ex)
  marcas-y((1, 2), ey)
  line((0, 0), (ex, ey), stroke: (paint: calido, thickness: 1.6pt, dash: "dashed"))
  line((ex, ey), (1.35 * ex, 1.35 * ey), stroke: 1.6pt + calido)
  line(..bcs.map(((t, c)) => (t * ex, c * ey)), (ex, ey), stroke: 1.6pt + acento)
  content((0.78 * ex, 1.75 * ey), text(fill: acento)[superconductor], anchor: "east")
  content((1.12 * ex, 1.02 * ey), text(fill: calido)[normal], anchor: "west")
  content((0.7 * ex, -0.8), $T \/ T_c$, anchor: "north")
  content((0.2, 2.75 * ey), $C \/ gamma T_c$, anchor: "west")
})
