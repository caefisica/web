#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (T, B, L, R, M) = ((7, 6), (7, 0), (4, 3), (10, 3), (7, 3))
  cable((0, 6), (0.6, 6))
  resistencia((0.6, 6), T, nombre: [7 Ω])
  pila((0, 6), (0, 0), nombre: [300 volts], ancla: "east")
  cable((0, 0), B)
  resistencia(T, L, nombre: [2 Ω], ancla: "south-east")
  resistencia(T, R, nombre: [5 Ω], ancla: "south-west")
  resistencia(L, M, nombre: [4 Ω])
  resistencia(M, R, nombre: [1 Ω])
  resistencia(L, B, nombre: [6 Ω], ancla: "north-east")
  resistencia(R, B, nombre: [11 Ω], ancla: "north-west")
  resistencia(M, B, nombre: [9 Ω])
  nodo(T, B, L, R, M)
  for (i, (c, r)) in (((2, 3), 0.9), ((7, 4.5), 0.45), ((6.1, 2.25), 0.36), ((7.95, 2.25), 0.36)).enumerate() {
    curva-flecha(puntos(a => polar(r, a, desde: c), 200deg, -85deg, n: 60), color: acento, grosor: 1pt)
    content(c, $x_#(i + 1)$)
  }
})
