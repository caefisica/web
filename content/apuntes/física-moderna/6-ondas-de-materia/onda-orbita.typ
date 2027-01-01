#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The standing wave closes on itself only when the circumference holds a
// whole number of wavelengths, n λ = 2π r. Drawn for n = 6.
#let radio = 2.1
#let amplitud = 0.36
#let vueltas = 6

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  circle((0, 0), radius: radio, stroke: (paint: tenue, thickness: 1pt, dash: "dashed"))

  let puntos = ()
  for i in range(0, 361) {
    let theta = i * 1deg
    let r = radio + amplitud * calc.sin(vueltas * theta)
    puntos.push((r * calc.cos(theta), r * calc.sin(theta)))
  }
  line(..puntos, close: true, stroke: 1.3pt + acento)

  let angulo = -60deg
  line((0, 0), (radio * calc.cos(angulo), radio * calc.sin(angulo)), stroke: 0.8pt + tenue)
  content(
    (0.5 * radio * calc.cos(angulo) - 0.12, 0.5 * radio * calc.sin(angulo) - 0.18),
    text(fill: tenue)[$r$],
  )

  circle((0, 0), radius: 0.07, fill: tinta, stroke: none)
})
