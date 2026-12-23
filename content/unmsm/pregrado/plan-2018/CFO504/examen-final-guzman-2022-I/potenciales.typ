#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let eje-x(o, nombre, marcas) = {
    flecha((o - 0.4, 0), (o + 3.6, 0), nombre: $x$)
    for (x, m) in marcas { rotulo((o + x, 0), m, ancla: "north") }
    content((o + 1.4, -0.95), nombre)
  }
  rect((-0.4, 0), (0, 2.6), fill: relleno, stroke: none)
  rect((2.8, 0), (3.2, 2.6), fill: relleno, stroke: none)
  eje-x(0, [(A)], ((0, $a$), (2.8, $b$)))
  line((0, 2.6), (0, 0), (2.8, 0), (2.8, 2.6), stroke: objeto)
  for x in (-0.2, 3) { rotulo((x, 2.6), $infinity$, ancla: "south") }
  rotulo((1.4, 0), $V = 0$, ancla: "south")
  for (i, f) in (
    x => 2 * calc.abs(x / 1.4 - 1),
    x => 2 * calc.pow(x / 1.4 - 1, 2),
    x => 2 * calc.max(1 - x / 1.4, 0),
  ).enumerate() {
    let o = 5.2 * (i + 1)
    eje-x(o, [(B), caso #(i + 1)], ((0, $a$), (1.4, $R$), (2.8, $b$)))
    for x in (0, 2.8) { line((o + x, 0), (o + x, 2.6), stroke: guia) }
    line(..puntos(x => (o + x, f(x)), 0, 2.8, n: 84), stroke: objeto)
    rotulo((o, 2), $V_0$, ancla: "east")
    rotulo((o + 1.4, 2.3), $V(x)$, ancla: "south")
  }
})
