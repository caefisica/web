#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Ewald's construction in a square reciprocal lattice of side 1. The centre is
// chosen on the bisector of G, so the circle passes through the origin and G.
#cetz.canvas(length: 0.95cm, {
  import cetz.draw: *

  let g = (-1, 3)
  let largo = calc.sqrt(10)
  let centro = (g.at(0) / 2 - 2 * g.at(1) / largo, g.at(1) / 2 + 2 * g.at(0) / largo)
  let radio = calc.sqrt(centro.at(0) * centro.at(0) + centro.at(1) * centro.at(1))
  let flecha(a, b, color) = line(a, b, stroke: 1.5pt + color, mark: (end: "stealth", fill: color))

  circle(centro, radius: radio, stroke: 1.2pt + tenue)
  for x in range(-5, 2) {
    for y in range(-2, 5) { circle((x, y), radius: 0.06, fill: tinta, stroke: none) }
  }
  flecha(centro, (0, 0), tinta)
  flecha(centro, g, acento)
  flecha((0, 0), g, calido)
  circle(centro, radius: 0.07, fill: tenue, stroke: none)

  content((centro.at(0) / 2, centro.at(1) / 2), $bold(k)$, anchor: "north-east", padding: 0.12)
  content(((centro.at(0) + g.at(0)) / 2, (centro.at(1) + g.at(1)) / 2), text(fill: acento)[$bold(k)'$], anchor: "south-east", padding: 0.12)
  content((g.at(0) / 2, g.at(1) / 2), text(fill: calido)[$bold(G)$], anchor: "west", padding: 0.16)
  content((0, 0), $0$, anchor: "north-west", padding: 0.12)
})
