#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 4), (0, 2.2), ancho: 7, alto: 4.2)
  marco(p, xs: ((0, $0$),), nombres: ($epsilon$, $D(epsilon)$), rejilla: false)
  line(..puntos(t => en(p, t * t, t), 0, 2), stroke: objeto)
})
