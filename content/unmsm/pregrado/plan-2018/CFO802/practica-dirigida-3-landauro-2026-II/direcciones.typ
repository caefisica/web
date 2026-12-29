#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // x comes toward the reader, y goes right and z up.
  let v((x, y, z)) = (4.2 * (y - 0.42 * x), 4.2 * (z - 0.36 * x))
  let origen = (0, 0, 0)

  for eje-del-cubo in range(3) {
    for (i, j) in ((0, 0), (0, 1), (1, 0), (1, 1)) {
      let inicio = (i, j)
      inicio.insert(eje-del-cubo, 0)
      let fin = (i, j)
      fin.insert(eje-del-cubo, 1)
      line(v(inicio), v(fin), stroke: if inicio == origen { guia } else { eje })
    }
  }

  flecha(v(origen), v((1.45, 0, 0)), nombre: $x$, ancla: "north-east", sep: 0.08)
  flecha(v(origen), v((0, 1.35, 0)), nombre: $y$, ancla: "west", sep: 0.08)
  flecha(v(origen), v((0, 0, 1.25)), nombre: $z$, ancla: "south", sep: 0.08)

  let direcciones = (
    ((1, 0, 0), "A", "north-west"),
    ((1, 1, 0), "B", "north-west"),
    ((1, 1, 1), "C", "south-east"),
    ((1, 0, 0.5), "D", "east"),
    ((0, -0.9, 0), "E", "east"),
    ((0.5, 0.5, 1), "F", "south-west"),
  )
  for (punta, nombre, ancla) in direcciones {
    flecha(v(origen), v(punta), color: calido, grosor: 1.6pt)
    rotulo(v(punta), strong(nombre), ancla: ancla)
  }

  rotulo(v(origen), $O$, ancla: "north-west", sep: 0.12)
  rotulo(v((1, 0, 0.25)), $a \/ 2$, ancla: "east", sep: 0.12)
  rotulo(v((0, 1, 0.5)), $a$, ancla: "west", sep: 0.12)
  rotulo(v((0, 0.5, 1)), $a$, ancla: "south", sep: 0.12)
  rotulo(v((0.5, 0, 1)), $a$, ancla: "south-east", sep: 0.08)
})
