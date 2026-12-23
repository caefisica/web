#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // sin(i1) / v1 = sin(i2) / v2 with v2 = 1.5 v1.
  let (h1, h2, i1) = (2.2, 2, 34deg)
  let i2 = calc.asin(1.5 * calc.sin(i1))
  let x = h1 * calc.tan(i1)
  let b = x + h2 * calc.tan(i2)
  rect((-0.8, -h2 - 0.5), (b + 0.8, 0), fill: relleno, stroke: none)
  line((-0.8, 0), (b + 0.8, 0), stroke: borde)
  line((x, 1.5), (x, -1.6), stroke: guia)
  recorrido(((0, h1), (x, 0)))
  recorrido(((x, 0), (b, -h2)))
  angulo((x, 0), 90deg, 90deg + i1, radio: 0.9, nombre: $i_1$)
  angulo((x, 0), -90deg, -90deg + i2, radio: 0.8, nombre: $i_2$)
  cota((-0.35, 0), (-0.35, h1), $a$, ancla: "east")
  cota((b + 0.35, -h2), (b + 0.35, 0), $c$, ancla: "west")
  cota((0, h1 + 0.35), (b, h1 + 0.35), $b$)
  cota((0, -0.3), (x, -0.3), $x$, ancla: "north")
  punto((0, h1))
  punto((b, -h2))
  rotulo((b + 0.8, 0.35), $v_1$, ancla: "east")
  rotulo((-0.6, -h2 - 0.15), $v_2$, ancla: "west")
})
