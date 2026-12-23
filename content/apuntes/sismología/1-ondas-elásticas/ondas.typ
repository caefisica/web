#import "/assets/typst/figura.typ": *
#show: figura

// A lattice displaced by a harmonic wave that travels to the right.
#lienzo({
  import cetz.draw: *
  let k = 360deg / 4
  let malla(y0, u, nombre) = {
    let q(x, y) = suma((x, y0 + y), u(x))
    for i in range(33) {
      let x = i * 0.25
      line(q(x, 0), q(x, 1.5), stroke: acento + 0.8pt)
    }
    for j in range(7) {
      line(..puntos(x => q(x, j * 0.25), 0, 8, n: 100), stroke: acento + 0.8pt)
    }
    rotulo((-0.4, y0 + 0.75), nombre, ancla: "east")
  }
  malla(2.9, x => (0.2 * calc.sin(k * x), 0), [P])
  malla(0, x => (0, 0.22 * calc.sin(k * x)), [S])
  flecha((3, -0.75), (5, -0.75), color: calido, grosor: 1pt)
  rotulo((5, -0.75), [avance], ancla: "west")
})
