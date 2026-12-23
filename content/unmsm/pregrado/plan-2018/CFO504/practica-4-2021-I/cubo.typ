#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (l, d) = (2.7, 0.9)
  rect((0, 0), (l, l), fill: acento.transparentize(82%), stroke: borde)
  line((0, l), (l, l), (l + d, l + d), (d, l + d), close: true, fill: acento.transparentize(92%), stroke: borde)
  line((l, 0), (l + d, d), (l + d, l + d), (l, l), close: true, fill: acento.transparentize(70%), stroke: borde)
  let traccion(p, ..flechas) = for (d, n, ancla) in flechas.pos() {
    flecha(p, suma(p, d), nombre: text(calido, strong(n)), ancla: ancla, sep: 0.06, color: calido, grosor: 1.2pt)
  }
  traccion((1.6, 3.15), ((0, 0.85), "1", "east"), ((0.8, 0), "2", "west"))
  traccion((3.15, 1.85), ((0, 0.8), "2", "west"), ((1, 0), "a", "west"), ((-0.32, -0.32), "3", "north"))
  traccion((1.2, 1.45), ((0.8, 0), "3", "south"), ((-0.4, -0.4), "3", "north"))
  let o = (-2.2, 1.5)
  flecha(o, (-2.2, 3), nombre: $y$, ancla: "south")
  flecha(o, (-0.9, 1.5), nombre: $x$, ancla: "south")
  flecha(o, (-3, 0.7), nombre: $z$, ancla: "north")
})
