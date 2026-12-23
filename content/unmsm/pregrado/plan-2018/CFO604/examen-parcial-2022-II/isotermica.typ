#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 3.6), (0, 3.6), ancho: 6, alto: 4.4)
  let presion(v) = 3 / v
  area(p, presion, v => 0, 1, 3)
  marco(p, xs: ((1, $V_1$), (3, $V_2$)), ys: ((3, $P_1$), (1, $P_2$)), nombres: ($V$, $P$), rejilla: false)
  for v in (1, 3) { line(en(p, v, 0), en(p, v, presion(v)), stroke: guia) }
  recorrido(puntos(v => en(p, v, presion(v)), 1, 3))
  for v in (1, 3) { punto(en(p, v, presion(v))) }
  content(en(p, 1.9, 0.75), $W$)
})
