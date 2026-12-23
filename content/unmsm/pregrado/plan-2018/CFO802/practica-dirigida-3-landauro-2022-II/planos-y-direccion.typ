#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // x comes toward the reader, y goes right and z up.
  let v((x, y, z), o: (0, 0)) = (o.at(0) + 2.1 * (y - 0.45 * x), o.at(1) + 2.1 * (z - 0.38 * x))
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
  cubo(a)
  ejes-de(a, (1.6, 1.5, 1.4))
  plano-de(((0, 1, 0), (1, 1, 0), (1, 1, 1), (0, 1, 1)), a)
  corte((0, 1, 0), a, $a$, "south-west")
  let b = (6.4, 0)
  cubo(b)
  ejes-de(b, (1.6, 1.5, 1.4))
  flecha(v((0, 0, 0), o: b), v((0, 1, 0), o: b), color: calido, grosor: 2.2pt)
  rotulo(v((0, 1, 0), o: b), $a$, ancla: "south-west")
  let c = (0, -6)
  cubo(c)
  ejes-de(c, (1.6, 1.5, 1.4))
  plano-de(((0.5, 0, 0), (0.5, 1, 0), (0, 1, 1 / 3), (0, 0, 1 / 3)), c)
  corte((0.5, 0, 0), c, $a \/ 2$, "south-east")
  corte((0, 0, 1 / 3), c, $a \/ 3$, "south-east")
  let d = (6.4, -5.4)
  ejes-de(d, (1.3, 1.5, 0.9), atras: (1.4, 0, 1.3))
  plano-de(((-1, 0, 0), (0, 1, 0), (0, 0, -1)), d)
  corte((-1, 0, 0), d, $-a$, "south-east")
  corte((0, 1, 0), d, $a$, "south")
  corte((0, 0, -1), d, $-a$, "east")
  for (p, t) in (((-1.4, 3.2), $(010)$), ((5, 3.2), $[010]$), ((-1.4, -2.8), $(203)$), ((5, -2.8), $(overline(1) 1 overline(1))$)) { content(p, t) }
})
