#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for (x, nombre) in ((0, [velocidad constante]), (6.8, [aceleración propia constante])) {
    ejes((-0.8, 4.4), (-1.4, 4.6), nombres: ($x$, $c t$), origen: (x, 0))
    line((x, 0), (x + 4, 4), stroke: (paint: calido, thickness: 1pt, dash: "dashed"))
    rotulo((x + 4, 4), text(calido, $c t = x$), ancla: "south")
    content((x + 1.9, 5.4), nombre)
  }
  line((0.6, 0), (2.3, 4), stroke: objeto)
  line(..puntos(t => (6.8 + calc.sqrt(1 + t * t), t), -1.4, 3.8), stroke: objeto)
  punto((7.8, 0), nombre: $c^2 \/ alpha$, ancla: "north-east", sep: 0)
})
