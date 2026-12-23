#import "/assets/typst/figura.typ": *
#show: figura

// Slider of the worked example: 2 kg, 50 N/m, friction 0.60 and 0.45, 1 cm/s.
#lienzo({
  import cetz.draw: *
  let (ciclo, arriba, abajo) = (11.76, 11.76, 5.88)
  let inicio = 5.88
  let p = plano((0, 48), (0, 14), ancho: 8, alto: 2.6)
  marco(p, xs: (0, 10, 20, 30, 40), ys: (0, 5, 10), nombres: ([s], [fuerza (N)]))
  let sierra = (en(p, 0, arriba - inicio * 0.5),)
  for j in range(4) {
    let t = inicio + j * ciclo
    sierra.push(en(p, t, arriba))
    sierra.push(en(p, t, abajo))
  }
  sierra.push(en(p, 48, abajo + 0.5 * (48 - inicio - 3 * ciclo)))
  line(..sierra, stroke: segundo)
  group({
    translate((0, -4))
    let q = plano((0, 48), (0, 60), ancho: 8, alto: 2.6)
    marco(q, xs: (0, 10, 20, 30, 40), ys: (0, 20, 40), nombres: ([s], [avance (cm)]))
    line(en(q, 0, 0), en(q, 48, 48), stroke: guia)
    let escalera = (en(q, 0, 0),)
    for j in range(4) {
      let t = inicio + j * ciclo
      escalera.push(en(q, t, j * ciclo))
      escalera.push(en(q, t, (j + 1) * ciclo))
    }
    escalera.push(en(q, 48, 4 * ciclo))
    line(..escalera, stroke: objeto)
  })
})
