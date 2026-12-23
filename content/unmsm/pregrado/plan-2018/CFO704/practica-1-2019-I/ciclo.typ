#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 3.6), (0, 3.4), ancho: 6.5, alto: 4.8)
  marco(p, xs: ((1, $V_1$), (3, $V_2$)), ys: ((0.8, $p_2$), (3, $p_1$)), nombres: ($V$, $p$), rejilla: false)
  let curva(v) = 0.8 + 2.2 * (3 / v - 1) / 2
  let (a, b, c) = (en(p, 1, 3), en(p, 3, 0.8), en(p, 1, 0.8))
  recorrido(puntos(v => en(p, v, curva(v)), 1, 3))
  recorrido((b, c))
  recorrido((c, a))
  punto(a, nombre: $T_1$, ancla: "south-west", sep: 0)
  punto(b, nombre: $T_2$, ancla: "south-west", sep: 0)
  punto(c, nombre: $T_3$, ancla: "north-east", sep: 0)
})
