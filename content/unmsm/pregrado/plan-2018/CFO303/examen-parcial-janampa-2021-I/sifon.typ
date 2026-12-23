#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  recipiente((0, 0), 2.2, 2.3, 1.5, color: aceite)
  rect((3.7, 0.95), (6.1, 2.5), fill: aceite, stroke: none)
  line((3.7, 2.5), (6.1, 2.5), stroke: acento + 0.9pt)
  rect((3.7, 0.95), (6.1, 3.7), stroke: borde)
  // The tube: two walls around the oil it carries.
  let eje-tubo = ((1.1, 0.4), (1.1, 5.6), (4.7, 5.6), (4.7, 1.4))
  line(..eje-tubo, stroke: (paint: tinta, thickness: 6.4pt))
  line(..eje-tubo, stroke: (paint: fondo, thickness: 4.8pt))
  line(..eje-tubo, stroke: (paint: calido.transparentize(55%), thickness: 4.8pt))
  punto((2.9, 5.6), nombre: $A$, ancla: "south", radio: 0.07)
  line((2.2, 1.5), (3.7, 1.5), stroke: guia)
  line((2.6, 2.5), (3.7, 2.5), stroke: guia)
  cota((3.45, 1.5), (3.45, 2.5), text(size: 0.9em)[0,5 m], ancla: "east")
  cota((2.9, 2.5), (2.9, 5.5), [2,0 m], ancla: "east")
  rotulo((0, 0.9), text(size: 0.8em)[Aceite], ancla: "west", sep: 0.06)
  rotulo((5.45, 3.1), [Aire])
  punto((5.5, 2.5), nombre: $B$, ancla: "north", radio: 0.07)
})
