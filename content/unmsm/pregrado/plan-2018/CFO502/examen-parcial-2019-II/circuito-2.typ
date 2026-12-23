#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let e = 1.25
  let q(x, y) = (e * x, e * y)
  let (A, B, C, D) = (q(0, 3), q(2.2, 3), q(4.4, 3), q(7.2, 1.5))
  let (E, F, G) = (q(4.4, 0), q(2.2, 0), q(0, 0))
  pila(A, G, nombre: [$V$ volts], ancla: "east")
  resistencia(A, B, nombre: [2 Ω])
  resistencia(B, F, nombre: [5 Ω])
  resistencia(B, C, nombre: [3 Ω])
  resistencia(C, E, nombre: [2 Ω])
  resistencia(C, D, nombre: [2 Ω], ancla: "south-west")
  resistencia(D, E, nombre: [1 Ω], ancla: "north-west")
  resistencia(E, F, nombre: [4 Ω], ancla: "north")
  resistencia(F, G, nombre: [3 Ω], ancla: "north")
  nodo(A, B, C, D, E, F, G)
  for (p, n, a) in ((A, "A", "south"), (B, "B", "south"), (C, "C", "south"), (D, "D", "west"), (E, "E", "north"), (F, "F", "north"), (G, "G", "north")) { rotulo(p, n, ancla: a, sep: 0.18) }
  // The current beside each branch, `n` away from it.
  let corriente(a, b, n, nombre, ancla) = {
    let (r, m) = (rumbo(a, b), polar(n, rumbo(a, b) + 90deg, desde: entre(a, b, 0.5)))
    flecha(polar(-0.4, r, desde: m), polar(0.4, r, desde: m), nombre: text(acento, nombre), en: 0.5, ancla: ancla, color: acento, grosor: 1pt)
  }
  corriente(A, B, -0.35, $i_1$, "north")
  corriente(B, C, -0.35, $i_3$, "north")
  corriente(B, F, -0.35, $i_2$, "east")
  corriente(C, E, -0.35, $i_4$, "east")
  corriente(C, D, -0.35, $i_5$, "north-east")
  corriente(D, E, -0.35, $i_5$, "south-east")
  corriente(E, F, -0.35, $i_3$, "south")
  corriente(F, G, -0.35, $i_1$, "south")
})
