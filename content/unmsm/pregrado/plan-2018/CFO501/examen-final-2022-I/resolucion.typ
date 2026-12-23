#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let pico(x) = if calc.abs(x) < 0.0001 { 1 } else { calc.pow(calc.sin(calc.pi * x) / (calc.pi * x), 2) }
  for (i, (s, n)) in ((1.7, [(a)]), (1, [(b)]), (0.45, [(c)])).enumerate() {
    let o = 4.4 * i
    let curva(f, trazo) = line(..puntos(x => (o + 0.6 * x, 1.5 * f(x)), -3.2, 3.2, n: 200), stroke: trazo)
    curva(x => pico(x - s / 2) + pico(x + s / 2), (paint: tinta, thickness: 0.9pt, dash: "dashed"))
    curva(x => pico(x - s / 2), objeto)
    curva(x => pico(x + s / 2), segundo)
    line((o - 1.92, 0), (o + 1.92, 0), stroke: eje)
    rotulo((o, 0), n, ancla: "north", sep: 0.2)
  }
})
