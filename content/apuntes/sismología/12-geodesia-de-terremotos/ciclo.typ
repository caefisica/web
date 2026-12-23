#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-5, 5), (-0.6, 1.15), ancho: 8, alto: 4.6)
  marco(p, xs: (-4, -2, 0, 2, 4), ys: ((-0.5, $-D\/2$), (0, $0$), (0.5, $D\/2$), (1, $D$)), nombres: ($y\/W$, []))
  let entre(y) = 0.5 + calc.atan(y).rad() / calc.pi
  let sismo(y) = (if y < 0 { 0 } else { 1 }) - entre(y)
  line(en(p, -5, 0), en(p, 0, 0), en(p, 0, 1), en(p, 5, 1), stroke: borde)
  traza(p, entre, -5, 5, n: 100)
  traza(p, sismo, -5, -0.0001, n: 80, trazo: segundo)
  traza(p, sismo, 0, 5, n: 80, trazo: segundo)
  rotulo(en(p, 1.6, 0.78), text(fill: acento)[entre sismos], ancla: "north-west")
  rotulo(en(p, 1.6, 0.18), text(fill: calido)[sismo], ancla: "south-west")
  rotulo(en(p, 5, 1), [total], ancla: "west")
})
