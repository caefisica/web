#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Brewster's angle from air to glass, n = 1.5. Dots are the field normal to the
// page and double arrows the field in it.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let b = calc.atan(1.5)
  let r = 90deg - b
  let largo = 3.4
  let entrada = (-largo * calc.sin(b), largo * calc.cos(b))
  let reflejo = (largo * calc.sin(b), largo * calc.cos(b))
  let refractado = (largo * calc.sin(r), -largo * calc.cos(r))
  let en(p, t) = (p.at(0) * t, p.at(1) * t)
  let flecha(a, b, color) = line(a, b, stroke: 1.2pt + color, mark: (end: "stealth", fill: color))
  let punto(p) = circle(p, radius: 0.08, fill: calido, stroke: none)
  let doble(p, dir) = {
    let (x, y) = p
    let (u, v) = (0.36 * calc.cos(dir), 0.36 * calc.sin(dir))
    line((x - u, y - v), (x + u, y + v), stroke: 1pt + calido, mark: (start: "stealth", end: "stealth", fill: calido, scale: 0.7))
  }

  rect((-3.6, -3.1), (3.6, 0), fill: acento.transparentize(90%), stroke: none)
  line((-3.6, 0), (3.6, 0), stroke: 1pt + tinta)
  line((0, -3), (0, 2.4), stroke: (paint: tenue, thickness: 0.6pt, dash: "dashed"))

  flecha(entrada, (0, 0), acento)
  flecha((0, 0), reflejo, acento)
  flecha((0, 0), refractado, acento)

  for t in (0.85, 0.45) { punto(en(entrada, t)) }
  doble(en(entrada, 0.65), b)
  for t in (0.45, 0.65, 0.85) { punto(en(reflejo, t)) }
  punto(en(refractado, 0.42))
  for t in (0.6, 0.82) { doble(en(refractado, t), r) }

  // The right angle between the reflected and the refracted ray.
  let q = 0.3 / largo
  line(en(reflejo, q), (reflejo.at(0) * q + refractado.at(0) * q, reflejo.at(1) * q + refractado.at(1) * q), en(refractado, q), stroke: 0.8pt + tinta)

  arc((0, 0.95), start: 90deg, delta: b, radius: 0.95, stroke: 0.8pt + tinta)
  content((-0.6, 1.2), $theta_B$)
  content((-3.4, 0.3), [aire], anchor: "west")
  content((-3.4, -0.3), [vidrio], anchor: "west")
})
