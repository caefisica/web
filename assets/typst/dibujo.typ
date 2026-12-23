// The parts that the figures of content/ share: strokes, arrows, angles, axes,
// views in space and the bodies of a mechanics problem. figura.typ exports
// them all. Every function draws inside `cetz.canvas`, points are `(x, y)`
// number pairs, and angles are measured from +x, counterclockwise.

#import "@preview/cetz:0.5.3"
#import "colores.typ": *

// Strokes.
#let eje = (paint: tinta, thickness: 0.6pt) // axes, arcs and dimensions
#let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed") // construction and hidden lines
#let borde = (paint: tinta, thickness: 0.9pt) // the outline of a body
#let objeto = (paint: acento, thickness: 1.4pt) // what the figure is about
#let segundo = (paint: calido, thickness: 1.4pt) // a second object

// The fill of a body.
#let relleno = acento.transparentize(85%)

#let punta(color, escala: 0.8) = (end: "stealth", fill: color, stroke: color + 0.6pt, scale: escala)

// Points.
#let suma((x, y), (dx, dy)) = (x + dx, y + dy)
#let polar(r, a, desde: (0, 0)) = suma(desde, (r * calc.cos(a), r * calc.sin(a)))
/// The point at the fraction `t` of the way from `a` to `b`.
#let entre(a, b, t) = (a.at(0) + t * (b.at(0) - a.at(0)), a.at(1) + t * (b.at(1) - a.at(1)))
#let distancia(a, b) = calc.sqrt(calc.pow(b.at(0) - a.at(0), 2) + calc.pow(b.at(1) - a.at(1), 2))
/// The direction from `a` to `b`.
#let rumbo(a, b) = calc.atan2(b.at(0) - a.at(0), b.at(1) - a.at(1))
/// The points `f(t)` for `t` from `desde` to `hasta`: `line(..puntos(f, 0, 1))`.
#let puntos(f, desde, hasta, n: 90) = range(n + 1).map(i => f(desde + (hasta - desde) * i / n))

/// A smooth curve through the points `ps`, as the list of its points.
#let suave(ps, cerrada: false, n: 14) = {
  let k = ps.len()
  let q(i) = if cerrada { ps.at(calc.rem(i + k, k)) } else { ps.at(calc.clamp(i, 0, k - 1)) }
  let tramo(i) = range(n).map(j => {
    let t = j / n
    let (a, b, c, d) = (q(i - 1), q(i), q(i + 1), q(i + 2))
    range(2).map(e => 0.5 * (
      2 * b.at(e) + (c.at(e) - a.at(e)) * t
      + (2 * a.at(e) - 5 * b.at(e) + 4 * c.at(e) - d.at(e)) * t * t
      + (3 * b.at(e) - a.at(e) - 3 * c.at(e) + d.at(e)) * t * t * t
    ))
  })
  range(if cerrada { k } else { k - 1 }).map(tramo).join() + (if cerrada { ps.first() } else { ps.last() },)
}

/// A curve through `ps` that ends in an arrow head.
#let curva-flecha(ps, color: tinta, grosor: 0.6pt, escala: 0.7) = {
  // The head needs a straight end longer than itself to point along the curve.
  let i = ps.len() - 2
  while i > 0 and distancia(ps.at(i), ps.last()) < 0.22 * escala { i -= 1 }
  cetz.draw.line(..ps.slice(0, i + 1), stroke: color + grosor)
  cetz.draw.line(ps.at(i), ps.last(), stroke: color + grosor, mark: punta(color, escala: escala))
}

/// A path through `ps` with an arrow head halfway, for the sense of travel.
#let recorrido(ps, color: acento, grosor: 1.4pt, mitad: 0.5) = {
  cetz.draw.line(..ps, stroke: color + grosor)
  let largos = ps.zip(ps.slice(1)).map(((a, b)) => distancia(a, b))
  let (resto, i) = (largos.sum() * mitad, 0)
  while resto > largos.at(i) and i < largos.len() - 1 { resto -= largos.at(i); i += 1 }
  let r = rumbo(ps.at(i), ps.at(i + 1))
  let q = polar(resto, r, desde: ps.at(i))
  cetz.draw.line(polar(0.1, r + 180deg, desde: q), polar(0.13, r, desde: q), stroke: none, mark: punta(color))
}
/// A wave of `ciclos` periods along the way from `a` to `b`, as a list of points.
#let onda(a, b, ciclos: 6, amplitud: 0.18) = {
  let r = rumbo(a, b)
  puntos(t => polar(amplitud * calc.sin(ciclos * 360deg * t), r + 90deg, desde: entre(a, b, t)), 0, 1, n: 24 * ciclos)
}

