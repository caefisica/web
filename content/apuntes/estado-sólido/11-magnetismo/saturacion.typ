#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Moment per ion of free spins, 2 J B_J(x), with x = 2 J μ_B B / kT and the
// Brillouin function of J = 3/2, 5/2 and 7/2. μ_B / k = 0.6717 K/T.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let coth(x) = 1 / calc.tanh(x)
  let momento(j, q) = {
    let x = 2 * j * 0.6717 * q
    let a = (2 * j + 1) / (2 * j)
    let b = 1 / (2 * j)
    2 * j * (a * coth(a * x) - b * coth(b * x))
  }
  let (ex, ey) = (2.2, 0.72)
  for q in range(0, 5) {
    line((q * ex, 0), (q * ex, -0.1), stroke: 0.8pt + tinta)
    content((q * ex, -0.2), [#q], anchor: "north")
  }
  for m in range(0, 8) {
    line((0, m * ey), (-0.1, m * ey), stroke: 0.8pt + tinta)
    content((-0.2, m * ey), [#m], anchor: "east")
  }
  line((0, 0), (4.3 * ex, 0), stroke: 0.8pt + tinta)
  line((0, 0), (0, 7.4 * ey), stroke: 0.8pt + tinta)
  for (j, color, ion) in ((1.5, tinta, $"Cr"^(3+)$), (2.5, calido, $"Fe"^(3+)$), (3.5, acento, $"Gd"^(3+)$)) {
    line((0, 2 * j * ey), (4.2 * ex, 2 * j * ey), stroke: (paint: tenue, thickness: 0.6pt, dash: "dotted"))
    line((0, 0), ..range(1, 141).map(i => {
      let q = 4.2 * i / 140
      (q * ex, momento(j, q) * ey)
    }), stroke: 1.6pt + color)
    content((4.3 * ex, 2 * j * ey - 0.08), text(fill: color, ion), anchor: "west")
  }
  // Curie's law for gadolinium: g² μ_B J (J + 1) B / 3kT.
  let curie = 4 * 3.5 * 4.5 / 3 * 0.6717
  line((0, 0), (7.2 / curie * ex, 7.2 * ey), stroke: (paint: tenue, thickness: 1pt, dash: "dashed"))
  content((2.1 * ex, -0.75), $B\/T " (T/K)"$, anchor: "north")
  content((-0.75, 3.6 * ey), angle: 90deg, $"momento por ion " (mu_B)$, anchor: "south")
})
