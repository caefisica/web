#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let g = 0.26
  let formas = (
    ([alargamiento], ((0, 0), (2.6, 0), (2.6, 2), (0, 2))),
    ([corte], ((0, 0), (2, 2 * g), (2 + 2 * g, 2 + 2 * g), (2 * g, 2))),
    ([rotación], ((0, 0), polar(2, 15deg), suma(polar(2, 15deg), polar(2, 105deg)), polar(2, 105deg))),
  )
  for (i, (nombre, ps)) in formas.enumerate() {
    let o = (4.3 * i, 0)
    line(..ps.map(p => suma(o, p)), close: true, fill: relleno, stroke: objeto)
    rect(o, suma(o, (2, 2)), stroke: guia)
    rotulo(suma(o, (1, -0.35)), nombre, ancla: "north")
  }
})
