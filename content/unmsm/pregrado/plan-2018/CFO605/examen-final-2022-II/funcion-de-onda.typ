#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-4, 4), (0, 1.1), ancho: 8, alto: 3.6)
  let f(x) = calc.exp(-calc.abs(x))
  marco(p, xs: ((-1, $-x_0$), (0, $0$), (1, $x_0$)), nombres: ($x$, $Psi(x, 0)$), rejilla: false)
  line(en(p, -1, 0), en(p, -1, f(1)), en(p, 1, f(1)), en(p, 1, 0), stroke: guia)
  traza(p, f, -4, 4)
  rotulo(en(p, 0, 1), $C$, ancla: "south-east", sep: 0.08)
  rotulo(en(p, 0, f(1)), $C \/ e$, ancla: "north-east", sep: 0.08)
})
