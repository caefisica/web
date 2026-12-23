#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let e = 0.42
  let q(x, y) = (e * x, e * y)
  let (vr, vl, vc) = (8.513, 11.38, 6.133)
  flecha(q(-1.5, 0), q(12.2, 0), nombre: [eje de la corriente], en: 1, ancla: "west")
  line(q(vr, 0), q(vr, vl - vc), q(0, vl - vc), stroke: guia)
  flecha(q(0, 0), q(vr, 0), nombre: $V_R = 8.51 thick "V"$, en: 0.55, ancla: "north", color: acento, grosor: 1.4pt)
  flecha(q(0, 0), q(0, vl), nombre: $V_L = 11.38 thick "V"$, en: 0.92, ancla: "west", color: acento, grosor: 1.4pt)
  flecha(q(0, 0), q(0, -vc), nombre: $V_C = 6.13 thick "V"$, en: 0.85, ancla: "west", color: acento, grosor: 1.4pt)
  flecha(q(0, 0), q(vr, vl - vc), color: calido, grosor: 1.6pt)
  rotulo(q(vr, vl - vc), $V_s = 10 thick "V"$, ancla: "south-west", sep: 0.06)
  angulo((0, 0), 0deg, 31.65deg, radio: 1.1, nombre: $31.6 degree$, sep: 0.5)
})
