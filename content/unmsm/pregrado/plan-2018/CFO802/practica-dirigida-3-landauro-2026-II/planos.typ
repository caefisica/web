#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // x comes toward the reader, y goes right and z up.
  let v((x, y, z), o) = (o.at(0) + 1.7 * (y - 0.45 * x), o.at(1) + 1.7 * (z - 0.38 * x))
  let ejes-de(o, largos, atras: 0) = {
    flecha(v((0, 0, 0), o), v((largos.at(0), 0, 0), o), nombre: $x$, ancla: "north-east", sep: 0.08)
    flecha(v((0, -atras, 0), o), v((0, largos.at(1), 0), o), nombre: $y$, ancla: "west", sep: 0.08)
    flecha(v((0, 0, 0), o), v((0, 0, largos.at(2)), o), nombre: $z$, ancla: "south", sep: 0.08)
  }
  let plano-de(o, ..cortes) = {
    let vertices = cortes.pos().map(((p, ..)) => v(p, o))
    line(..vertices, close: true, fill: acento.transparentize(70%), stroke: objeto)
    for (p, nombre, ancla) in cortes.pos() { punto(v(p, o), nombre: nombre, ancla: ancla) }
  }

  let a = (0, 0)
  ejes-de(a, (1.4, 3.4, 2.4))
  plano-de(a, ((0.5, 0, 0), $a \/ 2$, "south-east"), ((0, 3, 0), $3a$, "north"), ((0, 0, 2), $2a$, "east"))
  content((2.2, -1.7), [(a)])

  let b = (9.6, 0)
  ejes-de(b, (1.7, 1.2, 1.6), atras: 1.5)
  plano-de(b, ((1, 0, 0), $a$, "north-west"), ((0, -1, 0), $-a$, "south-east"), ((0, 0, 1), $a$, "west"))
  content((9.6, -1.7), [(b)])
})
