#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Free electrons in a field: each spin has g(E) ∝ √E, shifted by ∓ μ_B B. The
// shift is 0.12 E_F, enormous, so that it can be seen.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ex, ey, d) = (2.6, 3.6, 0.12)
  let rama(signo, base, tope) = range(0, 61).map(i => {
    let e = (tope - base) * calc.pow(i / 60, 2)
    (signo * calc.sqrt(e) * ex, (base + e) * ey)
  })
  for (signo, base, color) in ((-1, -d, acento), (1, d, calido)) {
    line(..rama(signo, base, 1), (0, ey), close: true, fill: color.transparentize(75%), stroke: none)
    line(..rama(signo, base, 1.35), stroke: 1.6pt + color)
  }
  // Electrons that would lie above E_F without a change of spin.
  line((0, ey), (-calc.sqrt(1 + d) * ex, ey), (-ex, (1 - d) * ey), (0, (1 - d) * ey), close: true, fill: acento.transparentize(45%), stroke: none)
  line((0, -d * ey - 0.3), (0, 1.5 * ey), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((0.15, 1.5 * ey), $E$, anchor: "west")
  line((-3.5, ey), (3.5, ey), stroke: (paint: tinta, thickness: 0.9pt, dash: "dashed"))
  content((3.6, ey), $E_F$, anchor: "west")
  for (y, x) in ((-d, 0.9), (d, 0.9)) {
    line((-0.1, y * ey), (x + 0.2, y * ey), stroke: 0.6pt + tenue)
  }
  line((0.9, -d * ey), (0.9, d * ey), stroke: 0.8pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta, scale: 0.7))
  content((1.2, 0), $2 mu_B B$, anchor: "west")
  content((-0.35, 1.42 * ey), text(fill: acento)[momento a favor], anchor: "south-east")
  content((0.65, 1.42 * ey), text(fill: calido)[momento en contra], anchor: "south-west")
  content((-2.5, 0), $g_arrow.t (E)$, anchor: "east")
  content((3.4, 0), $g_arrow.b (E)$)
})
