#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let vista(q) = camara(35deg, 20deg)(q.map(c => 2 * c))
  let fino(color) = (paint: color, thickness: 0.6pt)
  let circulo(r, z, trazo) = line(..puntos(t => vista((r * calc.cos(t), r * calc.sin(t), z)), 0deg, 360deg), stroke: trazo)
  ejes3(vista, (1.7, 1.7, 2.5))
  for i in range(16) {
    let t = i * 22.5deg
    line(vista((0, 0, 0)), vista((calc.cos(t), calc.sin(t), 1)), stroke: fino(acento))
    line(..puntos(h => vista((calc.cos(t) * calc.cos(h), calc.sin(t) * calc.cos(h), 1 + calc.sin(h))), 0deg, 90deg, n: 30), stroke: fino(calido))
  }
  for r in (0.25, 0.5, 0.75) { circulo(r, r, fino(acento)) }
  for h in (22.5deg, 45deg, 67.5deg) { circulo(calc.cos(h), 1 + calc.sin(h), fino(calido)) }
  circulo(1, 1, borde)
  // The height of the top and of the edge, beside the solid.
  for (z, x) in ((1, 1.0), (2, 0)) {
    let q = vista((0, 0, z))
    line((q.at(0) - 2 * x, q.at(1)), (-2.7, q.at(1)), stroke: guia)
    rotulo((-2.7, q.at(1)), $z = #z$, ancla: "east")
  }
})