/// A label. `ancla` is the side of the label that touches `p`.
#let rotulo(p, cuerpo, ancla: "center", sep: 0.12) = {
  cetz.draw.content(p, cuerpo, anchor: ancla, padding: sep)
}

/// An arrow with its label at the fraction `en` of the way.
#let flecha(a, b, nombre: none, en: 1, ancla: "west", color: tinta, grosor: 0.6pt, sep: 0.12) = {
  cetz.draw.line(a, b, stroke: color + grosor, mark: punta(color))
  if nombre != none { rotulo(entre(a, b, en), nombre, ancla: ancla, sep: sep) }
}

/// A length measured between two points, with its label beside the middle.
#let cota(a, b, nombre, ancla: "south", sep: 0.1) = {
  cetz.draw.line(a, b, stroke: eje, mark: (start: "stealth", end: "stealth", fill: tinta, scale: 0.7))
  rotulo(entre(a, b, 0.5), nombre, ancla: ancla, sep: sep)
}

/// The arc of an angle, with its label `sep` beyond the middle of the arc.
#let angulo(centro, desde, hasta, radio: 0.8, nombre: none, sep: 0.32, color: tinta, flecha: false) = {
  let arco = puntos(a => polar(radio, a, desde: centro), desde, hasta, n: 40)
  if flecha { curva-flecha(arco, color: color) } else { cetz.draw.line(..arco, stroke: color + 0.6pt) }
  if nombre != none {
    cetz.draw.content(polar(radio + sep, (desde + hasta) / 2, desde: centro), nombre)
  }
}

/// The axes of a plane. `x` and `y` are the ends of each axis; an axis points
/// to its second end.
#let ejes(x, y, nombres: ($x$, $y$), origen: (0, 0)) = {
  let (ox, oy) = origen
  flecha((ox + x.at(0), oy), (ox + x.at(1), oy), nombre: nombres.at(0), ancla: if x.at(1) > x.at(0) { "west" } else { "east" })
  flecha((ox, oy + y.at(0)), (ox, oy + y.at(1)), nombre: nombres.at(1), ancla: if y.at(1) > y.at(0) { "south" } else { "north" })
}

/// A dot, for a particle or a named point.
#let punto(p, nombre: none, ancla: "west", radio: 0.1, color: tinta, sep: 0.1) = {
  cetz.draw.circle(p, radius: radio, fill: color, stroke: none)
  if nombre != none { rotulo(p, nombre, ancla: ancla, sep: radio + sep) }
}
/// A particle with mass: the warm dot that hangs, slides or orbits.
#let masa(p, nombre: none, ancla: "west", radio: 0.2, sep: 0.1) = punto(p, nombre: nombre, ancla: ancla, radio: radio, color: calido, sep: sep)

// Space. A view maps `(x, y, z)` to the page.

/// y to the right, z up and x toward the reader, down and to the left.
#let oblicua((x, y, z)) = (y - 0.55 * x, z - 0.42 * x)
/// A camera that turns `azimut` from +x toward +y and rises `altura`.
#let camara(azimut, altura) = ((x, y, z)) => (
  -calc.sin(azimut) * x + calc.cos(azimut) * y,
  -calc.sin(altura) * (calc.cos(azimut) * x + calc.sin(azimut) * y) + calc.cos(altura) * z,
)
/// The three axes of a view, each as long as its entry in `largos`.
#let ejes3(vista, largos, nombres: ($x$, $y$, $z$), anclas: ("north-east", "west", "south")) = {
  for i in range(3) {
    let fin = (0, 0, 0)
    fin.at(i) = largos.at(i)
    flecha(vista((0, 0, 0)), vista(fin), nombre: nombres.at(i), ancla: anclas.at(i), sep: 0.08)
  }
}
/// A horizontal ellipse, the way a circle seen from the side is drawn. The far
/// half is dashed when `oculta` is set.
#let anillo(centro, rx, ry, trazo: borde, oculta: false, fondo: none) = {
  if fondo != none { cetz.draw.circle(centro, radius: (rx, ry), fill: fondo, stroke: none) }
  let arco(desde, hasta) = puntos(a => suma(centro, (rx * calc.cos(a), ry * calc.sin(a))), desde, hasta)
  cetz.draw.line(..arco(0deg, 180deg), stroke: if oculta { guia } else { trazo })
  cetz.draw.line(..arco(180deg, 360deg), stroke: trazo)
}
/// A curved arrow around a vertical axis.
#let giro(centro, rx, ry: auto, nombre: none, ancla: "west", desde: 150deg, hasta: 390deg, color: tinta) = {
  let alto = if ry == auto { 0.32 * rx } else { ry }
  let p(a) = suma(centro, (rx * calc.cos(a), alto * calc.sin(a)))
  curva-flecha(puntos(p, desde, hasta, n: 60), color: color, grosor: 0.8pt)
  if nombre != none { rotulo(suma(centro, (if ancla == "east" { -rx } else { rx }, 0)), nombre, ancla: ancla, sep: 0.15) }
}

