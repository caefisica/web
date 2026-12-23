#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (l, r) = (5, 1.4)
  let contorno = puntos(a => polar(r, a), 90deg, 270deg) + puntos(a => polar(r, a, desde: (l, 0)), -90deg, 90deg)
  line(..contorno, close: true, fill: relleno, stroke: borde)
  line((0, -r), (0, r), stroke: guia)
  line((l, -r), (l, r), stroke: guia)
  flecha((l, 0), polar(r, 35deg, desde: (l, 0)), nombre: $R$, en: 0.5, ancla: "south-east", sep: 0.05)
  cota((0, -r - 0.4), (l, -r - 0.4), $L$, ancla: "north")
})
