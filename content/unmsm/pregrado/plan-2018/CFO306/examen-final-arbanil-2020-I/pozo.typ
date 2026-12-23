#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-4, 4), (0, 3), ancho: 7, alto: 3)
  let (a, b) = (en(p, -2, 0), en(p, 2, 0))
  rect(en(p, -4, 0), en(p, -2, 2.4), fill: relleno, stroke: none)
  rect(en(p, 2, 0), en(p, 4, 2.4), fill: relleno, stroke: none)
  marco(p, xs: ((-2, $-2$), (2, $2$)), rejilla: false, nombres: ($x$, $V$))
  line(en(p, -4, 2.4), en(p, -2, 2.4), a, b, en(p, 2, 2.4), en(p, 4, 2.4), stroke: objeto)
  rotulo(en(p, -3, 2.4), $V_0$, ancla: "south")
  rotulo(en(p, 3, 2.4), $V_0$, ancla: "south")
})
