#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  apoyo((0, 0), (0, 1.8))
  suelo((0, 0), 7.5)
  resorte((0, 0.6), (3.2, 0.6))
  rotulo((1.6, 0.85), $k$, ancla: "south")
  bloque((4, 0.6), 1.6, 1.2, nombre: $M$)
  let m = (2, 3)
  line(m, (3.8, 3), stroke: guia)
  flecha(m, polar(1.6, -40deg, desde: m), nombre: $v_0$, en: 0.75, ancla: "north-east", color: acento, grosor: 1.2pt, sep: 0.05)
  angulo(m, -40deg, 0deg, radio: 1.1, nombre: $theta$)
  masa(m, nombre: $m$, ancla: "east")
})
