#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 100), (0, 1.6), ancho: 8.5, alto: 4.2)
  marco(p, xs: (0, 20, 40, 60, 80), ys: (0, 0.5, 1, 1.5), nombres: ([km], [m]))
  let u(D, W) = y => D / 2 - D / calc.pi * calc.atan(y / W).rad()
  traza(p, u(3, 10), 0, 100, n: 120)
  traza(p, u(2, 15), 0, 100, n: 120, trazo: segundo)
  rotulo(en(p, 7, 0.92), text(fill: acento)[3 m hasta 10 km], ancla: "south-west")
  rotulo(en(p, 1.5, 0.05), text(fill: calido)[2 m hasta 15 km], ancla: "south-west", sep: 0)
})
