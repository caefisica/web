#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let a = -48deg
  let m = polar(4.2, a)
  techo((0, 0), ancho: 4)
  line((0, 0), (0, -4), stroke: guia)
  line((0, 0), m, stroke: objeto)
  let n = polar(0.4, a + 90deg)
  cota(n, suma(m, n), $l$, ancla: "south-west")
  angulo((0, 0), -90deg, a, radio: 3, nombre: $theta$)
  giro((0, -1.5), 0.95, nombre: $phi$, ancla: "east", desde: 100deg, hasta: 385deg)
  masa(m, radio: 0.24)
})
