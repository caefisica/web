#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-0.8, 9), (-0.6, 4.6), ancho: 8, alto: 4.4)
  let f(x) = 4 - calc.ln(x + 1)
  let g(x) = calc.ln(x + 1)
  let c = calc.exp(2) - 1
  area(p, f, g, 0, c)
  marco(p, xs: range(0, 9, step: 2), ys: range(0, 5))
  traza(p, f, -0.7, 9)
  traza(p, g, -0.7, 9, trazo: segundo)
  punto(en(p, c, 2), nombre: $(e^2 - 1; 2)$, ancla: "south")
  rotulo(en(p, 1.1, 3.3), $y = 4 - ln(x + 1)$, ancla: "south-west", sep: 0.05)
  rotulo(en(p, 3, 1.25), $y = ln(x + 1)$, ancla: "north-west", sep: 0.05)
})
