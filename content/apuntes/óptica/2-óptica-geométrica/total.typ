#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Three rays leave one point under water. Each meets the surface at its own
// angle, and Snell's law with n = 1.33 gives the angle in air.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let h = 2.6
  let n = 1.33
  let largo = 2.5
  let flecha(a, b, color) = line(a, b, stroke: 1.2pt + color, mark: (end: "stealth", fill: color))
  let normal(x) = line((x, -1), (x, 1), stroke: (paint: tenue, thickness: 0.6pt, dash: "dashed"))

  rect((-0.8, -h - 0.3), (8.3, 0), fill: acento.transparentize(90%), stroke: none)
  line((-0.8, 0), (8.3, 0), stroke: 1pt + tinta)
  content((-0.6, 0.35), [aire], anchor: "west")
  content((-0.6, -0.35), [agua], anchor: "west")

  let salida(ang) = h * calc.tan(ang)
  let x1 = salida(30deg)
  let x2 = salida(48.75deg)
  let x3 = salida(60deg)

  for x in (x1, x2, x3) { normal(x) }

  let fuera = calc.asin(n * calc.sin(30deg))
  flecha((0, -h), (x1, 0), acento)
  flecha((x1, 0), (x1 + largo * calc.sin(fuera), largo * calc.cos(fuera)), acento)
  flecha((0, -h), (x2, 0), tinta)
  flecha((x2, 0), (x2 + 1.4, 0.05), tinta)
  flecha((0, -h), (x3, 0), calido)
  flecha((x3, 0), (x3 + 3.2 * calc.sin(60deg), -3.2 * calc.cos(60deg)), calido)
  circle((0, -h), radius: 0.09, fill: tinta, stroke: none)

  content((x2 - 0.05, -1.25), $theta_c$)
})
