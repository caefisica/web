#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let a = -52deg
  let m = polar(3.7, a)
  ejes((-1.4, 4), (-3.8, 1.2))
  resorte((0, 0), m, vueltas: 9, radio: 0.2)
  rotulo(entre((0, 0), m, 0.55), $r$, ancla: "south-west", sep: 0.3)
  angulo((0, 0), -90deg, a, radio: 1.3, nombre: $theta$)
  masa(m, nombre: $m$, radio: 0.26)
})
