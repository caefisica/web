#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-1.2, 1.2), (0, 1.2), ancho: 7.5, alto: 4.2)
  marco(p, xs: ((-1, $-pi \/ a$), (0, $0$), (1, $pi \/ a$)), nombres: ($q$, $omega$), rejilla: false)
  for x in (-1, 1) { line(en(p, x, 0), en(p, x, 1.15), stroke: guia) }
  line(en(p, -1, 1), en(p, 1, 1), stroke: guia)
  traza(p, q => calc.abs(calc.sin(calc.pi * q / 2)), -1, 1, n: 240)
  rotulo(en(p, 0, 1), $2 sqrt(K \/ M)$, ancla: "south-west", sep: 0.1)
})
