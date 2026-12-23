#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let v = (paint: tenue, thickness: 6pt)
  let l = 3.2
  for (a, n, lado) in ((180deg, $1$, "south"), (32deg, $2$, "south-east"), (-32deg, $3$, "north-east")) {
    line((0, 0), polar(l, a), stroke: v)
    rotulo(polar(l * 0.55, a), n, ancla: lado, sep: 0.2)
  }
  punto((0, 0), radio: 0.14)
})
