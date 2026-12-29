#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// ε of one resonance with the constants of sodium chloride: ε_st = 5.9,
// ε_∞ = 2.25, and a damping of 0.12 ω_T. Horizontal axis in units of ω_T.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (est, einf, g) = (5.9, 2.25, 0.12)
  let (ex, ey) = (3.6, 0.09)
  let den(w) = calc.pow(1 - w * w, 2) + g * g * w * w
  let e1(w) = einf + (est - einf) * (1 - w * w) / den(w)
  let e2(w) = (est - einf) * g * w / den(w)
  let ws = range(0, 301).map(i => i * 2.4 / 300)
  let wl = calc.sqrt(est / einf)
  line((0, 0), (2.4 * ex + 0.5, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, -14 * ey), (0, 35 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  for v in (-10, 10, 20, 30) {
    line((0, v * ey), (-0.1, v * ey), stroke: 0.8pt + tinta)
    content((-0.2, v * ey), $#v$, anchor: "east")
  }
  line((ex, -14 * ey), (ex, 33 * ey), stroke: (paint: tenue, thickness: 0.7pt, dash: "dotted"))
  line((wl * ex, -14 * ey), (wl * ex, 8 * ey), stroke: (paint: tenue, thickness: 0.7pt, dash: "dotted"))
  line(..ws.map(w => (w * ex, e2(w) * ey)), stroke: 1.6pt + calido)
  line(..ws.map(w => (w * ex, e1(w) * ey)), stroke: 1.6pt + acento)
  content((ex, -14 * ey - 0.15), $omega_T$, anchor: "north")
  content((wl * ex, -14 * ey - 0.15), $omega_L$, anchor: "north")
  content((2.4 * ex + 0.6, 0), $omega$, anchor: "west")
  content((1.13 * ex, 25 * ey), text(fill: calido)[$epsilon_2$], anchor: "west")
  content((0.78 * ex, 17 * ey), text(fill: acento)[$epsilon_1$], anchor: "east")
  content((0.15, est * ey + 0.12), $epsilon_"st"$, anchor: "south-west")
  content((2.4 * ex + 0.1, 3.2 * ey), $epsilon_oo$, anchor: "south-west")
})
