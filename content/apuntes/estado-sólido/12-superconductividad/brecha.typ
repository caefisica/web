#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Δ(T)/Δ(0): numerical solution of the weak-coupling gap equation, and the
// approximation 1.74 √(1 − T/T_c).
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
  let (ex, ey) = (7, 4.4)
  let datos = (
    (0, 1), (0.1, 1), (0.2, 0.9998), (0.3, 0.997), (0.35, 0.9926), (0.4, 0.985), (0.45, 0.9733),
    (0.5, 0.9568), (0.55, 0.935), (0.6, 0.9069), (0.65, 0.8719), (0.7, 0.8287), (0.75, 0.7759),
    (0.8, 0.711), (0.85, 0.6303), (0.9, 0.5263), (0.93, 0.4461), (0.96, 0.3416), (0.98, 0.2436),
    (0.99, 0.1729), (0.997, 0.095), (1, 0),
  )
  line((0, 0), (ex + 0.7, 0), stroke: 0.8pt + tinta, mark: eje)
  line((0, 0), (0, ey + 1.1), stroke: 0.8pt + tinta, mark: eje)
  marcas-x((0.2, 0.4, 0.6, 0.8, 1), ex)
  marcas-y((0.5, 1), ey)
  line(
    ..range(0, 61).map(i => {
      let u = i / 60 * 0.62
      ((1 - u * u) * ex, 1.74 * u * ey)
    }),
    stroke: (paint: calido, thickness: 1.2pt, dash: "dashed"),
  )
  line(..datos.map(((t, d)) => (t * ex, d * ey)), stroke: 1.6pt + acento)
  content((0.3 * ex, 0.9 * ey), text(fill: acento)[BCS], anchor: "north")
  content((0.7 * ex, 1.03 * ey), text(fill: calido)[$1.74 sqrt(1 - T \/ T_c)$], anchor: "west")
  content((ex / 2, -0.8), $T \/ T_c$, anchor: "north")
  content((0.2, ey + 1), $Delta(T) \/ Delta(0)$, anchor: "west")
})
