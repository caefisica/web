#import "/assets/typst/figura.typ": *
#show: figura

// The bands of a weak potential in one dimension, drawn over all k and folded
// into the first zone. k is in units of pi / a and E in units of the free
// energy at k = 1. |V_G| is the same for every G.
#let v = 0.28

/// What the wave k - 2m, the partner at the border m, adds to the free energy.
#let cambio(k, m) = {
  let (propia, otra) = (k * k, calc.pow(k - 2 * m, 2))
  let mitad = calc.sqrt(calc.pow((propia - otra) / 2, 2) + v * v)
  (propia + otra) / 2 + (if k > m { mitad } else { -mitad }) - propia
}
#let energia(k) = {
  let k = calc.abs(k)
  k * k + range(1, 5).map(m => cambio(k, m)).sum()
}

#let bandas = (acento, calido, tinta)
#let corte = 0.0001
#let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")

#let extendido = plano((-3, 3), (-0.3, 9), ancho: 7.2, alto: 5)
#let reducido = plano((-1, 1), (-0.3, 9), ancho: 2.4, alto: 5, origen: (9, 0))

#lienzo({
  marco(
    extendido, nombres: ($k$, $E$), rejilla: false,
    xs: ((-3, $-3 pi\/a$), (-1, $-pi\/a$), (1, $pi\/a$), (3, $3 pi\/a$)),
  )
  marco(reducido, nombres: ($k$, $E$), rejilla: false, xs: ((-1, $-pi\/a$), (1, $pi\/a$)))

  for borde in (-2, -1, 1, 2) {
    cetz.draw.line(en(extendido, borde, 0), en(extendido, borde, 9), stroke: guia)
  }
  for borde in (-1, 1) {
    cetz.draw.line(en(reducido, borde, 0), en(reducido, borde, 9), stroke: guia)
  }

  for (n, color) in bandas.enumerate() {
    let (desde, hasta) = (n + corte, n + 1 - corte)
    traza(extendido, energia, desde, hasta, trazo: color + 1.6pt)
    traza(extendido, energia, -hasta, -desde, trazo: color + 1.6pt)

    // The piece of band n + 1 moves by the even number that lands it in the zone.
    let salto = 2 * calc.quo(n + 1, 2)
    traza(reducido, k => energia(k + salto), desde - salto, hasta - salto, trazo: color + 1.6pt)
    traza(reducido, k => energia(k - salto), salto - hasta, salto - desde, trazo: color + 1.6pt)
  }
})
