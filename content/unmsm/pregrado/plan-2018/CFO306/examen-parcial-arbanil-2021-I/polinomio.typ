#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0.95, 2.25), (-1.2, 0.6), ancho: 8, alto: 4.6)
  let f(x) = 0.5602 * calc.pow(x, 3) + 0.7069 * x * x - 6.6241 * x + 5.4981
  marco(p, xs: (1, 1.3, 1.6, 1.9, 2.2), ys: (-1, -0.5, 0, 0.5), nombres: ($x$, $P(x)$))
  traza(p, f, 1, 2.2)
  for x in (1, 1.3, 1.6, 2.2) { punto(en(p, x, f(x)), color: acento) }
  punto(en(p, 1.9, f(1.9)), color: calido, nombre: text(size: 0.85em, fill: calido)[término hallado], ancla: "north-west", sep: -0.02)
})
