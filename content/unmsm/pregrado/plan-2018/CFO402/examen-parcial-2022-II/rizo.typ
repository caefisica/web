#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (r, c, b) = (2, (7.2, 2), -124deg)
  let en-rizo(a, k: 1) = polar(k * r, a, desde: c)
  let p = en-rizo(b)
  // The ramp is tangent to the loop at B.
  let rampa(s) = polar(s, b - 90deg, desde: p)
  let arriba = rampa((4 - p.at(1)) / calc.sin(b - 90deg))
  line((-0.6, 0), (10, 0), stroke: borde)
  circle(c, radius: r, stroke: borde)
  line(p, arriba, stroke: borde)
  let bola(q, nombre, ancla) = {
    circle(q, radius: 0.14, fill: calido, stroke: none)
    rotulo(q, text(fill: calido, nombre), ancla: ancla, sep: 0.2)
  }
  for a in (b, -55deg, 36deg) { line(c, en-rizo(a, k: 0.86), stroke: guia) }
  line(suma(c, (-0.6, 0)), suma(c, (1.4, 0)), stroke: guia)
  flecha(c, en-rizo(140deg), nombre: $R$, en: 0.5, ancla: "south-west", sep: 0.05)
  angulo(c, 0deg, 36deg, radio: 0.7, nombre: $theta_c$)
  angulo(c, -55deg, 0deg, radio: 0.5, nombre: $theta$, sep: 0.26)
  let q = en-rizo(b, k: 0.93)
  bola(polar(0.14, b + 180deg, desde: arriba), $A$, "south-west")
  flecha(q, polar(1.1, b + 180deg, desde: q), nombre: $N$, ancla: "west", color: acento, grosor: 1.2pt)
  flecha(q, suma(q, (0, -1.1)), nombre: $M arrow(g)$, ancla: "west", color: acento, grosor: 1.2pt)
  flecha(p, polar(0.9, b - 90deg, desde: p), nombre: $f_s$, ancla: "north-east", color: acento, grosor: 1.2pt)
  bola(q, $B$, "west")
  bola(en-rizo(-55deg, k: 0.93), $C$, "south")
  bola(en-rizo(0deg, k: 0.93), $D$, "north-east")
  bola(en-rizo(36deg, k: 0.93), $E$, "south-west")
  let x = arriba.at(0) - 0.5
  line((x - 0.2, 4), arriba, stroke: guia)
  cota((x, 0), (x, 4), $h = 2R$, ancla: "east")
  gravedad((3, 4.2), nombre: $g = 9","8 thick "m/s"^2$)
})
