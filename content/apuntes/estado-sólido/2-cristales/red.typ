#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// A triangular lattice of side a: its points are i a1 + j a2.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let a = 1.5
  let alto = a * calc.sqrt(3) / 2
  let punto(i, j) = (a * (i + j / 2), alto * j)

  // The primitive cell of a1 and a2.
  line(punto(0, 1), punto(1, 1), punto(1, 2), punto(0, 2), close: true, fill: acento.transparentize(80%), stroke: 0.8pt + acento)

  // The Wigner-Seitz cell: a hexagon whose sides are a/2 away from its point.
  let (cx, cy) = punto(4, 1)
  let r = a / calc.sqrt(3)
  let vertices = range(6).map(n => (cx + r * calc.cos(30deg + n * 60deg), cy + r * calc.sin(30deg + n * 60deg)))
  line(..vertices, close: true, fill: calido.transparentize(80%), stroke: 0.8pt + calido)

  for j in range(4) {
    for i in range(7) {
      let (x, y) = punto(i - calc.floor(j / 2), j)
      circle((x, y), radius: 0.07, fill: tinta, stroke: none)
    }
  }

  line(punto(0, 1), punto(1, 1), stroke: 1.2pt + acento, mark: (end: "stealth", fill: acento))
  line(punto(0, 1), punto(0, 2), stroke: 1.2pt + acento, mark: (end: "stealth", fill: acento))
  let (x1, y1) = punto(0.5, 1)
  content((x1, y1 - 0.12), text(fill: acento)[$bold(a)_1$], anchor: "north")
  let (x2, y2) = punto(0, 1.5)
  content((x2 - 0.12, y2), text(fill: acento)[$bold(a)_2$], anchor: "east")
})
