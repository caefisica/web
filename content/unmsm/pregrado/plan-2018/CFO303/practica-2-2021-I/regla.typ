#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let a = -66deg
  techo((0, 0.25), ancho: 1.8)
  line((0, 0.25), (0, 0), stroke: borde)
  line((0, 0), (0, -4.4), stroke: guia)
  line((0, 0), polar(1.4, a), stroke: objeto)
  bloque(polar(2.8, a), 2.8, 0.32, giro: a, color: calido.transparentize(65%))
  punto((0, 0), nombre: $O$, ancla: "east")
  rotulo(polar(0.7, a), [0,500 m], ancla: "west", sep: 0.15)
  rotulo(suma(polar(2.8, a), (0.18, 0)), [1,00 m], ancla: "west", sep: 0.15)
})
