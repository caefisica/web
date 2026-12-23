#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Energy, entropy and heat capacity of the levels 0, ε and 3ε.
  let estado(t) = {
    let (a, b) = (calc.exp(-1 / t), calc.exp(-3 / t))
    let z = 1 + a + b
    let u = (a + 3 * b) / z
    (u, calc.ln(z) + u / t, ((a + 9 * b) / z - u * u) / (t * t))
  }
  let paneles = (
    ($u \/ epsilon$, 1.4, ((4 / 3, $4 \/ 3$),)),
    ($s \/ k_B$, 1.2, ((calc.ln(3), $ln 3$),)),
    ($c \/ k_B$, 0.7, (0.2, 0.4, 0.6)),
  )
  for (i, (nombre, alto, ys)) in paneles.enumerate() {
    let p = plano((0, 4), (0, alto), ancho: 3.8, alto: 3.6, origen: (6.2 * i, 0))
    marco(p, xs: (0, 1, 2, 3, 4), ys: ys, nombres: ($k_B T \/ epsilon$, nombre))
    if i < 2 { line(en(p, 0, ys.at(0).at(0)), en(p, 4, ys.at(0).at(0)), stroke: guia) }
    traza(p, t => estado(t).at(i), 0.02, 4)
  }
})
