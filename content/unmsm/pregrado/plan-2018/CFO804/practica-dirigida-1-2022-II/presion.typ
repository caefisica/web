#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 11), (0, 110), ancho: 7.5, alto: 4.8)
  marco(p, xs: (0, 2, 4, 6, 8, 10), ys: (0, 20, 40, 60, 80, 100), nombres: ([$z$ (km)], [$P$ (kPa)]))
  let presion(z) = 101.3 * calc.pow(2, -z / 5.47)
  line(en(p, 0, 50.65), en(p, 5.47, 50.65), en(p, 5.47, 0), stroke: guia)
  traza(p, presion, 0, 11)
  punto(en(p, 5.47, 50.65))
  rotulo(en(p, 5.47, 50.65), [$P_0 \/ 2$ a 5,47 km], ancla: "south-west")
})
