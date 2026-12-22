#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Densities of the two standing waves at k = pi / a, with an ion at each x = n a.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let a = 2.2
  let onda(f) = range(121).map(i => {
    let x = i / 120 * 3 - 0.5
    (x * a, 1.3 * f(x * 180deg))
  })
  line((-0.6 * a, 0), (2.7 * a, 0), stroke: 0.8pt + tinta, mark: (end: "stealth", fill: tinta))
  content((2.75 * a, 0), $x$, anchor: "west")
  line(..onda(t => calc.pow(calc.cos(t), 2)), stroke: 1.4pt + acento)
  line(..onda(t => calc.pow(calc.sin(t), 2)), stroke: 1.4pt + calido)
  for n in range(3) { circle((n * a, 0), radius: 0.13, fill: tinta, stroke: none) }
  content((0, 1.4), text(fill: acento)[$|psi_-|^2$], anchor: "south")
  content((0.5 * a, 1.4), text(fill: calido)[$|psi_+|^2$], anchor: "south")
  line((a, -0.35), (2 * a, -0.35), stroke: 0.8pt + tenue, mark: (start: "stealth", end: "stealth", fill: tenue, scale: 0.6))
  content((1.5 * a, -0.42), text(fill: tenue)[$a$], anchor: "north")
})
