#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  flecha((0, 0), (2.4, 0), nombre: $X$)
  flecha((0, 0), (0, 2.4), nombre: $Y$, ancla: "south")
  flecha((0, 0), polar(2.4, 30deg), nombre: text(acento, $U$), ancla: "south-west", sep: 0.05, color: acento, grosor: 1.2pt)
  flecha((0, 0), polar(2.4, 120deg), nombre: text(acento, $V$), ancla: "south-east", sep: 0.05, color: acento, grosor: 1.2pt)
  flecha((0, 0), polar(1.8, 225deg), nombre: $Z equiv W$, ancla: "north")
  angulo((0, 0), 0deg, 30deg, radio: 1.1, nombre: $30 degree$, sep: 0.4)
  angulo((0, 0), 90deg, 120deg, radio: 1.1, nombre: $30 degree$, sep: 0.35)
  rotulo((0, 0), $P$, ancla: "north-west", sep: 0.08)
})
