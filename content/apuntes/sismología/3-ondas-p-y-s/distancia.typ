#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 300), (0, 90), ancho: 8, alto: 4.8)
  marco(p, xs: (0, 100, 200, 300), ys: (0, 30, 60, 90), nombres: ([distancia (km)], [tiempo (s)]))
  let (alfa, beta) = (6, 6 / calc.sqrt(3))
  traza(p, d => d / alfa, 0, 300)
  traza(p, d => d / beta, 0, 300, trazo: segundo)
  rotulo(en(p, 300, 300 / alfa), [P], ancla: "west")
  rotulo(en(p, 300, 300 / beta), [S], ancla: "west")
  let d = 197
  line(en(p, d, 0), en(p, d, d / alfa), stroke: guia)
  cota(en(p, d, d / alfa), en(p, d, d / beta), [24 s], ancla: "east")
})
