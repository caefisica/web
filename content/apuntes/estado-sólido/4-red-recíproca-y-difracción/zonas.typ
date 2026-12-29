#import "/assets/typst/figura.typ": *
#show: figura

// First Brillouin zones of the simple cubic and the bcc lattices, in units of
// 2 pi / a and at the same scale: a cube and a rhombic dodecahedron.

#let (giro, alto) = (28deg, 18deg)

#let producto(u, v) = u.zip(v).map(((s, t)) => s * t).sum()

#let proyecta((x, y, z)) = {
  let lado = -x * calc.sin(giro) + y * calc.cos(giro)
  let fondo = x * calc.cos(giro) + y * calc.sin(giro)
  (2.4 * lado, 2.4 * (z * calc.cos(alto) - fondo * calc.sin(alto)))
}

#let mira = (calc.cos(giro) * calc.cos(alto), calc.sin(giro) * calc.cos(alto), calc.sin(alto))

/// A convex solid from its corners and its faces, each a pair (normal, height).
#let solido(centro, esquinas, caras) = {
  let en-cara(v) = caras.enumerate().filter(((_, (n, d))) => calc.abs(producto(n, v) - d) < 0.001).map(((i, _)) => i)

  for (i, a) in esquinas.enumerate() {
    for b in esquinas.slice(i + 1) {
      let comunes = en-cara(a).filter(c => c in en-cara(b))
      if comunes.len() < 2 { continue }

      let de-frente = comunes.any(c => producto(caras.at(c).at(0), mira) > 0)
      cetz.draw.line(
        suma(centro, proyecta(a)), suma(centro, proyecta(b)),
        stroke: if de-frente { 1.1pt + tinta } else { (paint: tenue, thickness: 0.6pt, dash: "dashed") },
      )
    }
  }
}

#let signos = (1, -1)
#let ejes(d) = signos.map(s => ((s * d, 0, 0), (0, s * d, 0), (0, 0, s * d))).join()
#let vertices-cubo = signos.map(a => signos.map(b => signos.map(c => (a / 2, b / 2, c / 2))).join()).join()
#let diagonales = signos.map(a => signos.map(b => ((a, b, 0), (a, 0, b), (0, a, b))).join()).join()

#lienzo({
  solido((0, 0), vertices-cubo, ejes(1).map(n => (n, 0.5)))
  solido((5.6, 0), vertices-cubo + ejes(1), diagonales.map(n => (n, 1)))

  for (x, nombre) in ((0, [Cúbica simple]), (5.6, [Centrada en el cuerpo])) {
    cetz.draw.circle((x, 0), radius: 0.07, fill: calido, stroke: none)
    rotulo((x, 0), text(fill: calido)[$Gamma$], ancla: "west", sep: 0.12)
    rotulo((x, -2.7), nombre, ancla: "north")
  }
})