// Mechanics.

/// A fixed wall, floor or ceiling from `a` to `b`, hatched on its left side.
#let apoyo(a, b, fondo: 0.25, paso: 0.22) = {
  let (l, r) = (distancia(a, b), rumbo(a, b))
  let q(s, n) = suma(polar(s, r, desde: a), polar(n, r + 90deg))
  let n = calc.max(1, int(calc.round(l / paso)))
  for i in range(n) {
    let s = (i + 0.5) * l / n
    cetz.draw.line(q(s - 0.1, 0), q(s + 0.1, fondo), stroke: tenue + 0.5pt)
  }
  cetz.draw.line(a, b, stroke: borde)
}
#let techo(centro, ancho: 3) = apoyo(suma(centro, (-ancho / 2, 0)), suma(centro, (ancho / 2, 0)))
#let suelo(a, largo) = apoyo(suma(a, (largo, 0)), a)

/// A spring: a zigzag between two straight ends.
#let resorte(a, b, vueltas: 7, radio: 0.2, cabo: 0.3, trazo: borde) = {
  let (l, r) = (distancia(a, b), rumbo(a, b))
  let q(s, n) = suma(polar(s, r, desde: a), polar(n, r + 90deg))
  let paso = (l - 2 * cabo) / (2 * vueltas)
  let dientes = range(2 * vueltas).map(i => q(cabo + (i + 0.5) * paso, if calc.even(i) { radio } else { -radio }))
  cetz.draw.line(a, q(cabo, 0), ..dientes, q(l - cabo, 0), b, stroke: trazo + (join: "round"))
}

/// A block centred on `centro`, turned by `giro`.
#let bloque(centro, ancho, alto, nombre: none, giro: 0deg, trazo: borde, color: relleno) = {
  let q(x, y) = suma(centro, (x * calc.cos(giro) - y * calc.sin(giro), x * calc.sin(giro) + y * calc.cos(giro)))
  let (w, h) = (ancho / 2, alto / 2)
  let esquinas = (q(-w, -h), q(w, -h), q(w, h), q(-w, h))
  cetz.draw.line(..esquinas, close: true, fill: fondo, stroke: none)
  cetz.draw.line(..esquinas, close: true, fill: color, stroke: trazo)
  if nombre != none { cetz.draw.content(centro, nombre) }
}

/// A block that rests on a slope: `p` is the middle of its base.
#let sobre(p, giro, ancho, alto, ..resto) = bloque(polar(alto / 2, giro + 90deg, desde: p), ancho, alto, giro: giro, ..resto)

/// A pulley and its axle.
#let polea(centro, radio) = {
  cetz.draw.circle(centro, radius: radio, fill: fondo, stroke: none)
  cetz.draw.circle(centro, radius: radio, fill: relleno, stroke: borde)
  cetz.draw.circle(centro, radius: 0.06, fill: tinta, stroke: none)
}

// Fluids.

#let agua = acento.transparentize(80%)
#let aceite = calido.transparentize(80%)

/// An open vessel whose lower left corner is `p`, filled up to `nivel`.
#let recipiente(p, ancho, alto, nivel, color: agua) = {
  let q(x, y) = suma(p, (x, y))
  cetz.draw.rect(p, q(ancho, nivel), fill: color, stroke: none)
  cetz.draw.line(q(0, nivel), q(ancho, nivel), stroke: acento + 0.9pt)
  cetz.draw.line(q(0, alto), p, q(ancho, 0), q(ancho, alto), stroke: borde)
}

/// The arrow of gravity.
#let gravedad(p, largo: 1, nombre: $arrow(g)$) = flecha(p, suma(p, (0, -largo)), nombre: nombre, en: 0.5)
