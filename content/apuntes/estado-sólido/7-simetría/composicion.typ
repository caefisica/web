#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The corners of an equilateral triangle, numbered to follow what each
// operation does. A turn of 120 degrees and then a reflection give another
// reflection.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let r = 1.15
  let sitio(n) = (r * calc.cos(90deg + n * 120deg), r * calc.sin(90deg + n * 120deg))
  // `orden` lists the number at the top, left and right corners. `espejo` is
  // the corner that the drawn mirror goes through.
  let triangulo(x, orden, espejo: none) = {
    let en(n) = { let (a, b) = sitio(n); (x + a, b) }
    line(en(0), en(1), en(2), close: true, stroke: 1.2pt + tinta, fill: tenue.transparentize(90%))
    if espejo != none {
      let (a, b) = sitio(espejo)
      line((x + 1.25 * a, 1.25 * b), (x - 0.95 * a, -0.95 * b), stroke: (paint: calido, thickness: 1.2pt, dash: "dashed"))
    }
    for n in range(3) {
      circle(en(n), radius: 0.24, fill: fondo, stroke: 1pt + acento)
      content(en(n), text(fill: acento)[#orden.at(n)])
    }
  }
  let flecha(x, nombre) = {
    line((x - 0.5, 0.2), (x + 0.5, 0.2), stroke: 1pt + tinta, mark: (end: "stealth", fill: tinta))
    content((x, 0.35), nombre, anchor: "south")
  }

  triangulo(0, (1, 2, 3))
  flecha(1.95, $C_3$)
  triangulo(3.9, (3, 1, 2), espejo: 0)
  flecha(5.85, $sigma_1$)
  triangulo(7.8, (3, 2, 1))
})
