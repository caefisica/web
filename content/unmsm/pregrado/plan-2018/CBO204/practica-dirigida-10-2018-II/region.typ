#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 5), (0, 9), ancho: 6, alto: 6)
  let baja(x) = x * x / 2
  area(p, x => calc.min(x * x, 2 * x), baja, 0, 4)
  marco(p, xs: range(0, 6), ys: range(0, 9, step: 2))
  traza(p, x => x * x, 0, 3)
  traza(p, baja, 0, 4.24, trazo: segundo)
  traza(p, x => 2 * x, 0, 4.5, trazo: tinta + 1pt)
  punto(en(p, 2, 4), nombre: $(2; 4)$, ancla: "south-east")
  punto(en(p, 4, 8), nombre: $(4; 8)$, ancla: "north-west")
  rotulo(en(p, 2.8, 7.84), $y = x^2$, ancla: "east")
  rotulo(en(p, 1.15, 2.3), $y = 2x$, ancla: "south-east", sep: 0.08)
  rotulo(en(p, 3.2, 5.12), $y = x^2 / 2$, ancla: "north-west", sep: 0.08)
})
