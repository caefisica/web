#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 6), (0, 2.4), ancho: 8, alto: 4.8)
  marco(p, xs: range(7), ys: (0, 0.5, 1, 1.5, 2), nombres: ($k_B T \/ planck omega_0$, $s \/ k_B$))
  let exacta(t) = {
    let x = 2 / t
    x / (calc.exp(x) - 1) - calc.ln(1 - calc.exp(-x))
  }
  traza(p, t => 1 + calc.ln(t / 2), 0.736, 6, trazo: segundo + (dash: "dashed"))
  traza(p, exacta, 0.03, 6)
  line(en(p, 3, 0.7), en(p, 3.6, 0.7), stroke: objeto)
  rotulo(en(p, 3.6, 0.7), [exacta], ancla: "west")
  line(en(p, 3, 0.35), en(p, 3.6, 0.35), stroke: segundo + (dash: "dashed"))
  rotulo(en(p, 3.6, 0.35), [límite clásico], ancla: "west")
})
