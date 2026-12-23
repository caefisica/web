#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  for (n, e, valor) in ((3, -0.5, [$-0","5$ keV]), (2, -3, [$-3","0$ keV]), (1, -20, [$-20","0$ keV])) {
    let y = 0.26 * e
    line((0, y), (3.6, y), stroke: objeto)
    rotulo((0, y), $n = #n$, ancla: "east")
    rotulo((3.6, y), valor, ancla: "west")
  }
})
