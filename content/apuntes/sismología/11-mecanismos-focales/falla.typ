#import "/assets/typst/figura.typ": *
#show: figura

// Oblique view with east to the right and north going back. The strike is north,
// the dip 50 degrees and the rake 60 degrees.
#lienzo({
  import cetz.draw: *
  let v(norte, este, alto) = (este + 0.62 * norte, alto + 0.38 * norte)
  let (dip, rake) = (50deg, 60deg)
  let q(k) = (0, -k * calc.cos(dip), k * calc.sin(dip))
  let en-plano(s, k) = v(s, ..q(k).slice(1))
  let O = v(0, 0, 0)
  line(en-plano(-1.2, -1.3), en-plano(4.4, -1.3), en-plano(4.4, 3), en-plano(-1.2, 3), close: true, fill: relleno, stroke: borde)
  line(en-plano(-1.2, 0), en-plano(4.4, 0), stroke: guia)
  line(en-plano(-1.2, 0), v(-1.2, 2, 0), stroke: guia)
  angulo(en-plano(-1.2, 0), -dip, 0deg, radio: 0.75, nombre: $delta$)
  line(..puntos(a => en-plano(calc.cos(a * 1deg), calc.sin(a * 1deg)), 0, 60, n: 30), stroke: borde)
  rotulo(en-plano(1.25, 0.72), $lambda$, ancla: "center", sep: 0)
  flecha(O, en-plano(2.6, 0), color: tinta, grosor: 1.4pt)
  flecha(O, en-plano(0, 2.6), color: tinta, grosor: 1.4pt)
  flecha(O, en-plano(2.6 * calc.cos(rake), 2.6 * calc.sin(rake)), color: calido, grosor: 1.8pt)
  flecha(O, v(0, 2.4 * calc.sin(dip), 2.4 * calc.cos(dip)), color: acento, grosor: 1.6pt)
  rotulo(en-plano(2.6, 0), $hat(s)$, ancla: "north-west")
  rotulo(en-plano(0, 2.6), $hat(q)$, ancla: "north-east")
  rotulo(en-plano(2.6 * calc.cos(rake), 2.6 * calc.sin(rake)), text(fill: calido, $hat(d)$), ancla: "south")
  rotulo(v(0, 2.4 * calc.sin(dip), 2.4 * calc.cos(dip)), text(fill: acento, $hat(n)$), ancla: "west")
})
