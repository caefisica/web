#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-1.2, 1.2), (-1.2, 1.2), ancho: 5, alto: 5)
  marco(p, xs: (-1, 0, 1), ys: (-1, 0, 1))
  line(..puntos(a => en(p, calc.pow(calc.cos(a), 3), calc.pow(calc.sin(a), 3)), 0deg, 360deg, n: 160), stroke: objeto)
})
