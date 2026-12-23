#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((-1.4, 0), (8.4, 0), stroke: guia)
  for (x, y, n, a, c) in ((-1, 1, $-q$, "east", acento), (1, 1, $+q$, "west", calido), (-1, -1, $+q$, "east", calido), (1, -1, $-q$, "west", acento)) {
    punto((x, y), nombre: n, ancla: a, radio: 0.14, color: c, sep: 0.06)
  }
  line((0, 0), (0, 1.75), stroke: guia)
  line((8, 0), (8, 1.75), stroke: guia)
  punto((0, 0), radio: 0.06)
  punto((8, 0), nombre: $P$, ancla: "north")
  cota((0, 1.6), (8, 1.6), $x$)
  cota((-1, -1.5), (1, -1.5), $2a$, ancla: "north")
})
