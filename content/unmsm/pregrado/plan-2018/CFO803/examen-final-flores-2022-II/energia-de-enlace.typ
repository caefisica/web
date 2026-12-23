#import "/assets/typst/figura.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // Mass number and measured binding energy per nucleon, in MeV.
  let datos = (
    (2, 1.11), (3, 2.57), (4, 7.07), (6, 5.33), (7, 5.61), (9, 6.46), (10, 6.48), (11, 6.93), (12, 7.68), (13, 7.47),
    (14, 7.48), (16, 7.98), (19, 7.78), (20, 8.03), (23, 8.11), (24, 8.26), (27, 8.33), (28, 8.45), (32, 8.49),
    (40, 8.55), (56, 8.79), (63, 8.75), (84, 8.72), (90, 8.71), (98, 8.64), (107, 8.55), (119, 8.5), (127, 8.45),
    (138, 8.39), (159, 8.19), (197, 7.92), (208, 7.87), (235, 7.59),
  )
  let p = plano((0, 250), (0, 10), ancho: 12, alto: 6.5)
  let chico(cuerpo) = text(size: 0.85em, cuerpo)
  marco(p, xs: (0, 50, 100, 150, 200, 250), ys: (0, 2, 4, 6, 8, 10), nombres: ([$A$], none), rejilla: false)
  rotulo(en(p, 0, 10), [energía de enlace por nucleón (MeV)], ancla: "south-west", sep: 0.2)
  rotulo(suma(en(p, 125, 0), (0, -0.45)), [número másico], ancla: "north")
  for a in (119, 235) { line(en(p, a, 0), en(p, a, 9.2), stroke: guia) }
  line(..datos.map(q => en(p, ..q)), stroke: objeto)
  for (a, e) in ((3, 2.57), (4, 7.07), (56, 8.79)) { punto(en(p, a, e), radio: 0.08) }
  rotulo(en(p, 3, 2.57), chico[$attach(, tl: 3)$He], ancla: "west", sep: 0.15)
  content(en(p, 9.5, 8.75), chico[$attach(, tl: 4)$He])
  rotulo(en(p, 235, 7.59), chico[$attach(, tl: 235)$U], ancla: "south-west", sep: 0.1)
  rotulo(en(p, 56, 8.79), chico[Fe (pico del hierro)], ancla: "south", sep: 0.15)
  rotulo(en(p, 26, 7.9), chico[El hierro-56 es el más\ estable de los elementos\ $attach(, tl: 56)$Fe: 8,8 MeV por nucleón], ancla: "north-west", sep: 0.05)
  cota(en(p, 14, 3), en(p, 14, 6.9), chico[Rendimiento de la\ fusión nuclear], ancla: "west", sep: 0.15)
  cota(en(p, 119, 7), en(p, 235, 7), chico[Rendimiento de la fisión nuclear], ancla: "north", sep: 0.12)
  rotulo(en(p, 121, 6), chico[Los elementos más pesados que el\ hierro pueden proporcionar\ energía por fisión nuclear], ancla: "north-west")
  rotulo(en(p, 121, 2.6), chico[Mínima masa de los fragmentos\ de la fisión del uranio (119),\ «límite de rendimiento»], ancla: "north-west")
})
