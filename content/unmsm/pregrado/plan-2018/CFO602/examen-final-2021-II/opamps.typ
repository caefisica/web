#import "/assets/typst/figura.typ": *
#import "/assets/typst/circuitos.typ": *
#show: figura

#lienzo({
  import cetz.draw: *
  // First amplifier: a follower fed by the divider of V2.
  borne((0, 1.5), nombre: $V_2$)
  resistencia((0.08, 1.5), (2.4, 1.5), nombre: [10 kΩ])
  resistencia((2.4, 1.5), (2.4, -0.4), nombre: [10 kΩ], ancla: "east")
  tierra((2.4, -0.4))
  cable((2.4, 1.5), (3.6, 1.5))
  opamp((5.1, 1.05))
  cable((3.6, 0.6), (3.2, 0.6), (3.2, -0.4), (5.3, -0.4), (5.3, 1.05))
  resistencia((5.1, 1.05), (7.6, 1.05), nombre: [2.2 kΩ], ancla: "north")
  cable((7.6, 1.05), (7.6, 3.8))
  // Second amplifier: the inverting sum.
  borne((0, 3.8), nombre: $V_1$)
  resistencia((0.08, 3.8), (7.6, 3.8), nombre: [2.2 kΩ])
  cable((7.6, 2.4), (8.7, 2.4))
  opamp((10.2, 1.95))
  cable((8.7, 1.5), (8.5, 1.5), (8.5, 0.6))
  tierra((8.5, 0.6))
  cable((8.2, 2.4), (8.2, 4))
  resistencia((8.2, 4), (10.6, 4), nombre: [5.1 kΩ])
  cable((10.2, 1.95), (10.6, 1.95), (10.6, 4))
  // Third amplifier: not inverting.
  cable((10.6, 4), (12, 4))
  opamp((13.5, 3.55), invertido: true)
  cable((13.5, 3.55), (14.9, 3.55))
  borne((14.9, 3.55), nombre: $V_o$, ancla: "west")
  resistencia((14, 3.55), (14, 1.7), nombre: [4.7 kΩ])
  resistencia((14, 1.7), (14, -0.1), nombre: [10 kΩ])
  tierra((14, -0.1))
  cable((12, 3.1), (11.6, 3.1), (11.6, 1.7), (14, 1.7))
  nodo((2.4, 1.5), (5.3, 1.05), (7.6, 2.4), (8.2, 2.4), (10.6, 4), (14, 3.55), (14, 1.7))
})
