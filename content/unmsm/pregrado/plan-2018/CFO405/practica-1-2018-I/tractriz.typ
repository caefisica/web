#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // The tractrix whose tangent segment measures p: x = p (t - tanh t), y = p / cosh t.
  let p = 3.2
  let q(t) = (p * (t - calc.tanh(t)) + 0.3, p / calc.cosh(t))
  let t = 1.15
  let (T, C) = (q(t), (p * t + 0.3, 0))
  ejes((-0.4, 6.6), (-0.4, 3.8))
  line(..puntos(q, 0.35, 2.6), stroke: objeto)
  line((0, T.at(1)), T, (T.at(0), 0), stroke: guia)
  line(T, C, stroke: segundo)
  rotulo(entre(T, C, 0.5), $p$, ancla: "north-east", sep: 0.05)
  angulo(C, 0deg, rumbo(C, T), radio: 0.45, flecha: true)
  punto(T, nombre: $T$, ancla: "south-west", sep: 0)
  rotulo(polar(0.45, 25deg, desde: C), $alpha$, ancla: "west", sep: 0.08)
  punto(C, nombre: $C$, ancla: "north")
  rotulo((0, 0), $O$, ancla: "north-east")
})
