#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (a, o) = (-35deg, (0, 0))
  let (m2, m1) = (polar(2.9, a), polar(5.4, a))
  line(o, m1, stroke: objeto)
  resorte(o, m2, vueltas: 9, radio: 0.22)
  punto(o, nombre: $O$, ancla: "south-east")
  masa(m2, nombre: $M_2$, ancla: "south-west")
  masa(m1, nombre: $M_1$, ancla: "south-west", radio: 0.26)
})
