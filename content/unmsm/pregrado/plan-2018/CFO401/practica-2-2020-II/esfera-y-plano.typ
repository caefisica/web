#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  circle((0, 0), radius: 1, fill: calido.transparentize(85%), stroke: borde)
  flecha((0, 0), polar(1, 125deg), nombre: $R$, en: 0.5, ancla: "west", sep: 0.08)
  for k in range(10) { if k != 3 { content(polar(0.8, 36deg * k + 17deg), text(size: 0.75em, $+$)) } }
  rotulo((0, -1), $+Q$, ancla: "north")
  rect((4, -2.3), (4.4, 2.3), fill: relleno, stroke: borde)
  for i in range(9) { content((4.2, -2 + 0.5 * i), text(size: 0.75em, $-$)) }
  cota((4, 2.6), (4.4, 2.6), $d$)
  rotulo((4.2, -2.3), $-Q$, ancla: "north")
  cota((4.8, -2.3), (4.8, 2.3), $L$, ancla: "west")
})
