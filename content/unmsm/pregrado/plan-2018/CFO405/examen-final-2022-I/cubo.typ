#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let l = 3
  let d = (1.2, 1.4)
  let (a, b, c, e) = ((0, 0), (l, 0), (l, l), (0, l))
  let (b2, c2, e2) = (suma(b, d), suma(c, d), suma(e, d))
  line(a, d, b2, stroke: guia)
  line(d, e2, stroke: guia)
  line(a, b, c, e, close: true, stroke: borde)
  line(b, b2, c2, e2, e, stroke: borde)
  line(c, c2, stroke: borde)
  let f(p, v, n, lado, en: 0.7) = flecha(p, suma(p, v), nombre: n, en: en, ancla: lado, color: calido, grosor: 1.2pt)
  f(e2, (0, 1.1), $4 "lb"$, "west")
  f(c2, (0, -1.1), $3 "lb"$, "west")
  f(e, (-1.1, 0), $8 "lb"$, "south")
  f(c, (1.1, 0), $2 "lb"$, "north", en: 0.6)
  f(a, (0, -1.1), $8 "lb"$, "west")
  f(b, (0, -1.1), $7 "lb"$, "west")
  rotulo((l / 2, l), $1 "ft"$, ancla: "north")
  rotulo((0, l / 2), $1 "ft"$, ancla: "east")
  rotulo(entre(b, b2, 0.5), $1 "ft"$, ancla: "north-west", sep: 0.05)
})
