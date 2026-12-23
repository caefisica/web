// Curves on a sphere seen from outside, and the celestial sphere. What faces
// the reader is solid and the far side is dashed. A figure starts with
// `esfera`, and every other function takes that value first. A point of the
// sphere is a unit vector `(x, y, z)`.

#import "@preview/cetz:0.5.3"
#import "colores.typ": *
#import "dibujo.typ": *

/// A sphere on the page. The reader looks from `azimut`, measured from +x
/// toward +y, and `altura` above the plane z = 0.
#let esfera(azimut, altura, radio: 2.5, centro: (0, 0)) = (
  radio: radio,
  centro: centro,
  vista: camara(azimut, altura),
  frente: (calc.cos(altura) * calc.cos(azimut), calc.cos(altura) * calc.sin(azimut), calc.sin(altura)),
)
#let escalar(u, v) = u.zip(v).map(((a, b)) => a * b).sum()
/// The unit vector of a longitude, from +x toward +y, and a latitude.
#let direccion(longitud, latitud) = (
  calc.cos(latitud) * calc.cos(longitud),
  calc.cos(latitud) * calc.sin(longitud),
  calc.sin(latitud),
)
/// The place on the page of the vector `v`.
#let sitio(e, v) = suma(e.centro, (e.vista)(v).map(c => e.radio * c))
#let visible(e, v) = escalar(e.frente, v) >= -0.000001

/// The outline of the sphere.
#let contorno(e, color: none) = cetz.draw.circle(e.centro, radius: e.radio, fill: color, stroke: borde)

/// The curve `f(t)` on the sphere, from `desde` to `hasta`.
#let curva-esfera(e, f, desde, hasta, trazo: borde, n: 120) = {
  let tramos = ()
  for v in puntos(f, desde, hasta, n: n) {
    let (q, cara) = (sitio(e, v), visible(e, v))
    if tramos.len() > 0 and tramos.last().at(0) == cara {
      tramos.last().at(1).push(q)
    } else {
      let previo = if tramos.len() > 0 { (tramos.last().at(1).last(),) } else { () }
      tramos.push((cara, previo + (q,)))
    }
  }
  let oculto = trazo + (thickness: 0.65 * trazo.thickness, dash: "dashed")
  for (cara, ps) in tramos.filter(t => t.at(1).len() > 1) {
    cetz.draw.line(..ps, stroke: if cara { trazo } else { oculto })
  }
}

/// A named point of the sphere, open when it is on the far side.
#let punto-esfera(e, v, nombre: none, color: tinta, sep: 0.35, radio: 0.07, corre: (0, 0)) = {
  let q = sitio(e, v)
  cetz.draw.circle(q, radius: radio, fill: if visible(e, v) { color } else { fondo }, stroke: color + 0.8pt)
  if nombre != none {
    let r = rumbo(e.centro, q)
    cetz.draw.content(suma(polar(sep, r, desde: q), corre), text(color, nombre))
  }
}

// The celestial sphere: x points north, y west and z to the zenith. The
// horizontal system is drawn in `acento` and the equatorial one in `calido`.

/// The direction of an azimuth, from north through east, and an altitude.
#let horizontal(azimut, altura) = direccion(-azimut, altura)
/// The direction of an hour angle and a declination, seen from `latitud`.
#let ecuatorial(horario, declinacion, latitud) = {
  let (a, b, k) = direccion(horario, declinacion)
  let (c, s) = (calc.cos(latitud), calc.sin(latitud))
  (c * k - s * a, b, c * a + s * k)
}
/// The hour angle and the declination of the direction `v`.
#let a-ecuatorial(v, latitud) = {
  let (c, s) = (calc.cos(latitud), calc.sin(latitud))
  (calc.atan2(c * v.at(2) - s * v.at(0), v.at(1)), calc.asin(calc.clamp(c * v.at(0) + s * v.at(2), -1, 1)))
}

/// A view of the celestial sphere from the azimuth `desde`.
#let boveda(desde, radio: 2.5, centro: (0, 0)) = esfera(-desde, 16deg, radio: radio, centro: centro)

/// The parallel of a declination: the path of a star in one day.
#let paralelo(e, declinacion, latitud, trazo: (paint: calido, thickness: 1pt)) = {
  curva-esfera(e, h => ecuatorial(h, declinacion, latitud), 0deg, 360deg, trazo: trazo)
}

/// Horizon, meridian, equator, vertical and polar axis for `latitud`.
#let celeste(e, latitud, cardinales: true, polos: true) = {
  let fina(color) = (paint: color, thickness: 0.6pt)
  cetz.draw.line(..puntos(a => sitio(e, horizontal(a, 0deg)), 0deg, 360deg), fill: relleno, stroke: none)
  contorno(e)
  curva-esfera(e, a => horizontal(a, 0deg), 0deg, 360deg, trazo: (paint: acento, thickness: 1.1pt))
  curva-esfera(e, a => horizontal(0deg, a), 0deg, 360deg, trazo: fina(tinta))
  paralelo(e, 0deg, latitud, trazo: (paint: calido, thickness: 1.1pt))
  cetz.draw.line(sitio(e, (0, 0, -1)), sitio(e, (0, 0, 1)), stroke: fina(tenue))
  let norte = ecuatorial(0deg, 90deg, latitud)
  let sur = norte.map(c => -c)
  cetz.draw.line(sitio(e, norte), sitio(e, sur), stroke: fina(calido))
  let chico(cuerpo) = text(size: 0.9em, cuerpo)
  punto-esfera(e, (0, 0, 1), nombre: chico[Z], sep: 0.3)
  punto-esfera(e, (0, 0, -1), nombre: chico[Nd], sep: 0.32)
  if cardinales {
    for (a, n) in ((0deg, [N]), (90deg, [E]), (180deg, [S]), (270deg, [O])) {
      let v = horizontal(a, 0deg)
      punto-esfera(e, v, nombre: chico(n), color: acento, radio: 0.05, sep: 0.3, corre: (0, if visible(e, v) { -0.15 } else { 0.15 }))
    }
  }
  if polos {
    punto-esfera(e, norte, nombre: chico[PNC], color: calido, sep: 0.55)
    punto-esfera(e, sur, nombre: chico[PSC], color: calido, sep: 0.55)
  }
}

/// A star in the direction `v`, on its vertical circle and its hour circle.
/// The thick arcs go from the zenith and from the elevated pole to the star.
#let astro(e, v, latitud) = {
  let (azimut, altura) = (-calc.atan2(v.at(0), v.at(1)), calc.asin(v.at(2)))
  let (horario, declinacion) = a-ecuatorial(v, latitud)
  let polo = if latitud < 0deg { -90deg } else { 90deg }
  let arco(f, a, b, color, grosor) = curva-esfera(e, f, a, b, trazo: (paint: color, thickness: grosor), n: 60)
  let vertical(h) = horizontal(azimut, h)
  let circulo(d) = ecuatorial(horario, d, latitud)
  arco(vertical, altura, 0deg, acento, 0.8pt)
  arco(circulo, declinacion, 0deg, calido, 0.8pt)
  arco(vertical, 90deg, altura, acento, 1.8pt)
  arco(circulo, polo, declinacion, calido, 1.8pt)
  punto-esfera(e, v, radio: 0.13)
}
