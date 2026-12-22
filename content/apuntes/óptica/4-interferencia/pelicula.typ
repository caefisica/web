#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Snell's law with n = 1.33 and 40 degrees of incidence.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let t = 1.5
  let i = 40deg
  let r = calc.asin(calc.sin(i) / 1.33)
  let largo = 2.6
  let paso = 2 * t * calc.tan(r)
  let sube(x) = (x + largo * calc.sin(i), largo * calc.cos(i))
  let flecha(a, b, color) = line(a, b, stroke: 1.2pt + color, mark: (end: "stealth", fill: color))

  rect((-2.4, -t), (5, 0), fill: acento.transparentize(85%), stroke: none)
  line((-2.4, 0), (5, 0), stroke: 1pt + tinta)
  line((-2.4, -t), (5, -t), stroke: 1pt + tinta)

  flecha((-largo * calc.sin(i), largo * calc.cos(i)), (0, 0), tinta)
  flecha((0, 0), sube(0), acento)
  line((0, 0), (paso / 2, -t), (paso, 0), stroke: 1.2pt + calido)
  flecha((paso, 0), sube(paso), calido)

  line((4.6, -t), (4.6, 0), stroke: 0.8pt + tinta, mark: (start: "stealth", end: "stealth", fill: tinta))
  content((4.3, -t / 2), $t$)
  content((-1.9, -t / 2), $n$)
  content((1.35, 2.25), text(fill: acento)[1])
  content((paso + 2, 2.1), text(fill: calido)[2])
})
