#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// A ring between two contacts, threaded by a magnetic flux, and its two paths.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (dentro, afuera, medio, ancho) = (1.2, 1.75, 1.475, 0.275)
  let relleno = acento.transparentize(80%)
  rect((-3.4, -ancho), (-afuera + 0.04, ancho), fill: relleno, stroke: none)
  rect((afuera - 0.04, -ancho), (3.4, ancho), fill: relleno, stroke: none)
  circle((0, 0), radius: medio, stroke: (paint: relleno, thickness: 0.55cm))
  for (desde, hasta) in ((160deg, 20deg), (200deg, 340deg)) {
    arc((medio * calc.cos(desde), medio * calc.sin(desde)), start: desde, stop: hasta, radius: medio, stroke: 1.4pt + acento, mark: (end: "stealth", fill: acento))
  }
  line((-3.2, 0), (-1.9, 0), stroke: 1.4pt + acento, mark: (end: "stealth", fill: acento))
  line((1.9, 0), (3.2, 0), stroke: 1.4pt + acento, mark: (end: "stealth", fill: acento))
  content((0, afuera + 0.1), [camino 1], anchor: "south")
  content((0, -afuera - 0.1), [camino 2], anchor: "north")
  circle((-0.35, 0), radius: 0.17, stroke: 1.1pt + calido)
  circle((-0.35, 0), radius: 0.05, fill: calido, stroke: none)
  content((-0.05, 0), text(fill: calido)[$Phi$], anchor: "west")
})
