#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Raman spectrum of silicon at 300 K with 532 nm light. Two Lorentzian lines
// at 521 cm⁻¹ from the laser, drawn wider than the real ones. The anti-Stokes
// height is (nu_a / nu_s)^4 exp(-h nu / k T) of the Stokes height.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ancho, alto) = (8, 4.2)
  let p(x, y) = ((x + 700) / 1400 * ancho, y * alto)
  let laser = 1e7 / 532
  let anti = calc.pow((laser + 521) / (laser - 521), 4) * calc.exp(-1.4388 * 521 / 300)
  let linea(x, c) = 1 / (1 + calc.pow((x - c) / 9, 2))

  line(p(-700, 0), p(700, 0), stroke: 0.5pt + tenue)
  for x in (-600, -300, 0, 300, 600) {
    line(p(x, 0), p(x, -0.02), stroke: 0.5pt + tenue)
    content(p(x, -0.02), text(fill: tenue)[$#x$], anchor: "north", padding: 0.1)
  }
  content((ancho / 2, -0.75), [cambio de frecuencia de la luz (cm#super[−1])], anchor: "north")
  content((-0.4, alto / 2), angle: 90deg, [intensidad])
  line(..range(-700, 701, step: 3).map(x => p(x, 0.85 * (linea(x, -521) + anti * linea(x, 521)))), stroke: 1.5pt + acento)
  line(p(0, 0), p(0, 1), stroke: (paint: calido, thickness: 1.5pt, dash: "dashed"))
  content(p(0, 1), text(fill: calido)[láser], anchor: "west", padding: 0.12)
  content(p(-521, 0.85), text(fill: acento)[Stokes], anchor: "south", padding: 0.1)
  content(p(521, 0.1), text(fill: acento)[anti-Stokes], anchor: "south", padding: 0.12)
})
