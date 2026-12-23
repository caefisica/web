#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-5, 8), (-4, 7), ancho: 8.5, alto: 7)
  marco(p, xs: range(-5, 9), ys: range(-4, 8))
  line(en(p, -5, -1), en(p, 3, 7), stroke: guia)
  rotulo(en(p, -1.6, 2.4), $y = x + 4$, ancla: "south-east")
  line(en(p, 5, -4), en(p, 5, 7), stroke: guia)
  rotulo(en(p, 5, 6), $x = 5$, ancla: "west")
  traza(p, x => x + 4 - 1 / (1 - x), -5, 0)
  traza(p, x => 3 * (1 - 3 * x * x + 2 * x * x * x), 0, 1)
  traza(p, x => { let t = (x - 1) / 2; 5 * (3 * t * t - 2 * t * t * t) }, 1, 3)
  traza(p, x => 5 - 0.6 * (1 / (5 - x) - 0.5 - (x - 3) / 4), 3, 4.98, n: 600)
  traza(p, x => 3 - 0.2 * (x - 5) - 0.38 * calc.pow(x - 5, 2), 5, 8)
  for q in ((0, 3), (1, 0), (3, 5)) { punto(en(p, ..q), color: acento) }
  hueco(en(p, 5, 3))
})
