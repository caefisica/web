#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let f(x) = 0.16 * x * x
  let pendiente(x) = calc.atan(0.32 * x)
  let (a, b) = (0.6, 3.6)
  ejes((-1.2, 6.4), (-0.4, 4), nombres: ($x$, $u$))
  line(..puntos(x => (x, f(x) + 0.5), -0.6, 4.6), stroke: (paint: tenue, thickness: 1pt))
  line(..puntos(x => (x, f(x) + 0.5), a, b), stroke: (paint: acento, thickness: 2.4pt))
  for x in (a, b) { line((x, 0), (x, f(x) + 0.5), stroke: guia) }
  let (p, q) = ((a, f(a) + 0.5), (b, f(b) + 0.5))
  line(q, suma(q, (1.6, 0)), stroke: guia)
  line(p, suma(p, (-1.5, 0)), stroke: guia)
  flecha(q, polar(1.9, pendiente(b), desde: q), nombre: $tau$, color: calido, grosor: 1.2pt)
  flecha(p, polar(1.5, pendiente(a) + 180deg, desde: p), nombre: $tau$, ancla: "north-east", color: calido, grosor: 1.2pt)
  angulo(q, 0deg, pendiente(b), radio: 0.9, nombre: $theta_2$)
  rotulo(suma(p, (-0.75, 0.05)), $theta_1$, ancla: "south")
  rotulo((a, 0), $x$, ancla: "north")
  rotulo((b, 0), $x + d x$, ancla: "north")
})
