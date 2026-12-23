#import "/assets/typst/figura.typ": *
#import "/assets/typst/esfera.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  let (e, latitud) = (boveda(112deg, radio: 2.9), -34.9deg)
  celeste(e, latitud)
  curva-esfera(e, a => horizontal(90deg, a), 0deg, 360deg, trazo: (paint: acento, thickness: 0.9pt))
  let nombre(v, cuerpo, color, corre) = content(suma(sitio(e, v), corre), text(size: 0.85em, color, cuerpo), frame: "rect", fill: fondo, stroke: none, padding: 0.04)
  for (a, h, cuerpo, color, corre) in ((135deg, 0deg, [horizonte], acento, (0, -0.25)), (90deg, 62deg, [primer vertical], acento, (0, 0)), (180deg, 50deg, [meridiano], tinta, (0, 0))) { nombre(horizontal(a, h), cuerpo, color, corre) }
  nombre(ecuatorial(-52deg, 0deg, latitud), [ecuador], calido, (0, 0))
})
