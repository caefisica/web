#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// First Brillouin zone of the fcc lattice: a truncated octahedron. Its corners
// are the permutations of (0, 1/2, 1) with every sign, in units of 2 pi / a.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (giro, alto) = (25deg, 18deg)
  let p((x, y, z)) = {
    let u = -x * calc.sin(giro) + y * calc.cos(giro)
    let w = x * calc.cos(giro) + y * calc.sin(giro)
    (2.5 * u, 2.5 * (z * calc.cos(alto) - w * calc.sin(alto)))
  }
  let hondo((x, y, z)) = (x * calc.cos(giro) + y * calc.sin(giro)) * calc.cos(alto) + z * calc.sin(alto)
  let signos = (1, -1)
  let esquinas = ()
  for a in signos { for b in signos {
    for (i, j) in ((0, 1), (1, 0), (0, 2), (2, 0), (1, 2), (2, 1)) {
      let v = (0, 0, 0)
      v.at(i) = a * 0.5
      v.at(j) = b * 1.0
      esquinas.push(v)
    }
  } }
  // The outward normals of the faces: 6 squares and 8 hexagons.
  let caras = ()
  for s in signos { caras += (((s, 0, 0), 1), ((0, s, 0), 1), ((0, 0, s), 1)) }
  for a in signos { for b in signos { for c in signos { caras.push(((a, b, c), 1.5)) } } }
  let punto(u, v) = u.zip(v).map(((s, t)) => s * t).sum()
  let en(v) = caras.enumerate().filter(((_, (n, d))) => calc.abs(punto(n, v) - d) < 0.001).map(((i, _)) => i)
  let visible = caras.map(((n, _)) => hondo(n) > 0)
  for (i, a) in esquinas.enumerate() {
    for b in esquinas.slice(i + 1) {
      let comunes = en(a).filter(c => c in en(b))
      if comunes.len() < 2 { continue }
      let frente = comunes.any(c => visible.at(c))
      line(p(a), p(b), stroke: if frente { 1.1pt + tinta } else { (paint: tenue, thickness: 0.6pt, dash: "dashed") })
    }
  }
  let puntos = (
    G: (0, 0, 0), X: (0, 1, 0), W: (0.5, 1, 0), L: (0.5, 0.5, 0.5), K: (0.75, 0.75, 0),
  )
  let camino = ("L", "G", "X", "W", "K", "G")
  line(..camino.map(n => p(puntos.at(n))), stroke: 1.4pt + acento)
  for (n, lado) in (G: "east", X: "west", W: "north-west", L: "south", K: "north") {
    let q = p(puntos.at(n))
    circle(q, radius: 0.07, fill: calido, stroke: none)
    content(q, text(fill: calido)[#if n == "G" { $Gamma$ } else { $upright(#n)$ }], anchor: lado, padding: 0.14)
  }
})
