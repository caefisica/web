// The parts of an electric circuit. A figure imports this file after
// figura.typ. Every part goes from `a` to `b` with its own wires, so the ends
// of one part are the corners of the circuit. `nombre` is its label and
// `ancla` the side of the label that touches the part.

#import "@preview/cetz:0.5.3"
#import "colores.typ": *
#import "dibujo.typ": *

#let hilo = borde + (join: "round")
#let placa = (paint: tinta, thickness: 1.4pt)
#let gruesa = (paint: tinta, thickness: 2.8pt)

/// A wire through the points `ps`.
#let cable(..ps) = cetz.draw.line(..ps, stroke: hilo)
/// The dot where wires join.
#let nodo(..ps) = for p in ps.pos() { cetz.draw.circle(p, radius: 0.075, fill: tinta, stroke: none) }
/// An open terminal.
#let borne(p, nombre: none, ancla: "east") = {
  cetz.draw.circle(p, radius: 0.08, fill: fondo, stroke: borde)
  if nombre != none { rotulo(p, nombre, ancla: ancla, sep: 0.2) }
}
#let tierra(p) = {
  let (x, y) = p
  cable(p, (x, y - 0.25))
  for (i, w) in (0.26, 0.16, 0.06).enumerate() {
    let h = y - 0.25 - 0.1 * i
    cetz.draw.line((x - w, h), (x + w, h), stroke: placa)
  }
}

// A part of length `largo` halfway between `a` and `b`, with its wires.
// `cuerpo` receives `q(s, n)`: the point `s` along the way from the middle and
// `n` to its left. `medio` is half the width of the part.
#let pieza(a, b, largo, medio, nombre, ancla, cuerpo) = {
  let (r, m) = (rumbo(a, b), entre(a, b, 0.5))
  let q(s, n) = suma(polar(s, r, desde: m), polar(n, r + 90deg))
  cable(a, q(-largo / 2, 0))
  cable(q(largo / 2, 0), b)
  cuerpo(q)
  if nombre != none {
    let lado = if ancla == auto { if calc.abs(b.at(0) - a.at(0)) > calc.abs(b.at(1) - a.at(1)) { "south" } else { "west" } } else { ancla }
    rotulo(m, nombre, ancla: lado, sep: medio + 0.12)
  }
}

#let resistencia(a, b, nombre: none, ancla: auto) = pieza(a, b, 0.96, 0.15, nombre, ancla, q => cetz.draw.line(
  q(-0.48, 0), ..range(6).map(i => q(-0.4 + 0.16 * i, if calc.even(i) { 0.15 } else { -0.15 })), q(0.48, 0),
  stroke: hilo,
))
#let condensador(a, b, nombre: none, ancla: auto) = pieza(a, b, 0.16, 0.32, nombre, ancla, q => {
  for s in (-0.08, 0.08) { cetz.draw.line(q(s, -0.32), q(s, 0.32), stroke: placa) }
})
#let bobina(a, b, nombre: none, ancla: auto) = pieza(a, b, 1.2, 0.18, nombre, ancla, q => cetz.draw.line(
  ..range(4).map(i => puntos(t => q(-0.45 + 0.3 * i - 0.15 * calc.cos(t), 0.2 * calc.sin(t)), 0deg, 180deg, n: 16)).join(),
  stroke: hilo,
))
#let impedancia(a, b, nombre: none, ancla: auto) = pieza(a, b, 0.9, 0.2, nombre, ancla, q => cetz.draw.line(
  q(-0.45, -0.18), q(0.45, -0.18), q(0.45, 0.18), q(-0.45, 0.18), close: true, stroke: hilo,
))

/// A cell, or a battery of `celdas`. The long plate, on the side of `a`, is
/// the positive one.
#let pila(a, b, nombre: none, ancla: auto, celdas: 1, signos: false) = {
  let largo = 0.32 * celdas - 0.16
  pieza(a, b, largo, 0.34, nombre, ancla, q => {
    for i in range(celdas) {
      let s = -largo / 2 + 0.32 * i
      cetz.draw.line(q(s, -0.34), q(s, 0.34), stroke: placa)
      cetz.draw.line(q(s + 0.16, -0.17), q(s + 0.16, 0.17), stroke: gruesa)
    }
    if signos {
      cetz.draw.content(q(-largo / 2 - 0.2, 0.3), text(size: 0.75em, $+$))
      cetz.draw.content(q(largo / 2 + 0.2, 0.3), text(size: 0.75em, $-$))
    }
  })
}

