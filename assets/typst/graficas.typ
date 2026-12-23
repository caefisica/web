// The parts of a plot: a frame with its scale, curves and shaded areas.
// figura.typ exports them all. A plot starts with `plano`, and every other
// function takes that value first and works in the units of the axes.

#import "@preview/cetz:0.5.3"
#import "colores.typ": *
#import "dibujo.typ": *

/// The scale of a plot: the ranges of both axes and its size in the canvas.
/// `origen` is the lower left corner, for figures with more than one plot.
#let plano(x, y, ancho: 8, alto: 5, origen: (0, 0)) = (x: x, y: y, ancho: ancho, alto: alto, origen: origen)
/// The place in the canvas of the point `(x, y)` of the plot.
#let en(p, x, y) = suma(p.origen, (
  (x - p.x.at(0)) / (p.x.at(1) - p.x.at(0)) * p.ancho,
  (y - p.y.at(0)) / (p.y.at(1) - p.y.at(0)) * p.alto,
))

/// A number with a decimal comma.
#let numero(n) = {
  let s = str(calc.abs(n)).replace(".", ",")
  if n < 0 { $-#s$ } else { $#s$ }
}

/// The grid, the axes and their numbers. An entry of `xs` or `ys` is a number,
/// or a pair `(number, label)`. The axes cross at zero, or at the lower left
/// corner when zero is out of range. The numbers stay at the edge of the plot,
/// away from the curves.
#let marco(p, xs: (), ys: (), nombres: ($x$, $y$), rejilla: true) = {
  import cetz.draw: *
  let par(m) = if type(m) == array { m } else { (m, numero(m)) }
  let cruce(r) = if r.at(0) <= 0 and r.at(1) >= 0 { 0 } else { r.at(0) }
  let (x0, x1) = p.x
  let (y0, y1) = p.y
  let fina = (paint: tenue.transparentize(75%), thickness: 0.5pt)
  for (v, nombre) in xs.map(par) {
    if rejilla { line(en(p, v, y0), en(p, v, y1), stroke: fina) } else {
      let q = en(p, v, cruce(p.y))
      line(suma(q, (0, -0.07)), suma(q, (0, 0.07)), stroke: eje)
    }
    rotulo(en(p, v, y0), text(size: 0.85em, nombre), ancla: "north", sep: 0.15)
  }
  for (v, nombre) in ys.map(par) {
    if rejilla { line(en(p, x0, v), en(p, x1, v), stroke: fina) } else {
      let q = en(p, cruce(p.x), v)
      line(suma(q, (-0.07, 0)), suma(q, (0.07, 0)), stroke: eje)
    }
    rotulo(en(p, x0, v), text(size: 0.85em, nombre), ancla: "east", sep: 0.15)
  }
  flecha(en(p, x0, cruce(p.y)), suma(en(p, x1, cruce(p.y)), (0.35, 0)), nombre: nombres.at(0), ancla: "west", sep: 0.08)
  flecha(en(p, cruce(p.x), y0), suma(en(p, cruce(p.x), y1), (0, 0.35)), nombre: nombres.at(1), ancla: "south", sep: 0.08)
}

/// The curve `y = f(x)` from `a` to `b`, cut where it leaves the plot.
#let traza(p, f, a, b, trazo: objeto, n: 160) = {
  let (y0, y1) = p.y
  let dentro(q) = q.at(1) >= y0 and q.at(1) <= y1
  // The point between `q`, inside, and `r`, outside, where the curve leaves.
  let borde-de(q, r) = {
    let y = if r.at(1) > y1 { y1 } else { y0 }
    (q.at(0) + (y - q.at(1)) / (r.at(1) - q.at(1)) * (r.at(0) - q.at(0)), y)
  }
  let ps = puntos(x => (x, f(x)), a, b, n: n)
  let tramos = ((),)
  for (i, q) in ps.enumerate() {
    let previo = if i > 0 { ps.at(i - 1) } else { q }
    if dentro(q) {
      if not dentro(previo) { tramos.last().push(borde-de(q, previo)) }
      tramos.last().push(q)
    } else if dentro(previo) {
      tramos.last().push(borde-de(previo, q))
      tramos.push(())
    }
  }
  for t in tramos.filter(t => t.len() > 1) {
    cetz.draw.line(..t.map(q => en(p, ..q)), stroke: trazo)
  }
}

/// The region between `y = f(x)` and `y = g(x)` from `a` to `b`.
#let area(p, f, g, a, b, color: relleno, n: 80) = cetz.draw.line(
  ..puntos(x => en(p, x, f(x)), a, b, n: n),
  ..puntos(x => en(p, x, g(x)), b, a, n: n),
  close: true, fill: color, stroke: none,
)

/// An open point: the end that a curve does not reach.
#let hueco(q, color: acento) = cetz.draw.circle(q, radius: 0.1, fill: fondo, stroke: color + 1.2pt)
