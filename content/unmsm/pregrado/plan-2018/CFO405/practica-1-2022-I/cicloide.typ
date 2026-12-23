#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  flecha((0, 0), (8.2, 0), nombre: $y$)
  flecha((0, 0), (0, 2.6), nombre: $z$, ancla: "south")
  flecha((0, 0), (-1.4, -1.2), nombre: $x$, ancla: "north-east", sep: 0.05)
  flecha((0.3, 1), (0.3, 2.1), nombre: $arrow(E)$, en: 0.5, color: calido, grosor: 1.2pt)
  flecha((0.05, -0.35), (-0.8, -1.08), nombre: $arrow(B)$, en: 0.5, ancla: "north-west", color: calido, grosor: 1.2pt, sep: 0.05)
  let r = 0.32
  let q(t) = (r * (t - calc.sin(t)), r * (1 - calc.cos(t)))
  let v = 2 * calc.pi
  line(..puntos(q, 0, 3.75 * v, n: 300), stroke: objeto)
  for i in range(4) { curva-flecha(puntos(q, i * v + 2, i * v + 3.5), color: acento, grosor: 1.4pt, escala: 0.8) }
  for (i, n) in ($a$, $b$, $c$).enumerate() { rotulo((r * v * (i + 1), 0), n, ancla: "north") }
  rotulo((0, 0), $0$, ancla: "south-east")
})
