#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (v0, v1, h) = (6, 8, 35)
  let tau = 2 * h * calc.sqrt(1 / (v0 * v0) - 1 / (v1 * v1))
  let (xc, xd) = (79.37, 185.2)
  let p = plano((0, 260), (0, 45), ancho: 8.5, alto: 5.5)
  marco(p, xs: (0, 50, 100, 150, 200, 250), ys: (0, 10, 20, 30, 40), nombres: ($x$ + [ (km)], $t$ + [ (s)]))
  let cabeza(x) = x / v1 + tau
  traza(p, x => x / v0, 0, 260, trazo: borde)
  traza(p, x => calc.sqrt(x * x + 4 * h * h) / v0, 0, 260, n: 100, trazo: segundo)
  traza(p, cabeza, xc, 260)
  for x in (xc, xd) {
    line(en(p, x, 0), en(p, x, cabeza(x)), stroke: guia)
    punto(en(p, x, cabeza(x)))
  }
  rotulo(en(p, xc, 1.5), $x_c$, ancla: "west")
  rotulo(en(p, xd, 1.5), $x_d$, ancla: "west")
  rotulo(en(p, 22, 4), [directa], ancla: "north-west")
  rotulo(en(p, 25, 13.5), text(fill: calido)[reflejada], ancla: "south")
  rotulo(en(p, 225, 34), text(fill: acento)[de cabeza], ancla: "north-west")
})
