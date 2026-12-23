#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 3.7), (0, 3.5), ancho: 6.5, alto: 5)
  marco(p, nombres: ($V$, $P$), rejilla: false)
  let adiabata(k) = v => k * calc.pow(v, -1.4)
  let (baja, alta) = (adiabata(1.5), adiabata(3.1))
  recorrido(puntos(v => en(p, v, baja(v)), 3, 1))
  recorrido((en(p, 1, 1.5), en(p, 1, 3.1)))
  recorrido(puntos(v => en(p, v, alta(v)), 1, 3))
  line(en(p, 3, alta(3)), en(p, 3, baja(3)), stroke: objeto)
  punto(en(p, 3, baja(3)), nombre: $1$, ancla: "north-west", sep: 0)
  punto(en(p, 1, 1.5), nombre: $2$, ancla: "east")
  punto(en(p, 1, 3.1), nombre: $3$, ancla: "east")
  punto(en(p, 3, alta(3)), nombre: $4$, ancla: "south-west", sep: 0)
})
