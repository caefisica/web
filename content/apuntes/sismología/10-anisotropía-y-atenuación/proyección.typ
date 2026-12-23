#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (q, s) = (30deg, 3)
  let O = (0, 0)
  let (rapido, lento) = (90deg - q, -q)
  line(O, (0, 3.8), stroke: guia)
  line((-2.2, 0), (2.6, 0), stroke: guia)
  line(O, polar(3.8, rapido), stroke: borde)
  line(polar(2.2, lento + 180deg), polar(2.2, lento), stroke: borde)
  let f = polar(s * calc.cos(q), rapido)
  let l = polar(s * calc.sin(q), lento + 180deg)
  line((0, s), f, stroke: guia)
  line((0, s), l, stroke: guia)
  flecha(O, (0, s), color: tinta, grosor: 1.6pt)
  flecha(O, f, color: acento, grosor: 1.6pt)
  flecha(O, l, color: calido, grosor: 1.6pt)
  angulo(O, rapido, 90deg, radio: 1, nombre: $phi$)
  rotulo((0, s), $s$, ancla: "south-east")
  rotulo((0, 3.8), [radial], ancla: "south")
  rotulo((2.6, 0), [transversal], ancla: "west")
  rotulo(polar(3.8, rapido), [eje rápido], ancla: "south-west")
  rotulo(polar(2.2, lento), [eje lento], ancla: "north-west")
  rotulo(polar(1.8, rapido), text(fill: acento, $s cos phi$), ancla: "north-west")
  rotulo(l, text(fill: calido, $-s thin "sen" phi$), ancla: "north-east")
})
