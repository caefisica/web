#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let h = 1.4
  rect((-h, -h), (h, h), fill: relleno, stroke: borde)
  let normal = (color: acento, grosor: 1.3pt)
  let corte = (color: calido, grosor: 1.3pt)
  flecha((h, 0), (h + 1.3, 0), nombre: $sigma_(x x)$, ..normal)
  flecha((-h, 0), (-h - 1.3, 0), nombre: $sigma_(x x)$, ancla: "east", ..normal)
  flecha((0, h), (0, h + 1.3), nombre: $sigma_(y y)$, ancla: "south", ..normal)
  flecha((0, -h), (0, -h - 1.3), nombre: $sigma_(y y)$, ancla: "north", ..normal)
  flecha((h + 0.2, -0.95), (h + 0.2, 0.95), nombre: $sigma_(y x)$, ancla: "south-west", ..corte)
  flecha((-h - 0.2, 0.95), (-h - 0.2, -0.95), nombre: $sigma_(y x)$, ancla: "north-east", ..corte)
  flecha((-0.95, h + 0.2), (0.95, h + 0.2), nombre: $sigma_(x y)$, ancla: "south-west", ..corte)
  flecha((0.95, -h - 0.2), (-0.95, -h - 0.2), nombre: $sigma_(x y)$, ancla: "north-east", ..corte)
  let o = (4.1, -2.6)
  flecha(o, suma(o, (0.9, 0)), nombre: $x$)
  flecha(o, suma(o, (0, 0.9)), nombre: $y$, ancla: "south")
})
