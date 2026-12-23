#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-1.2, 1.2), (-1.2, 1.2), ancho: 7.5, alto: 4.8)
  marco(p, xs: ((-1, $-pi \/ a$), (1, $pi \/ a$)), nombres: ($q$, $v_g$), rejilla: false)
  for x in (-1, 1) { line(en(p, x, -1.15), en(p, x, 1.15), stroke: guia) }
  traza(p, q => -calc.cos(calc.pi * q / 2), -1, 0)
  traza(p, q => calc.cos(calc.pi * q / 2), 0, 1)
  hueco(en(p, 0, 1))
  hueco(en(p, 0, -1))
  rotulo(en(p, 0, 1), $a sqrt(K \/ M)$, ancla: "east")
  rotulo(en(p, 0, -1), $-a sqrt(K \/ M)$, ancla: "west")
})
