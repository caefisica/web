#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let v = camara(35deg, 22deg)
  let e(x, y, z) = v((3 * x, 1.7 * y, 5 * z))
  let (a, b, c) = (e(2 / 3, 0, 0), e(0, 2, 0), e(0, 0, 1 / 3))
  flecha(e(0, 0, 0), e(1.15, 0, 0), nombre: $X$, ancla: "north-east")
  flecha(e(0, 0, 0), e(0, 2.6, 0), nombre: $Y$)
  flecha(e(0, 0, 0), e(0, 0, 0.65), nombre: $Z$, ancla: "south")
  line(a, b, c, close: true, fill: relleno, stroke: objeto)
  punto(a, nombre: $2 / 3 a$, ancla: "south-east", sep: 0)
  punto(b, nombre: $2 b$, ancla: "south")
  punto(c, nombre: $1 / 3 c$, ancla: "east")
})
