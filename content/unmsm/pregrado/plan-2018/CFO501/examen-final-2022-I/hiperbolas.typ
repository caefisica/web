#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let c = 2
  let rama(m, x) = {
    let A = 0.6 * m
    A * calc.sqrt(1 + x * x / (c * c - A * A))
  }
  flecha((-3.8, 0), (4.4, 0), nombre: $x$)
  flecha((0, -3.8), (0, 4), nombre: $y$, ancla: "south")
  for m in (1, 2, 3) {
    let fin = if m == 3 { 1.5 } else { 3.6 }
    for s in (1, -1) {
      line(..puntos(x => (x, s * rama(m, x)), -fin, fin), stroke: borde)
      rotulo((fin, s * rama(m, fin)), $m = #(s * m)$, ancla: "west")
    }
  }
  rotulo((3.3, 0), $m = 0$, ancla: "south")
  rotulo((0, 0), $O$, ancla: "north-east")
  let P = (1.7, rama(2, 1.7))
  line((0, c), P, (0, -c), stroke: guia)
  punto(P, nombre: $P$, ancla: "south")
  punto((0, c), nombre: $S_1$, ancla: "east", sep: 0.7)
  punto((0, -c), nombre: $S_2$, ancla: "east", sep: 0.7)
})
