#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-4, 4), (-40, 70), ancho: 8, alto: 5.5)
  let f(x) = x * x * x + 3 * x * x + 2
  let g(x) = x * x * x + 6 * x * x - 25
  area(p, f, g, -3, 3)
  marco(p, xs: range(-4, 5), ys: range(-40, 61, step: 20))
  traza(p, f, -4, 4)
  traza(p, g, -4, 4, trazo: segundo)
  punto(en(p, -3, 2))
  punto(en(p, 3, 56))
  rotulo(en(p, -1.9, 8), $y = x^3 + 3 x^2 + 2$, ancla: "south", sep: 0.1)
  rotulo(en(p, 0.6, -24), $y = x^3 + 6 x^2 - 25$, ancla: "north-west", sep: 0.05)
})
