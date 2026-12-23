#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 1.05), (0, 6), ancho: 7, alto: 4.6)
  marco(p, xs: (0, 0.2, 0.4, 0.6, 0.8, 1), ys: range(7), nombres: ($v\/c$, $m\/m_0$))
  line(en(p, 1, 0), en(p, 1, 6), stroke: guia)
  line(en(p, 0.8, 0), en(p, 0.8, 1 / 0.6), en(p, 0, 1 / 0.6), stroke: guia)
  traza(p, v => 1 / calc.sqrt(1 - v * v), 0, 0.99, n: 400)
  punto(en(p, 0.8, 1 / 0.6), nombre: $1","67$, ancla: "south-east")
})
