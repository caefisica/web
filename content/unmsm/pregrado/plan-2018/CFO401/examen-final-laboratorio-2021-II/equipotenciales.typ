#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for i in range(5) {
    line((1.5 * i, 0), (1.5 * i, 1.9), stroke: objeto + (dash: "dashed"))
    rotulo((1.5 * i, 1.9), [#(10 * i) V], ancla: "south")
    line((1.5 * i, -0.08), (1.5 * i, 0.08), stroke: eje)
    rotulo((1.5 * i, 0), [#i m], ancla: "north", sep: 0.18)
  }
  flecha((0, 0), (6.7, 0), nombre: $x$)
  punto((0.75, 0.9), nombre: [1], ancla: "south")
  punto((5.25, 0.9), nombre: [2], ancla: "south")
})
