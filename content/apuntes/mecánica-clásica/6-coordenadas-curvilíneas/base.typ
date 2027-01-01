#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The local basis of polar coordinates at two points of a circular path:
// the arrows rotate with the point.
#let radio = 1.5
#let centro = (2.1, 2.1)

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // The axes and the circular path.
  line((0.3, centro.at(1)), (3.95, centro.at(1)), stroke: 0.7pt + tenue, mark: (end: ">"))
  line((centro.at(0), 0.3), (centro.at(0), 3.95), stroke: 0.7pt + tenue, mark: (end: ">"))
  circle(centro, radius: radio, stroke: 0.9pt + tenue)

  // Two points on the path: at 30 degrees and at 105 degrees.
  for (ang, tag) in ((42deg, []), (128deg, [])) {
    let px = centro.at(0) + radio * calc.cos(ang)
    let py = centro.at(1) + radio * calc.sin(ang)
    let ux = calc.cos(ang)
    let uy = calc.sin(ang)

    // The point.
    circle((px, py), radius: 0.055, fill: acento, stroke: none)

    // The radial arrow rho-hat.
    line(
      (px, py),
      (px + 0.75 * ux, py + 0.75 * uy),
      stroke: 1.3pt + acento,
      mark: (end: ">"),
    )
    content(
      (px + 1.0 * ux, py + 1.02 * uy),
      text(fill: acento)[$hat(rho)$],
    )

    // The transverse arrow phi-hat, perpendicular counterclockwise.
    line(
      (px, py),
      (px - 0.75 * uy, py + 0.75 * ux),
      stroke: 1.3pt + calido,
      mark: (end: ">"),
    )
    content(
      (px - 1.02 * uy, py + 1.04 * ux),
      text(fill: calido)[$hat(phi.alt)$],
    )
  }
})
