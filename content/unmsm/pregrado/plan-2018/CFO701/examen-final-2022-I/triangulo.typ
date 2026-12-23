#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let h = 1.8 * calc.sqrt(3) / 2
  line((0, -2.4), (0, 2.4), stroke: (paint: tinta, thickness: 2pt))
  line((2.2, 0), (2.2 + h, 0.9), (2.2 + h, -0.9), close: true, fill: relleno, stroke: objeto)
  cota((0.05, 0), (2.15, 0), $d$)
  for y in (-0.9, 0.9) { line((2.3 + h, y), (2.9 + h, y), stroke: guia) }
  cota((2.7 + h, -0.9), (2.7 + h, 0.9), $b$, ancla: "west")
})
