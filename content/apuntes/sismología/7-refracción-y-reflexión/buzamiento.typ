#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // The contact dips by q; hd is the perpendicular distance below the source.
  let (q, ic, hd, x) = (12deg, 38deg, 1.3, 8)
  let hu = hd + x * calc.sin(q)
  let abajo(o, d) = polar(d, -90deg - q, desde: o)
  let (F, R) = ((0, 0), (x, 0))
  let (pf, pr) = (abajo(F, hd), abajo(R, hu))
  let a = polar(hd * calc.tan(ic), -q, desde: pf)
  let b = polar(-hu * calc.tan(ic), -q, desde: pr)
  line((-0.8, 0), (x + 0.8, 0), stroke: borde)
  line(polar(-0.7, -q, desde: pf), polar(1.6, -q, desde: pr), stroke: borde)
  line(F, pf, stroke: guia)
  line(R, pr, stroke: guia)
  recorrido((F, a), color: acento)
  recorrido((a, b), color: acento)
  recorrido((b, R), color: acento)
  let o = polar(-0.7, -q, desde: pf)
  line(o, suma(o, (2, 0)), stroke: guia)
  angulo(o, -q, 0deg, radio: 1.7, nombre: $theta$)
  punto(F)
  punto(R)
  rotulo(F, [fuente], ancla: "south")
  rotulo(R, [receptor], ancla: "south")
  rotulo(entre(F, pf, 0.5), $h_d$, ancla: "east")
  rotulo(entre(R, pr, 0.45), $h_d + x thin "sen" theta$, ancla: "west", sep: 0.2)
  rotulo((4, -0.75), $v_0$, ancla: "center")
  rotulo((4, -2.9), $v_1$, ancla: "center")
})
