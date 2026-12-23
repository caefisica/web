#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 0.03), (0, 3), ancho: 6.6, alto: 3.6)
  marco(p, xs: (0, 0.01, 0.02, 0.03), nombres: ($V thick "(m"^3")"$, $p "(Pa)"$), rejilla: false)
  let f(v) = 0.025 / v
  line(en(p, 0.01, 0), en(p, 0.01, 2.5), stroke: guia)
  line(en(p, 0.02, 0), en(p, 0.02, 1.25), stroke: guia)
  traza(p, f, 0.01, 0.02)
  curva-flecha(puntos(v => en(p, v, f(v)), 0.01, 0.0152), color: acento, grosor: 1.4pt, escala: 1)
  punto(en(p, 0.01, 2.5), color: acento)
  punto(en(p, 0.02, 1.25), color: acento)
})
