#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let d = 1.1
  let q = (d / calc.tan(22.5deg), d)
  let pie = polar(d / calc.tan(22.5deg), 45deg)
  line((5.4, 0), (0, 0), polar(5.2, 45deg), stroke: borde)
  line((q.at(0), 0), q, pie, stroke: guia)
  rotulo((q.at(0), d / 2), $d$, ancla: "west")
  rotulo(entre(q, pie, 0.5), $d$, ancla: "south-west", sep: 0.05)
  angulo((0, 0), 0deg, 45deg, radio: 0.7, nombre: $45 degree$, sep: 0.4)
  masa(q, radio: 0.13)
  let t = polar(4.1, 45deg)
  cable(t, (0.7, t.at(1)), (0.7, 2.2))
  tierra((0.7, 2.2))
})
