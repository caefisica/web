#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let e = esfera(0deg, 15deg)
  let (l0, l1, b) = (0deg, 50deg, 58deg)
  let fina = (paint: tinta, thickness: 0.6pt)
  let gruesa = (paint: acento, thickness: 3pt)
  contorno(e)
  for l in (0deg, b) { curva-esfera(e, t => direccion(t, l), 0deg, 360deg, trazo: fina) }
  for l in (l0, l1) { curva-esfera(e, t => direccion(l, t), -90deg, 90deg, trazo: fina) }
  let (polo, sur) = (sitio(e, (0, 0, 1)), sitio(e, (0, 0, -1)))
  line(sur, polo, stroke: borde)
  for q in (direccion(l0, 0deg), direccion(l1, 0deg), direccion(l1, b)) { line((0, 0), sitio(e, q), stroke: borde) }
  for l in (0deg, b) { curva-esfera(e, t => direccion(t, l), l0, l1, trazo: gruesa) }
  let arco(f, a, b, r) = line(..puntos(t => sitio(e, f(t)).map(c => r * c), a, b, n: 40), stroke: eje)
  arco(t => direccion(t, 0deg), l0, l1, 0.4)
  arco(t => direccion(l1, t), b, 90deg, 0.4)
  content(sitio(e, direccion(25deg, 0deg)).map(c => 0.58 * c), $theta$)
  content((0.32, 1.28), $phi$)
  rotulo(sitio(e, direccion(27deg, 0deg)), text(acento, $S$), ancla: "north", sep: 0.15)
  rotulo(sitio(e, direccion(27deg, b)), text(acento, $S'$), ancla: "south", sep: 0.12)
  rotulo(polo, $P$, ancla: "south", sep: 0.2)
  rotulo(sur, $P'$, ancla: "north", sep: 0.2)
  rotulo((0, 0), $O$, ancla: "east")
})
