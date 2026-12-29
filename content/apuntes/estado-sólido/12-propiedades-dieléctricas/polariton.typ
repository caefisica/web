#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Transverse modes of (8) for sodium chloride, k = (ω/c) √ε(ω) with ε_st = 5.9
// and ε_∞ = 2.25. Frequencies in units of ω_T and wavenumbers in ω_T/c.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (est, einf) = (5.9, 2.25)
  let wl = calc.sqrt(est / einf)
  let (ex, ey) = (1.15, 1.7)
  let kmax = 7
  let k(w) = w * calc.sqrt(einf * (wl * wl - w * w) / (1 - w * w))
  let abajo = range(0, 400).map(i => i / 400 * 0.9999).map(w => (k(w), w)).filter(p => p.at(0) <= kmax)
  let arriba = range(0, 300).map(i => wl + 0.00001 + 1.7 * i / 300).map(w => (k(w), w)).filter(p => p.at(1) <= 3.1)
  rect((0, ey), (kmax * ex, wl * ey), fill: tenue.transparentize(85%), stroke: none)
  line((0, 0), (kmax * ex + 0.6, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 3.2 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  line((0, wl * ey), (kmax * ex, wl * ey), stroke: 1.4pt + calido)
  line((0, 0), (3.1 * calc.sqrt(einf) * ex, 3.1 * ey), stroke: (paint: tenue, thickness: 0.8pt, dash: "dashed"))
  line((0, 0), (kmax * ex, kmax / calc.sqrt(est) * ey), stroke: (paint: tenue, thickness: 0.8pt, dash: "dashed"))
  line(..abajo.map(p => (p.at(0) * ex, p.at(1) * ey)), stroke: 1.8pt + acento)
  line(..arriba.map(p => (p.at(0) * ex, p.at(1) * ey)), stroke: 1.8pt + acento)
  content((-0.15, ey), $omega_T$, anchor: "east")
  content((-0.15, wl * ey), $omega_L$, anchor: "east")
  content((0.15, 3.2 * ey), $omega$, anchor: "west")
  content((kmax * ex + 0.7, 0), $k$, anchor: "west")
  content((3.1 * calc.sqrt(einf) * ex + 0.1, 3.1 * ey), text(fill: tenue)[$omega = c k \/ sqrt(epsilon_oo)$], anchor: "west")
  content((kmax * ex + 0.1, kmax / calc.sqrt(est) * ey), text(fill: tenue)[$omega = c k \/ sqrt(epsilon_"st")$], anchor: "west")
  content((kmax * ex + 0.1, wl * ey), text(fill: calido)[longitudinal], anchor: "west")
  content((kmax * ex + 0.1, ey), text(fill: acento)[transversal], anchor: "west")
})
