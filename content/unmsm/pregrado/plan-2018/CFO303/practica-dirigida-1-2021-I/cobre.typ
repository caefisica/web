#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 1.35), (0, 80), ancho: 8, alto: 4.4)
  marco(p, xs: (0, 0.3, 0.6, 0.9, 1.2), ys: range(0, 81, step: 20), nombres: ([aumento de\ longitud (cm)], [carga (N)]))
  line(en(p, 0, 0), en(p, 0.3, 60), en(p, 1.25, 70), stroke: objeto)
  for i in range(1, 7) { punto(en(p, 0.05 * i, 10 * i), color: acento) }
  punto(en(p, 1.25, 70), color: acento)
})
