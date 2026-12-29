#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// v² = (1 − ξ/√(ξ²+Δ²))/2 at T = 0 against the Fermi function of the normal
// metal at T_c, with Δ = 1.764 k_B T_c. Energies in units of Δ.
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
  let (ex, ey) = (0.8, 3.8)
  let xs = range(0, 201).map(i => -5 + i * 0.05)
  line((-5.2 * ex, 0), (5.7 * ex, 0), stroke: 0.8pt + tinta, mark: eje)
  line((0, 0), (0, ey + 0.8), stroke: 0.8pt + tenue, mark: (end: "stealth", fill: tenue))
  marcas-x((-4, -2, 0, 2, 4), ex)
  line(
    ..xs.map(x => (x * ex, ey / (calc.exp(1.764 * x) + 1))),
    stroke: (paint: calido, thickness: 1.6pt, dash: "dashed"),
  )
  line(..xs.map(x => (x * ex, (1 - x / calc.sqrt(x * x + 1)) / 2 * ey)), stroke: 1.6pt + acento)
  content((-5.2 * ex, ey), [1], anchor: "east")
  content((1.5 * ex, 0.3 * ey), text(fill: acento)[$v_k^2$ en $T = 0$], anchor: "west")
  content((-1.5 * ex, 0.62 * ey), text(fill: calido)[Fermi en $T_c$], anchor: "east")
  content((0.7, -0.8), $xi \/ Delta$, anchor: "north")
})
