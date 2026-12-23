#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((0, 0), (8, 0), stroke: guia)
  flecha((0, 0), (1.6, 0), color: acento, grosor: 1.2pt)
  let o = (3.4, 0)
  let (a, b) = (polar(2.2, 45deg, desde: o), polar(2.2, -45deg, desde: o))
  line(o, a, stroke: guia)
  line(o, b, stroke: guia)
  angulo(o, 0deg, 45deg, radio: 0.8, nombre: $theta_3$)
  angulo(o, -45deg, 0deg, radio: 0.8, nombre: $theta_4$)
  masa((0, 0), nombre: $m_1$, ancla: "south")
  masa(o, nombre: $m_2$, ancla: "south-east", sep: 0)
  masa(a, nombre: $m_3$)
  masa(b, nombre: $m_4$)
})
