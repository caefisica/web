#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((0, 0), (3, 3), (-3, 3), close: true, fill: relleno, stroke: none)
  line((0, 0), (3, -3), (-3, -3), close: true, fill: calido.transparentize(85%), stroke: none)
  ejes((-3.4, 3.4), (-3.4, 3.4), nombres: ($x$, $c t$))
  for s in (-1, 1) { line((-3, -3 * s), (3, 3 * s), stroke: segundo) }
  punto((0, 0))
  content((0.7, -0.3), $P$)
  rotulo((0, 2.3), [futuro\ causal], ancla: "west")
  rotulo((0, -2.3), [pasado\ causal], ancla: "west")
  for x in (-2.3, 2.5) { content((x, 0.55), align(center)[sin conexión\ causal]) }
  rotulo((3, 3), text(calido, $c t = x$), ancla: "west")
})
