---
title: "Mecánica Clásica II: examen parcial 2022-I"
layout: "exam"
exam: "Examen parcial"
semester: "2022-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1L4xXXkK6t1A8rx4qCe1q7Kq5XLd_Ja2W/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 4 horas.

## Problema 1

Considere un solo bucle de la cicloide con un valor fijo de $a$, como se muestra
en la figura:

$$x = a(\theta - \sin\theta),\qquad y = a(1 - \cos\theta).$$

Un automóvil se libera desde el reposo en un punto $P_0$ en cualquier lugar de
la pista entre $O$ y el punto más bajo $P$, es decir, $P_0$ tiene un parámetro
$0 < \theta_0 < \pi$.

{{< svg src="../examen-parcial-2021-I/cicloide.typ" alt="Bucle de una cicloide que sale del origen O, con el eje y hacia abajo. El automóvil parte de P0, de parámetro θ0, y baja hacia el punto más bajo P, donde θ vale π." >}}

a) Demuestre que el tiempo para que el carro se deslice de $P_0$ a $P$ está dado
por la integral (2 puntos)

$$
T(P_0\to P) = \sqrt{\frac ag}\int_{\theta_0}^{\pi}
\sqrt{\frac{1 - \cos\theta}{\cos\theta_0 - \cos\theta}}\,d\theta.
$$

b) Evalúe la integral para un $\theta_0$ arbitrario y demuestre que el tiempo de
viaje es independiente de $P_0$ y que las oscilaciones creadas alrededor de $P$
serían isócronas. (1 punto)

c) ¿Cuál es el período de un "péndulo cicloide" alrededor del punto $P$? (1
punto)

La solución está en el [examen parcial 2021-I](../examen-parcial-2021-i/).

## Problema 2

Un bloque de masa $m$ desliza sin fricción sobre una rampa de pendiente
$\alpha$. La rampa tiene masa $M$ y puede deslizar libremente (sin fricción)
sobre una superficie plana horizontal.

{{< svg src="../examen-parcial-2021-I/rampa.typ" alt="Rampa de masa M con la pared vertical a la izquierda. Su superficie baja hacia la derecha y forma un ángulo α con el piso. El bloque de masa m está sobre la superficie inclinada." >}}

a) Determine la lagrangiana del problema en términos de coordenadas
generalizadas apropiadas. (1 punto)

b) Usando el formalismo lagrangiano, determine la aceleración de la rampa y la
aceleración del bloque relativa a la rampa. (2 puntos)

c) Verifique y discuta la conservación del momento lineal del sistema. (1 punto)

La solución está en el [examen parcial 2021-I](../examen-parcial-2021-i/).

## Problema 3

La figura muestra una partícula de masa $m$ y dimensiones despreciables, que se
mueve por acción de la gravedad a través de un alambre de forma parabólica $y =
Ax^2$, donde $A$ es una constante positiva. Despréciense los efectos de
rozamiento y de fricción del aire. La aceleración de la gravedad apunta hacia
abajo, como en la figura.

{{< svg src="../examen-parcial-2021-I/parabola.typ" alt="Alambre en forma de parábola abierta hacia arriba, con el vértice en el origen y el eje y hacia arriba. La partícula de masa m está en la rama derecha. Una flecha hacia abajo indica la gravedad g." >}}

Usando el método de los multiplicadores de Lagrange:

a) Obtenga la lagrangiana del sistema. (1 punto)

b) Determine las ecuaciones de movimiento y de vínculo del sistema. (1 punto)

c) Calcule las componentes de la fuerza de vínculo que actúa sobre la partícula.
Escriba su resultado en términos de la variable $x$ y sus derivadas temporales,
y de $A$, $g$ y $m$. (2 puntos)

La solución está en el [examen parcial 2021-I](../examen-parcial-2021-i/).

## Problema 4

a) Demostrar que cuando la lagrangiana $L(q_1,\dots,q_n,\dot q_1,\dots,\dot
q_n)$ es invariante bajo el cambio de variable $q_i \to q_i' = q_i + \varepsilon
f_i(q_1,\dots,q_n)$, con $i = 1,\dots,n$, hasta el primer orden del pequeño
parámetro $\varepsilon$, entonces la cantidad $Q = \sum_i f_i(q)\,\partial
L/\partial\dot q_i$ es una constante de movimiento, o sea, una cantidad
conservada. (2 puntos)

b) Si $T$ es la energía cinética de un sistema de partículas, demostrar que (2
puntos)

$$
\frac{\partial T}{\partial q_\alpha} = \sum_\nu m_\nu\dot{\vec r}_\nu\cdot
\frac{\partial\dot{\vec r}_\nu}{\partial q_\alpha}.
$$

{{< details "Solución" >}}

**a)** La demostración es la del problema 4 del
[examen parcial 2021-I](../examen-parcial-2021-i/).

**b)** La energía cinética es $T = \tfrac12\sum_\nu m_\nu\dot{\vec r}_\nu\cdot
\dot{\vec r}_\nu$, y cada $\dot{\vec r}_\nu$ es función de las $q$, las $\dot q$
y el tiempo. Al derivar el producto escalar, los dos factores dan el mismo
término y se cancela el $\tfrac12$:

$$
\frac{\partial T}{\partial q_\alpha} = \tfrac12\sum_\nu m_\nu\,
2\,\dot{\vec r}_\nu\cdot\frac{\partial\dot{\vec r}_\nu}{\partial q_\alpha} =
\sum_\nu m_\nu\dot{\vec r}_\nu\cdot
\frac{\partial\dot{\vec r}_\nu}{\partial q_\alpha}.
$$

{{< /details >}}

## Problema 5

Se tiene un péndulo simple plano acoplado a la parte inferior de un resorte de
longitud natural $y_0$ y constante elástica $K$. El resorte está obligado a
moverse en una recta vertical, como se muestra en la figura. Si el punto
superior de soporte del resorte se mueve verticalmente hacia arriba con
velocidad constante de magnitud $v$:

{{< svg src="pendulo-resorte.typ" alt="Resorte de constante k que cuelga del techo. De su extremo inferior cuelga un péndulo de longitud l y masa m, que forma un ángulo θ con la vertical. Sobre la masa actúa el peso mg." >}}

a) Halle la lagrangiana del sistema. (1 punto)

b) Haciendo uso de las ecuaciones de Lagrange, determine las ecuaciones de
movimiento del sistema. (1 punto)

c) Determine las constantes de movimiento y las cantidades físicas conservadas.
(2 puntos)

La solución está en el problema 3 de la
[práctica calificada 1, 2021-I](../practica-1-2021-i/).
