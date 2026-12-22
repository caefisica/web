#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Oblique view: x to the right, y (E) up, z (B) towards the reader's left.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let largo = 9
  let onda = 4.2
  let proj(x, y, z) = (x - 0.5 * z, y - 0.42 * z)
  let fase(x) = calc.sin(2 * calc.pi * x / onda)
  let n = 90
  let puntos(f) = range(n + 1).map(i => f(largo * i / n))
  let e = puntos(x => proj(x, 1.5 * fase(x), 0))
  let b = puntos(x => proj(x, 0, 1.5 * fase(x)))

  line((-0.6, 0), (largo + 0.9, 0), stroke: 0.8pt + tenue, mark: (end: "stealth", fill: tenue))
  for i in range(1, 30) {
    let x = largo * i / 30
    line((x, 0), proj(x, 1.5 * fase(x), 0), stroke: 0.6pt + acento)
    line((x, 0), proj(x, 0, 1.5 * fase(x)), stroke: 0.6pt + calido)
  }
  line(..e, stroke: 1.3pt + acento)
  line(..b, stroke: 1.3pt + calido)

  content((onda / 4, 1.85), text(fill: acento)[$arrow(E)$])
  content((onda / 4 - 0.95, -0.95), text(fill: calido)[$arrow(B)$])
  content((largo + 1.15, 0), $x$)
})
