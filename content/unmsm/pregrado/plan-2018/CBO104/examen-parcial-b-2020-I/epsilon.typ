#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((2.5, 3.6), (2.4, 6.2), ancho: 8, alto: 5)
  rect(en(p, 2.5, 3.5), en(p, 3.6, 4.5), fill: relleno, stroke: none)
  rect(en(p, 3 - 1 / 9, 2.4), en(p, 3 + 1 / 9, 6.2), fill: aceite, stroke: none)
  marco(
    p,
    xs: (2.6, (3 - 1 / 9, numero(2.889)), 3, (22 / 7, numero(3.143)), 3.4),
    ys: (3, 3.5, 4, 4.5, 5, 6),
  )
  line(en(p, 2.5, 3.5), en(p, 3.6, 3.5), stroke: guia)
  line(en(p, 2.5, 4.5), en(p, 3.6, 4.5), stroke: guia)
  traza(p, x => 4 / (x - 2), 2.55, 3.6)
  hueco(en(p, 3, 4))
  rotulo(en(p, 3, 5.75), $3 plus.minus 1 / 9$)
  rotulo(en(p, 3.45, 4.2), $4 plus.minus epsilon$)
})
