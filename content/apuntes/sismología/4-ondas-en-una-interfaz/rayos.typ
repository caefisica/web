#import "/assets/typst/figura.typ": *
#show: figura

// Angles follow Snell for alpha 6 and 8 km/s, both media Poisson solids.
#lienzo({
  import cetz.draw: *
  let i = 35deg
  let sale(v) = calc.asin(calc.sin(i) * v / 6)
  let (r3, o) = (calc.sqrt(3), (0, 0))
  rect((-4.2, -3.7), (4.2, 0), fill: relleno, stroke: none)
  line((-4.2, 0), (4.2, 0), stroke: borde)
  line((0, -3), (0, 3), stroke: guia)
  let rayo(a, color, nombre, ancla) = {
    recorrido((o, polar(3.1, a)), color: color)
    rotulo(polar(3.1, a), nombre, ancla: ancla)
  }
  recorrido((polar(3.4, 90deg + i), o))
  rotulo(polar(3.4, 90deg + i), [P], ancla: "south")
  rayo(90deg - i, acento, [P], "south")
  rayo(90deg - sale(6 / r3), calido, [SV], "south")
  rayo(-90deg + sale(8), acento, [P], "west")
  rayo(-90deg + sale(8 / r3), calido, [SV], "north")
  angulo(o, 90deg, 90deg + i, radio: 1.1, nombre: $i$)
  rotulo((-4.1, 0.1), $alpha_1, beta_1$, ancla: "south-west")
  rotulo((-4.1, -0.1), $alpha_2, beta_2$, ancla: "north-west")
})
