#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let r = 35deg
  let e = polar(4.2, r)
  line((0, 0), (0, 1.9), stroke: guia)
  rotulo((0, 1.9), [norte], ancla: "south")
  line((0, 0), e, stroke: guia)
  angulo((0, 0), r, 90deg, radio: 0.9, nombre: $zeta$)
  punto((0, 0), nombre: [fuente], ancla: "north", color: calido)
  flecha(e, suma(e, (0, 1.7)), nombre: $N$, ancla: "south")
  flecha(e, suma(e, (1.7, 0)), nombre: $E$)
  flecha(e, polar(1.9, r, desde: e), nombre: [radial], color: acento, grosor: 1.4pt)
  flecha(e, polar(1.9, r - 90deg, desde: e), nombre: [transversal], color: calido, grosor: 1.4pt)
  punto(e, nombre: [estación], ancla: "south-east")
})
