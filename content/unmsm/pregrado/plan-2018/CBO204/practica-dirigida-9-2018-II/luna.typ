#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (r, R) = (1.5, 2.5)
  let h = calc.sqrt(R * R - r * r)
  let b = calc.acos(r / R)
  line(
    ..puntos(a => polar(r, a, desde: (0, h)), 0deg, 180deg),
    ..puntos(a => polar(R, a), 180deg - b, b),
    close: true, fill: acento.transparentize(65%), stroke: none,
  )
  circle((0, 0), radius: R, stroke: borde)
  circle((0, h), radius: r, stroke: borde)
  line((0, 0), (0, h), stroke: guia)
  line((0, h), (r, h), stroke: borde)
  line((0, 0), (R, 0), stroke: borde)
  line((0.2, 0), (0.2, 0.2), (0, 0.2), stroke: eje)
  line((0.2, h), (0.2, h - 0.2), (0, h - 0.2), stroke: eje)
  rotulo((r / 2, h), $r$, ancla: "north")
  rotulo((R / 2, 0), $R$, ancla: "north")
})
