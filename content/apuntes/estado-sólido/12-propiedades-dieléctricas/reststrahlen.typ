#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Normal-incidence reflectivity of one resonance with the constants of sodium
// chloride (ε_st = 5.9, ε_∞ = 2.25), without damping and with γ = 0.05 ω_T.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (est, einf) = (5.9, 2.25)
  let (ex, ey) = (3.6, 4.2)
  let refl(w, g) = {
    let d = calc.pow(1 - w * w, 2) + g * g * w * w
    let a = einf + (est - einf) * (1 - w * w) / d
    let b = (est - einf) * g * w / d
    let m = calc.sqrt(a * a + b * b)
    let n = calc.sqrt(calc.max(0, (m + a) / 2))
    let q = calc.max(0, (m - a) / 2)
    (calc.pow(n - 1, 2) + q) / (calc.pow(n + 1, 2) + q)
  }
  let ws = range(0, 481).map(i => 0.0001 + i * 2.4 / 480)
  let wl = calc.sqrt(est / einf)
  line((0, 0), (2.4 * ex + 0.5, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, ey + 0.6), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  for v in (0.5, 1) {
    line((0, v * ey), (-0.1, v * ey), stroke: 0.8pt + tinta)
    content((-0.2, v * ey), [#v], anchor: "east")
  }
  for (w, t) in ((1, $omega_T$), (wl, $omega_L$)) {
    line((w * ex, 0), (w * ex, -0.1), stroke: 0.8pt + tinta)
    content((w * ex, -0.2), t, anchor: "north")
  }
  line(..ws.map(w => (w * ex, refl(w, 0) * ey)), stroke: (paint: tinta, thickness: 1.2pt, dash: "dashed"))
  line(..ws.map(w => (w * ex, refl(w, 0.05) * ey)), stroke: 1.6pt + acento)
  content((0.15, ey + 0.55), $R$, anchor: "west")
  content((2.4 * ex + 0.6, 0), $omega$, anchor: "west")
  content((1.68 * ex, 0.93 * ey), [sin amortiguamiento], anchor: "west")
  content((1.72 * ex, 0.62 * ey), text(fill: acento)[$gamma = 0.05 thin omega_T$], anchor: "west")
})
