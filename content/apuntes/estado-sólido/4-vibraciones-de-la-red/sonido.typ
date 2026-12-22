#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Sound speeds of copper for wave vectors in a cube face, in km/s. The elastic
// constants are in GPa (Ibach and Lüth, table 4.1) and the density in g/cm³.
// The in-plane pair are the roots of the 2 x 2 Christoffel matrix.
#cetz.canvas(length: 0.62cm, {
  import cetz.draw: *

  let (c11, c44, c12, densidad) = (168, 75.4, 121, 8.96)
  let rapidez(ang) = {
    let (c, s) = (calc.cos(ang), calc.sin(ang))
    let a = c11 * c * c + c44 * s * s
    let b = c11 * s * s + c44 * c * c
    let d = (c12 + c44) * c * s
    let raiz = calc.sqrt((a - b) * (a - b) / 4 + d * d)
    ((a + b) / 2 + raiz, (a + b) / 2 - raiz, c44).map(m => calc.sqrt(m / densidad))
  }

  for r in (2, 4) {
    circle((0, 0), radius: r, stroke: 0.4pt + tenue.transparentize(50%))
    content((r * calc.cos(-68deg), r * calc.sin(-68deg)), box(fill: fondo, inset: 1.5pt, text(fill: tenue)[#r]))
  }
  line((-5.6, 0), (5.6, 0), stroke: 0.4pt + tenue)
  line((0, -5.6), (0, 5.6), stroke: 0.4pt + tenue)
  line((0, 0), (4.1, 4.1), stroke: (paint: tenue, thickness: 0.4pt, dash: "dashed"))
  for (k, color) in ((0, tinta), (1, calido), (2, acento)) {
    line(..range(0, 361, step: 3).map(i => { let r = rapidez(i * 1deg).at(k); (r * calc.cos(i * 1deg), r * calc.sin(i * 1deg)) }), stroke: 1.5pt + color)
  }
  content((5.6, 0), $[100]$, anchor: "west", padding: 0.1)
  content((0, 5.6), $[010]$, anchor: "south", padding: 0.1)
  content((4.1, 4.1), $[110]$, anchor: "south-west", padding: 0.1)
})
