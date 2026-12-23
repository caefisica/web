#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  rect((0, 0), (3, 3), stroke: borde)
  for (x, y, n, a) in ((0, 3, $2q$, "east"), (3, 3, $q$, "west"), (0, 0, $3q$, "east"), (3, 0, $4q$, "west")) {
    punto((x, y), nombre: n, ancla: a, radio: 0.16, color: calido)
  }
  for (p, a) in (((1.5, 3), "south"), ((1.5, 0), "north"), ((0, 1.5), "east"), ((3, 1.5), "west")) { rotulo(p, $a$, ancla: a) }
})
