#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 10), (0, 1.2), ancho: 8, alto: 4.4)
  marco(p, xs: ((1, $x_0$),), ys: ((1, $v_oo$),), nombres: ($x$, $v$), rejilla: false)
  line(en(p, 0, 1), en(p, 10, 1), stroke: guia)
  // The curve leaves x0 upright, so the first stretch is drawn as x(v).
  line(..puntos(v => en(p, 1 / (1 - v * v), v), 0, calc.sqrt(0.9)), stroke: objeto)
})
