#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let marcos = ((0, [Isotermas], ($V$, $p$), 6), (5.8, [Isóbaras], ($T$, $V$), 4.4), (11.6, [Isócoras], ($T$, $p$), 4.4))
  let p(i) = plano((0, 4), (0, marcos.at(i).at(3)), ancho: 3.8, alto: 3.8, origen: (marcos.at(i).at(0), 0))
  for (i, (x, titulo, nombres, _)) in marcos.enumerate() {
    marco(p(i), nombres: nombres)
    content((x + 1.9, 5), titulo)
  }
  for t in (1, 2, 3) {
    traza(p(0), v => t / v, 0.1, 3.9)
    content(en(p(0), 1.15 * calc.sqrt(t), calc.sqrt(t) / 1.15), $T_#t$, frame: "rect", fill: fondo, stroke: none, padding: 0.03)
  }
  for (i, letra) in ((1, $p$), (2, $V$)) {
    for (n, m) in ((1, 3), (2, 2), (3, 1)) {
      traza(p(i), t => t / m, 0, 3.8)
      rotulo(en(p(i), 3.8, 3.8 / m), $letra_#n$, ancla: "west", sep: 0.08)
    }
  }
})
