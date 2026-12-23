#import "/assets/typst/figura.typ": *
#show: figura

// Depth grows downward, so the curves are drawn as (amplitude, depth).
#lienzo({
  import cetz.draw: *
  let p = plano((-0.3, 1), (1.5, 0), ancho: 6.5, alto: 5.5)
  marco(p, xs: (0, 0.5, 1), ys: (0, 0.5, 1, 1.5), nombres: ([], []))
  let k = 2 * calc.pi
  let ux(z) = calc.exp(-0.85 * k * z) - 0.58 * calc.exp(-0.39 * k * z)
  let uz(z) = -0.85 * calc.exp(-0.85 * k * z) + 1.47 * calc.exp(-0.39 * k * z)
  line(..puntos(z => en(p, ux(z), z), 0, 1.5), stroke: objeto)
  line(..puntos(z => en(p, uz(z), z), 0, 1.5), stroke: segundo)
  rotulo(en(p, -0.1, 0.55), text(fill: acento, $u_x$), ancla: "east")
  rotulo(en(p, 0.5, 0.42), text(fill: calido, $u_z$), ancla: "west")
  rotulo(en(p, -0.3, 0.75), $z \/ Lambda$, ancla: "east", sep: 0.9)
  rotulo(en(p, 0.35, 0), [amplitud], ancla: "south", sep: 0.45)
})
