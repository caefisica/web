#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Vortices on a triangular lattice seen along the field. Each core is a disc and
// each arrow the current around it.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let a = 2.4
  let h = a * calc.sqrt(3) / 2
  let v(i, j) = ((i + calc.rem(j, 2) / 2) * a, j * h)
  line(v(1, 0), v(2, 0), v(1, 1), close: true, stroke: (paint: tenue, thickness: 0.8pt, dash: "dashed"))
  for j in range(3) {
    for i in range(if calc.odd(j) { 2 } else { 3 }) {
      let (x, y) = v(i, j)
      circle((x, y), radius: 0.24, fill: calido, stroke: none)
      for (r, w) in ((0.5, 1.6pt), (0.8, 0.9pt)) {
        arc(
          (x + r, y),
          start: 0deg,
          stop: 330deg,
          radius: r,
          stroke: w + acento,
          mark: (end: "stealth", fill: acento, scale: 0.7),
        )
      }
    }
  }
  line((a, -1.1), (2 * a, -1.1), stroke: 0.8pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta, scale: 0.7))
  content((1.5 * a, -1.25), $a$, anchor: "north")
})
