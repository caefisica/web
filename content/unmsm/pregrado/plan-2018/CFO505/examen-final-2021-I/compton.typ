#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  line((0.2, 0), (3, 0), stroke: guia)
  curva-flecha((..onda((-3.6, 0), (-0.7, 0), ciclos: 7, amplitud: 0.15), (-0.3, 0)), color: calido, grosor: 1.2pt)
  let (t, f) = (50deg, -35deg)
  curva-flecha((..onda(polar(0.3, t), polar(2.5, t), ciclos: 4, amplitud: 0.15), polar(2.9, t)), color: calido, grosor: 1.2pt)
  flecha((0, 0), polar(2.7, f), color: acento, grosor: 1.4pt)
  punto((0, 0), color: acento, radio: 0.17)
  angulo((0, 0), 0deg, t, radio: 1.1, nombre: $theta$)
  angulo((0, 0), f, 0deg, radio: 0.8, nombre: $phi$)
  rotulo((-2.1, 0.2), [fotón, $lambda$], ancla: "south")
  rotulo(polar(2.3, t), [fotón, $lambda'$], ancla: "west", sep: 0.35)
  rotulo(polar(2.3, f), [electrón], ancla: "south-west", sep: 0.1)
  rotulo((-0.2, -0.2), align(center)[electrón\ en reposo], ancla: "north", sep: 0.1)
})
