#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // x comes toward the reader, y goes right and z up.
  let v((x, y, z), o: (0, 0)) = (o.at(0) + 1.9 * (y - 0.45 * x), o.at(1) + 1.9 * (z - 0.38 * x))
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
  let ejes-de(o, largos, atras: (0, 0, 0)) = for (i, n) in ($x$, $y$, $z$).enumerate() {
    let (a, b) = ((0, 0, 0), (0, 0, 0))
    a.at(i) = -atras.at(i)
    b.at(i) = largos.at(i)
    flecha(v(a, o: o), v(b, o: o), nombre: n, ancla: ("north-east", "west", "south").at(i), sep: 0.08)
  }
  let corte(p, o, n, ancla) = punto(v(p, o: o), nombre: n, ancla: ancla)
  let a = (0, 0)
  ejes-de(a, (2.6, 1.6, 2.4))
  plano-de(((2, 0, 0), (0, 1, 0), (0, 0, 2)), a)
  corte((2, 0, 0), a, $2a$, "south-east")
  corte((0, 1, 0), a, $a$, "north")
  corte((0, 0, 2), a, $2a$, "east")
  let b = (6.5, 0)
  cubo(b)
  ejes-de(b, (1.6, 1.5, 1.5))
  plano-de(((0, 0, 1), (0, 1, 0), (1, 1, 0), (1, 0, 1)), b)
  corte((0, 0, 1), b, $a$, "south-east")
  corte((0, 1, 0), b, $a$, "south-west")
  corte((1, 0, 0), b, $a$, "north-west")
  let c = (0, -7.8)
  ejes-de(c, (1.3, 3.4, 2.4))
  plano-de(((0.5, 0, 0), (0, 3, 0), (0, 0, 2)), c)
  corte((0.5, 0, 0), c, $a \/ 2$, "south-east")
  corte((0, 3, 0), c, $3a$, "north")
  corte((0, 0, 2), c, $2a$, "east")
  let d = (10.4, -7.8)
  ejes-de(d, (1.6, 1.1, 1.5), atras: (0, 1.4, 0))
  plano-de(((1, 0, 0), (0, -1, 0), (0, 0, 1)), d)
  corte((1, 0, 0), d, $a$, "north-west")
  corte((0, -1, 0), d, $-a$, "south-east")
  corte((0, 0, 1), d, $a$, "west")
  for (p, t) in (((-1.8, 4.9), [(a)]), ((5, 4.9), [(b)]), ((-1.8, -2.9), [(c)]), ((8, -2.9), [(d)])) { content(p, t) }
})
