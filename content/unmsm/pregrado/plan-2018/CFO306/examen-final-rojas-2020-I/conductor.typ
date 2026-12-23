#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  circle((0, 0), radius: 2.4, fill: relleno, stroke: objeto)
  circle((0, 0), radius: 1.7, fill: fondo, stroke: objeto)
  flecha((0, 0), polar(1.7, 60deg), nombre: $r_1$, en: 0.5, ancla: "south-east", sep: 0.05)
  flecha((0, 0), polar(2.4, -20deg), nombre: $r_2$, en: 0.45, ancla: "south-west", sep: 0.05)
  punto((0, 0), radio: 0.05)
})
