#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Reflectivity of a free electron gas with ħω_p = 15.2 eV and the damping
// ħ/τ = 0.086 eV that follows from σ = 3.6 × 10⁷ S/m, against photon energy.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (wp, g) = (15.2, 0.086)
  let (ex, ey) = (0.38, 4.2)
  let refl(w) = {
    let a = 1 - wp * wp / (w * w + g * g)
    let b = wp * wp * g / (w * (w * w + g * g))
    let m = calc.sqrt(a * a + b * b)
    let n = calc.sqrt(calc.max(0, (m + a) / 2))
    let q = calc.max(0, (m - a) / 2)
    (calc.pow(n - 1, 2) + q) / (calc.pow(n + 1, 2) + q)
  }
  let ws = range(0, 441).map(i => 0.05 + i * 0.05)
  rect((1.65 * ex, 0), (3.1 * ex, ey), fill: calido.transparentize(80%), stroke: none)
  content((2.4 * ex, 0.45 * ey), text(fill: calido)[luz\ visible], anchor: "west", padding: (left: 0.4))
  line((0, 0), (22 * ex + 0.6, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, ey + 0.6), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  for v in (0.5, 1) {
    line((0, v * ey), (-0.1, v * ey), stroke: 0.8pt + tinta)
    content((-0.2, v * ey), [#v], anchor: "east")
  }
  for v in (5, 10, 15, 20) {
    line((v * ex, 0), (v * ex, -0.1), stroke: 0.8pt + tinta)
    content((v * ex, -0.2), [#v], anchor: "north")
  }
  line(..ws.map(w => (w * ex, refl(w) * ey)), stroke: 1.6pt + acento)
  content((0.15, ey + 0.55), $R$, anchor: "west")
  content((11 * ex, -0.8), [$planck omega$ (eV)], anchor: "north")
  content((15.6 * ex, 0.8 * ey), $planck omega_p$, anchor: "west")
})
