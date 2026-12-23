#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (z, p, x) = ((0, 0.3), (2.8, 3.7), (5.6, 0))
  bezier(z, p, (0.95, 2.35), stroke: objeto)
  bezier(p, x, (4.75, 2.2), stroke: objeto)
  bezier(x, z, (2.75, -0.55), stroke: objeto)
  punto(z, nombre: [cenit], ancla: "north-east")
  punto(p, nombre: [polo elevado], ancla: "south")
  punto(x, nombre: [astro], ancla: "north-west")
  rotulo((1.15, 2.25), $90 degree - |phi|$, ancla: "south-east")
  rotulo((4.5, 2.15), $p$, ancla: "south-west")
  rotulo((2.75, -0.2), $z = 90 degree - h$, ancla: "north")
  content((0.85, 0.62), text(calido, $alpha_Z$))
  content((2.8, 2.95), text(calido, $H'$))
  content((4.75, 0.38), text(calido, $q$))
})