// Parts inside a circle.
#let redonda(a, b, nombre, ancla, color, dentro) = pieza(a, b, 0.7, 0.35, nombre, ancla, q => {
  cetz.draw.circle(q(0, 0), radius: 0.35, fill: color, stroke: borde)
  dentro(q)
})
/// A voltage source. `a` is its positive end.
#let fuente(a, b, nombre: none, ancla: auto) = redonda(a, b, nombre, ancla, none, q => {
  cetz.draw.content(q(-0.17, 0), text(size: 0.8em, $+$))
  cetz.draw.content(q(0.17, 0), text(size: 0.8em, $-$))
})
/// A current source that pushes the current from `a` to `b`.
#let fuente-corriente(a, b, nombre: none, ancla: auto) = redonda(a, b, nombre, ancla, none, q => flecha(q(-0.22, 0), q(0.22, 0)))
/// A source of a square wave.
#let fuente-cuadrada(a, b, nombre: none, ancla: auto) = redonda(a, b, nombre, ancla, none, q => {
  let m = q(0, 0)
  cetz.draw.line(..((-0.2, 0), (-0.2, 0.14), (0, 0.14), (0, -0.14), (0.2, -0.14), (0.2, 0)).map(d => suma(m, d)), stroke: borde)
})
/// A meter: `letra` is V, A or G.
#let medidor(a, b, letra, nombre: none, ancla: auto) = redonda(a, b, nombre, ancla, relleno, q => cetz.draw.content(q(0, 0), letra))
#let lampara(a, b, nombre: none, ancla: auto) = redonda(a, b, nombre, ancla, calido.transparentize(80%), q => {
  for s in (1, -1) { cetz.draw.line(q(-0.247, -0.247 * s), q(0.247, 0.247 * s), stroke: borde) }
})

/// An open switch, hinged on the side of `b`.
#let interruptor(a, b, nombre: none, ancla: auto) = pieza(a, b, 0.7, 0.4, nombre, ancla, q => {
  cetz.draw.line(q(0.35, 0), q(-0.25, 0.42), stroke: hilo)
})

/// A diode that conducts from `a` to `b`.
#let diodo(a, b, nombre: none, ancla: auto, zener: false) = pieza(a, b, 0.36, 0.2, nombre, ancla, q => {
  cetz.draw.line(q(-0.18, 0.2), q(-0.18, -0.2), q(0.18, 0), close: true, fill: relleno, stroke: hilo)
  let barra = if zener { (q(0.28, 0.3), q(0.18, 0.2), q(0.18, -0.2), q(0.08, -0.3)) } else { (q(0.18, 0.2), q(0.18, -0.2)) }
  cetz.draw.line(..barra, stroke: placa)
})

/// An amplifier whose output is the point `p`. Its input is `1.5` to the left.
#let amplificador(p, nombre: none) = {
  cetz.draw.line(p, suma(p, (-1.5, 0.9)), suma(p, (-1.5, -0.9)), close: true, fill: relleno, stroke: hilo)
  if nombre != none { cetz.draw.content(suma(p, (-1, 0)), nombre) }
}
/// An operational amplifier whose output is the point `p`. Its inputs are
/// `1.5` to the left, `0.45` above and below; the inverting one is above
/// unless `invertido` is set.
#let opamp(p, invertido: false) = {
  amplificador(p)
  let (alta, baja) = if invertido { ($+$, $-$) } else { ($-$, $+$) }
  cetz.draw.content(suma(p, (-1.28, 0.45)), text(size: 0.8em, alta))
  cetz.draw.content(suma(p, (-1.28, -0.45)), text(size: 0.8em, baja))
}

/// The dial of an analog meter from 0 to `fin`, with a long mark every `mayor`,
/// a short one every `menor` and the needle on `valor`.
#let esfera-de-aguja(fin, mayor, menor, valor, unidad) = {
  let g(v) = 145deg - 110deg * v / fin
  cetz.draw.line(..puntos(a => polar(3, a), g(0), g(fin)), stroke: placa)
  for i in range(int(calc.round(fin / menor)) + 1) {
    let v = i * menor
    let larga = calc.abs(calc.rem(v + mayor / 2, mayor) - mayor / 2) < menor / 2
    cetz.draw.line(polar(3, g(v)), polar(if larga { 3.4 } else { 3.2 }, g(v)), stroke: if larga { placa } else { eje })
    if larga { cetz.draw.content(polar(3.72, g(v)), $#v$) }
  }
  cetz.draw.content((0, 1.6), text(size: 1.2em, unidad))
  cetz.draw.line((0, 0), polar(3.3, g(valor)), stroke: calido + 1.8pt)
  punto((0, 0), radio: 0.2)
}
