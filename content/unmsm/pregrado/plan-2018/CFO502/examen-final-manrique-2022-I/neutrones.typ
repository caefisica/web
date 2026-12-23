#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let e = 1.5
  let q((x, y)) = (e * x, e * y)
  rect(q((0, -1.2)), q((5, 2.7)), fill: relleno, stroke: none)
  for x in (0, 5) { line(q((x, -1.2)), q((x, 2.7)), stroke: borde) }
  let ps = ((0, 0), (1, 0), (1.8, -0.6), (2.47, 0.18), (3.36, 0.62), (2.81, 1.46), (3.6, 2.1), (4.33, 1.38), (4.8, 0.45)).map(q)
  flecha(q((-0.7, 0)), ps.at(0), grosor: 0.9pt)
  for (i, (a, b)) in ps.zip(ps.slice(1)).enumerate() {
    flecha(a, b, color: acento, grosor: 1.1pt)
    let lado = if i == 1 { -90deg } else { 90deg }
    content(polar(0.24, rumbo(a, b) + lado, desde: entre(a, b, 0.5)), text(size: 0.85em, $1$))
  }
  for a in ps.slice(1) { punto(a, radio: 0.08) }
  line(ps.at(1), suma(ps.at(1), (1.5, 0)), stroke: guia)
  line(ps.at(2), suma(ps.at(2), (1.5, 0)), stroke: guia)
  line(ps.at(3), suma(ps.at(3), (1.2, 0)), stroke: guia)
  angulo(ps.at(1), rumbo(ps.at(1), ps.at(2)), 0deg, radio: 0.7, nombre: $theta_1$, sep: 0.28)
  angulo(ps.at(2), 0deg, rumbo(ps.at(2), ps.at(3)), radio: 0.6, nombre: $theta_2$, sep: 0.3)
  rotulo(q((0, 1.9)), align(right)[Lado de \ la entrada], ancla: "east", sep: 0.25)
  rotulo(q((5, 0.2)), [Lado de \ la salida], ancla: "west", sep: 0.25)
})
