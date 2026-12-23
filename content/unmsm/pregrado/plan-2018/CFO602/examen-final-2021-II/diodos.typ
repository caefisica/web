#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  content((-0.6, 5.4), [(a)])
  fuente((0, 3.6), (0, 0), nombre: $V_s$, ancla: "east")
  cable((0, 3.6), (1.4, 3.6), (1.4, 4.9))
  resistencia((1.4, 3.6), (4.2, 3.6), nombre: [1 kΩ], ancla: "north")
  diodo((1.4, 4.9), (4.2, 4.9))
  cable((4.2, 4.9), (4.2, 3.6), (5.4, 3.6))
  resistencia((5.4, 3.6), (5.4, 1.8), nombre: [1 kΩ], ancla: "east")
  for (y, s) in ((3.2, $+$), (2.7, $V$), (2.2, $-$)) { content((5.85, y), s) }
  diodo((5.4, 0), (5.4, 1.8), zener: true)
  cable((5.4, 0), (0, 0))
  flecha((4.7, 1.45), (4.7, 0.4), nombre: $i$, en: 0.5, ancla: "east")
  nodo((1.4, 3.6), (4.2, 3.6))
  let x = 8.8
  content((x - 0.6, 5.4), [(b)])
  fuente((x, 4.9), (x, 0), nombre: $V_s$, ancla: "east")
  cable((x, 4.9), (x + 2, 4.9))
  resistencia((x + 2, 4.9), (x + 5, 4.9), nombre: [5 kΩ], ancla: "north")
  for (s, y) in ((2.8, $+$), (3.5, $V$), (4.2, $-$)) { content((x + s, 5.3), y) }
  resistencia((x + 2, 4.9), (x + 2, 2.4), nombre: [10 kΩ], ancla: "east")
  resistencia((x + 2, 2.4), (x + 5, 2.4), nombre: [5 kΩ])
  diodo((x + 5, 4.9), (x + 5, 2.4))
  diodo((x + 2, 2.4), (x + 2, 0))
  resistencia((x + 5, 2.4), (x + 5, 0), nombre: [10 kΩ], ancla: "east")
  cable((x, 0), (x + 5, 0))
  tierra((x + 3.5, 0))
  flecha((x + 5.5, 1.8), (x + 5.5, 0.6), nombre: $i$, en: 0.5)
  nodo((x + 2, 4.9), (x + 2, 2.4), (x + 5, 2.4), (x + 2, 0), (x + 3.5, 0))
})
