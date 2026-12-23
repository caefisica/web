#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // The cut leans 60 degrees and its normal points 30 degrees below the horizontal.
  let (n, s) = (-30deg, 60deg)
  let (a, b) = (polar(-2, s), polar(2, s))
  line(a, b, suma(b, (-3, 0)), suma(a, (-3, 0)), close: true, fill: relleno, stroke: borde)
  line(suma(b, (0.35, 0)), suma(b, (3.9, 0)), suma(a, (5.9, 0)), suma(a, (0.35, 0)), stroke: guia)
  let normal = polar(1.9, n)
  let corta = polar(1.4, s)
  line(normal, suma(normal, corta), stroke: guia)
  line(corta, suma(normal, corta), stroke: guia)
  flecha((0, 0), normal, nombre: [normal], ancla: "north-west", color: tinta, grosor: 1.1pt)
  flecha((0, 0), corta, nombre: [cortante], ancla: "south-east", color: tinta, grosor: 1.1pt)
  flecha((0, 0), suma(normal, corta), nombre: $arrow(T)$, color: calido, grosor: 1.4pt)
  flecha((0, 0), polar(0.95, n), nombre: $hat(n)$, ancla: "north-east", color: acento, grosor: 1.4pt)
})
