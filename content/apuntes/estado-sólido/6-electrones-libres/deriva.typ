#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Both paths have the same free flights. The field, toward the left, adds the
// same shift to the right in each flight.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let vuelos = (
    (1.1, 0.9), (-0.7, 0.8), (0.9, -1.3), (0.5, 1.2), (-1.2, -0.3),
    (0.4, -1.2), (1.0, 0.7), (-0.6, 0.9), (0.3, -1.0),
  )
  let camino(deriva) = {
    let puntos = ((0, 0),)
    for (dx, dy) in vuelos {
      let (x, y) = puntos.last()
      puntos.push((x + dx + deriva, y + dy))
    }
    puntos
  }
  let dibuja(puntos, color, trazo) = {
    line(..puntos, stroke: (paint: color, thickness: 1pt, dash: trazo))
    for p in puntos.slice(1, -1) { circle(p, radius: 0.06, fill: color, stroke: none) }
    circle(puntos.last(), radius: 0.12, fill: color, stroke: none)
  }

  dibuja(camino(0), tenue, "dashed")
  dibuja(camino(0.45), acento, "solid")
  circle((0, 0), radius: 0.1, fill: fondo, stroke: tinta)

  let (x1, y1) = camino(0.45).last()
  content((0.4, 1.95), text(fill: tenue)[sin campo], anchor: "south")
  content((x1 + 0.2, y1), text(fill: acento)[con campo], anchor: "west")

  line((6.6, 2.4), (5.2, 2.4), stroke: (paint: calido, thickness: 1.2pt), mark: (end: "stealth", fill: calido))
  content((5.9, 2.55), text(fill: calido)[$bold(E)$], anchor: "south")
})
