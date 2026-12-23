#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let o = (0, 0)
  circle(o, radius: (1.2, 2), fill: relleno, stroke: borde)
  circle(o, radius: (0.55, 0.92), stroke: calido + 4pt)
  line(o, (3.6, 0), stroke: guia)
  rotulo((2.4, 0), $x$, ancla: "north")
  punto((3.6, 0), nombre: $P$, ancla: "south")
  flecha(o, (-0.85, -1.41), nombre: $R$, en: 0.72, ancla: "south-east", sep: 0.05)
  flecha(o, (-0.24, 0.8), nombre: $r$, en: 0.55, ancla: "west", sep: 0.08)
  rotulo((0.4, 0.7), $d r$, ancla: "south-west", sep: 0.08)
})
