#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (x, h) = (2.6, 3.8)
  let a = calc.atan(x / h)
  apoyo((0, 0), (0, 4.8))
  suelo((0, 0), 5)
  line((x, 0), (x, 3.2), stroke: guia)
  line((0, h), (x, 0), stroke: objeto + (thickness: 2.4pt))
  angulo((0, h), -90deg, -90deg + a, radio: 1.2, nombre: $theta$)
  angulo((x, 0), 90deg, 90deg + a, radio: 1.3, nombre: $theta$)
  rotulo((x / 2, h / 2), $m, b$, ancla: "south-west")
  gravedad((4.2, 3.4))
})
