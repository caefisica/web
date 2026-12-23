#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let caso(o, letra, izq, der) = {
    let q(x, y) = suma(o, (x, y))
    let parte(a, b, tipo) = if tipo == "L" { lampara(a, b, nombre: [bombilla], ancla: "north") } else { medidor(a, b, tipo) }
    cable(q(0, 0), q(0, 1.8))
    cable(q(3.8, 0), q(3.8, 1.8))
    pila(q(0, 1.8), q(3.8, 1.8), nombre: $cal(E)$, signos: true)
    parte(q(0, 0), q(1.9, 0), izq)
    parte(q(1.9, 0), q(3.8, 0), der)
    rotulo(q(0, 1.8), letra, ancla: "south", sep: 0.25)
  }
  caso((0, 3.8), [(a)], "V", "L")
  caso((5, 3.8), [(b)], "A", "L")
  caso((0, 0), [(c)], "L", "A")
  caso((5, 0), [(d)], "L", "V")
})
