#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let p = plano((0, 14), (-1.1, 1.1), ancho: 7.5, alto: 4.6)
  marco(p, xs: (0, 5, 10), ys: (-1, 0, 1), nombres: ($B$ + [ (T)], $E$ + [ (µeV)]))
  line(en(p, 0, 0), en(p, 10, 0.88), stroke: objeto)
  line(en(p, 0, 0), en(p, 10, -0.88), stroke: segundo)
  rotulo(en(p, 5, 0.44), text(acento, $m = -1 \/ 2$), ancla: "south-east")
  rotulo(en(p, 5, -0.44), text(calido, $m = +1 \/ 2$), ancla: "north-east")
  cota(en(p, 10, -0.88), en(p, 10, 0.88), none)
  rotulo(en(p, 10, 0.25), [$Delta E = 1","76$ µeV], ancla: "west")
})
