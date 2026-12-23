#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Fronts rise to the right: the ray makes the angle i with the vertical.
  let i = 32deg
  let (a, dx) = ((2, 0), 3.6)
  let b = suma(a, (dx, 0))
  let frente = -i
  line((-0.4, 0), (8, 0), stroke: borde)
  line(a, polar(4.6, frente, desde: a), stroke: objeto)
  line(b, polar(2.6, frente, desde: b), stroke: objeto)
  let pie = polar(dx * calc.cos(i), frente, desde: a)
  flecha(pie, b, nombre: $v Delta t$, en: 0.5, ancla: "south-east", color: calido, grosor: 1.3pt)
  line(b, suma(b, (0, -2)), stroke: guia)
  angulo(b, -90deg, -90deg - i, radio: 1.5, nombre: $i$)
  cota(suma(a, (0, 0.3)), suma(b, (0, 0.3)), $Delta x$)
  rotulo(polar(4.6, frente, desde: a), $t$, ancla: "west")
  rotulo(polar(2.6, frente, desde: b), $t + Delta t$, ancla: "west")
})
