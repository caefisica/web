#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let R = 1.8
  let t = 30deg
  let boca = (R * calc.sin(t), R * calc.cos(t))
  line(..puntos(a => polar(R, a), 90deg + t, 450deg - t, n: 90), stroke: objeto)
  circle((0, boca.at(1)), radius: (boca.at(0), 0.14), fill: relleno, stroke: objeto)
  flecha((0, boca.at(1)), (0, 3), nombre: $z$, ancla: "south")
  line((0, -0.9), (0, boca.at(1)), stroke: guia)
  line((0, 0), polar(2.8, 90deg - t), stroke: guia)
  angulo((0, 0), 90deg - t, 90deg, radio: 2.4, nombre: $theta$)
  flecha((0, 0), polar(R, -24deg), nombre: $a$, en: 0.55, ancla: "south-west", sep: 0.05)
  rotulo((-1, 0.2), $sigma$, ancla: "center", sep: 0)
})
