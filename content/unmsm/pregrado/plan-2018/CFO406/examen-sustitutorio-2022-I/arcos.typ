#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let v(p) = oblicua(p.map(c => 2.6 * c))
  let arco(a, b) = puntos(t => v(range(3).map(i => a.at(i) * calc.cos(t) + b.at(i) * calc.sin(t))), 0deg, 90deg)
  line(v((0, 0, 0)), v((-1.05, 0, 0)), stroke: guia)
  ejes3(v, (1.6, 1.6, 1.4))
  let (a, b, c, d) = ((1, 0, 0), (0, 1, 0), (-1, 0, 0), (0, 0, 1))
  for (p, q) in ((a, b), (b, c), (c, d), (d, a)) { recorrido(arco(p, q)) }
  punto(v(a), nombre: $(a, 0, 0)$, ancla: "east", radio: 0.07)
  punto(v(b), nombre: $(0, a, 0)$, ancla: "north-west", radio: 0.07)
  punto(v(c), nombre: $(-a, 0, 0)$, ancla: "south-west", radio: 0.07)
  punto(v(d), nombre: $(0, 0, a)$, ancla: "south-east", radio: 0.07)
  rotulo(arco(a, b).at(45), $l$, ancla: "north-west")
})
