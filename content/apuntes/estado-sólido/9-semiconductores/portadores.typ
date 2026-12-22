#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Electrons in silicon with donors of 45 meV. For each temperature, bisection
// solves n = n_i²/n + N_D / (1 + 2 n exp(E_d/kT) / N_c), with a gap of 1.12 eV
// and band masses of 1.18 and 0.81. Densities in cm⁻³.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let k = 8.617e-5
  let bordes(t) = {
    let base = 2.509e19 * calc.pow(t / 300, 1.5)
    (base * calc.pow(1.18, 1.5), base * calc.pow(0.81, 1.5))
  }
  let ni(t) = {
    let (nc, nv) = bordes(t)
    calc.sqrt(nc * nv) * calc.exp(-1.12 / (2 * k * t))
  }
  let n(t, nd) = {
    let (nc, nv) = bordes(t)
    let i2 = calc.pow(ni(t), 2)
    let f = 2 / nc * calc.exp(0.045 / (k * t))
    let (a, b) = (8.0, 19.0)
    for _ in range(40) {
      let m = (a + b) / 2
      let c = calc.pow(10.0, m)
      if c - i2 / c - nd / (1 + f * c) > 0 { b = m } else { a = m }
    }
    (a + b) / 2
  }
  let (ex, ey, bajo, alto) = (0.36, 0.95, 12, 18)
  let x(t) = 1000 / t * ex
  let marco = (25 * ex, (alto - bajo) * ey)
  for d in range(bajo, alto + 1) {
    line((0, (d - bajo) * ey), (-0.1, (d - bajo) * ey), stroke: 0.8pt + tinta)
    content((-0.2, (d - bajo) * ey), $10^#d$, anchor: "east")
  }
  for q in (5, 10, 15, 20, 25) {
    line((q * ex, 0), (q * ex, -0.1), stroke: 0.8pt + tinta)
    content((q * ex, -0.2), [#q], anchor: "north")
  }
  for t in (300, 100, 50) {
    line((x(t), marco.at(1)), (x(t), marco.at(1) + 0.1), stroke: 0.8pt + tenue)
    content((x(t), marco.at(1) + 0.2), text(fill: tenue, size: 10pt)[#t K], anchor: "south")
  }
  rect((0, 0), marco, stroke: 0.8pt + tinta)
  for (nd, color) in ((1e16, acento), (1e14, calido)) {
    let puntos = range(0, 201).map(i => {
      let q = 0.95 + 24.05 * i / 200
      (q * ex, (n(1000 / q, nd) - bajo) * ey)
    }).filter(p => p.at(1) >= 0 and p.at(1) <= marco.at(1))
    line(..puntos, stroke: 1.6pt + color)
  }
  let intrinseco = range(0, 81).map(i => {
    let q = 0.8 + 2.2 * i / 80
    (q * ex, (calc.log(ni(1000 / q)) - bajo) * ey)
  }).filter(p => p.at(1) >= 0 and p.at(1) <= marco.at(1))
  line(..intrinseco, stroke: (paint: tenue, thickness: 1.1pt, dash: "dashed"))
  content((9.5 * ex, (16.12 - bajo) * ey), text(fill: acento)[$N_D = 10^16$], anchor: "south")
  content((9.5 * ex, (14.12 - bajo) * ey), text(fill: calido)[$N_D = 10^14$], anchor: "south")
  content((2.7 * ex, (12.5 - bajo) * ey), text(fill: tenue)[$n_i$], anchor: "west")
  content((marco.at(0) / 2, -0.85), $1000\/T " (1/K)"$, anchor: "north")
  content((-1.2, marco.at(1) / 2), angle: 90deg, $n " (cm"^(-3)")"$, anchor: "south")
})
