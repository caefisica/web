#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // x comes toward the reader, y goes right and z up.
  let v((x, y, z), o: (0, 0)) = (o.at(0) + 2.4 * (y - 0.45 * x), o.at(1) + 2.4 * (z - 0.38 * x))
  let vertices = ()
  for x in (0, 1) { for y in (0, 1) { for z in (0, 1) { vertices.push((x, y, z)) } } }
  let cubo(o) = for p in vertices {
    for i in range(3) {
      if p.at(i) == 0 {
        let q = p
        q.at(i) = 1
        line(v(p, o: o), v(q, o: o), stroke: if p == (0, 0, 0) { guia } else { eje })
      }
    }
  }
  let plano-de(ps, o) = line(..ps.map(p => v(p, o: o)), close: true, fill: acento.transparentize(70%), stroke: objeto)
  let casos = (
    ($(100)$, ((1, 0, 0), (1, 1, 0), (1, 1, 1), (1, 0, 1))),
    ($(110)$, ((1, 0, 0), (0, 1, 0), (0, 1, 1), (1, 0, 1))),
    ($(111)$, ((1, 0, 0), (0, 1, 0), (0, 0, 1))),
  )
  for (i, (titulo, ps)) in casos.enumerate() {
    let o = (4.6 * i, 0)
    cubo(o)
    plano-de(ps, o)
    for p in vertices { punto(v(p, o: o)) }
    punto(v((0.5, 0.5, 0.5), o: o), color: calido, radio: 0.1)
    content(suma(o, (0.6, -1.6)), titulo)
  }
})
