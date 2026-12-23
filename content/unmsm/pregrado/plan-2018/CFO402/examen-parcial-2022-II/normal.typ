#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((-130, 45), (0, 42), ancho: 9, alto: 5)
  marco(p, xs: (-120, -90, -60, -30, 0, 30), ys: (0, 10, 20, 30, 40), nombres: ($theta thick (degree)$, $N\/M thick "(m/s"^2")"$))
  let f(x) = 9.8 / 7 * (10 - 17 * calc.sin(x * 1deg))
  traza(p, f, -124, 36.03)
  punto(en(p, -90, f(-90)), nombre: [punto más bajo], ancla: "south")
  punto(en(p, 0, f(0)), nombre: $D$, ancla: "south-west")
  punto(en(p, 36.03, 0), nombre: $E$, ancla: "south-west")
})
