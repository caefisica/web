#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Silicon junction with N_A = 3e16 and N_D = 1e16 cm⁻³ at 300 K, in the
// depletion approximation. The diffusion voltage is kT ln(N_A N_D / n_i²) =
// 0.743 V, so the layer is 0.358 µm wide. Lengths in µm, energies in eV.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let vd = 0.02585 * calc.ln(3e32 / 1e20)
  let w = calc.sqrt(2 * 11.7 * 8.854e-12 * vd / 1.602e-19 * (1 / 3e22 + 1 / 1e22)) * 1e6
  let (xp, xn) = (w / 4, 3 * w / 4)
  let caida(x) = if x < -xp { 0 } else if x < 0 { vd * 0.25 * calc.pow(1 + x / xp, 2) } else if x < xn {
    vd * (1 - 0.75 * calc.pow(1 - x / xn, 2))
  } else { vd }
  let (ex, ey, izq, der) = (11, 2.6, -0.32, 0.52)
  let borde(e) = range(0, 169).map(i => {
    let x = izq + (der - izq) * i / 168
    (x * ex, (e - caida(x)) * ey)
  })
  let suelo = -4.6
  for x in (-xp, 0, xn) {
    line((x * ex, suelo - 0.75), (x * ex, 1.12 * ey + 0.3), stroke: (paint: tenue, thickness: 0.6pt, dash: "dotted"))
  }
  line(..borde(1.12), stroke: 1.6pt + acento)
  line(..borde(0), stroke: 1.6pt + acento)
  let fermi = 0.02585 * calc.ln(1.83e19 / 3e16)
  line((izq * ex, fermi * ey), (der * ex, fermi * ey), stroke: (paint: tinta, thickness: 0.9pt, dash: "dashed"))
  content((izq * ex - 0.1, 1.12 * ey), $E_c$, anchor: "east")
  content((izq * ex - 0.1, -0.12), $E_v$, anchor: "east")
  content((izq * ex - 0.1, fermi * ey + 0.12), $E_F$, anchor: "east")
  line((der * ex - 0.6, 1.12 * ey), (der * ex - 0.6, (1.12 - vd) * ey), stroke: 0.8pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta, scale: 0.8))
  line((-xp * ex, 1.12 * ey), (der * ex - 0.3, 1.12 * ey), stroke: (paint: tenue, thickness: 0.6pt))
  content((der * ex - 0.7, (1.12 - vd / 2) * ey), $e V_D$, anchor: "east")
  content(((izq - xp) / 2 * ex, 1.12 * ey + 0.55), [lado $p$])
  content(((xn + der) / 2 * ex, 1.12 * ey + 0.55), [lado $n$])
  // Charge density: heights 3 to 1, so both areas are equal.
  rect((-xp * ex, suelo), (0, suelo - 0.9), fill: acento.transparentize(60%), stroke: 1pt + acento)
  rect((0, suelo), (xn * ex, suelo + 0.3), fill: calido.transparentize(60%), stroke: 1pt + calido)
  line((izq * ex, suelo), (der * ex + 0.3, suelo), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((izq * ex - 0.1, suelo), $rho$, anchor: "east")
  content((-xp * ex - 0.1, suelo - 0.55), text(fill: acento)[$-e N_A$], anchor: "east")
  content((xn * ex / 2, suelo + 0.4), text(fill: calido)[$+e N_D$], anchor: "south")
  content((der * ex + 0.35, suelo), $x$, anchor: "west")
  for (x, t) in ((-xp, $-x_p$), (xn, $x_n$)) {
    content((x * ex, suelo - 1.08), t, anchor: "north")
  }
})
