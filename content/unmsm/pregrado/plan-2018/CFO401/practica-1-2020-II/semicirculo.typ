#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let o = (0, 0)
  ejes((-3.2, 3.4), (-0.8, 3.1))
  line(..puntos(a => polar(2.5, a), 0deg, 180deg), stroke: acento + 2.8pt)
  line(o, polar(2.5, 40deg), stroke: eje)
  angulo(o, 0deg, 40deg, radio: 0.8, nombre: $theta$, sep: 0.25)
  flecha(o, polar(2.45, 149deg), nombre: $R$, en: 0.5, ancla: "south-west", sep: 0.05)
  punto(o, radio: 0.13, color: calido)
  rotulo(o, $O$, ancla: "north-east", sep: 0.15)
  rotulo(o, $Q$, ancla: "north-west", sep: 0.15)
})
