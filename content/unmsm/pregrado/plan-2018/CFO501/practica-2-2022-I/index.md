---
title: "Óptica: segunda práctica 2022-I"
layout: "exam"
exam: "Segunda práctica calificada"
semester: "2022-I"
author: "moises-humberto-garcia-santivanez"
original: "https://drive.google.com/file/d/10tBJd0oFjHOhAXh5M7lAtzIPblzOaaSF/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Tres polarizadores.** Tres discos polarizadores cuyos planos son paralelos
están centrados en un eje común. La dirección del eje de transmisión en cada
caso se muestra en la figura en relación con la dirección vertical común. Un haz
de luz formado por una onda plana polarizada con $\vec{E}_0$ paralelo a la
dirección vertical de referencia incide desde la izquierda en el primer disco
con intensidad $I_i = 10$ unidades (unidades arbitrarias). Calcular la
intensidad transmitida $I_f$, cuando:

a) $\theta_1 = 20^\circ$, $\theta_2 = 40^\circ$, $\theta_3 = 60^\circ$

b) $\theta_1 = 0^\circ$, $\theta_2 = 30^\circ$, $\theta_3 = 60^\circ$

{{< svg src="polarizadores.typ" alt="Tres discos polarizadores en un eje común. El eje de transmisión de cada uno forma los ángulos theta 1, theta 2 y theta 3 con la vertical" >}}

{{< details "Solución" >}}

La ley de Malus se aplica en cada disco con el ángulo entre su eje y el
anterior:

$$
I_f = I_i\cos^2\theta_1\cos^2(\theta_2-\theta_1)\cos^2(\theta_3-\theta_2)
$$

a) $I_f = 10\cos^6 20^\circ = 6{,}89$ unidades.

b) $I_f = 10\cos^2 0^\circ\cos^4 30^\circ = 5{,}63$ unidades.

{{< /details >}}

## Problema 2

**Líneas espectrales.** Tres líneas espectrales discretas ocurren para ángulos
de $10{,}09^\circ$, $13{,}71^\circ$ y $14{,}77^\circ$ en el espectro obtenido de
un espectrómetro cuya red de difracción tiene 3660 rejillas/cm. ¿Cuáles son las
longitudes de onda de la luz asociada a cada línea espectral? ¿A qué ángulos
estarán estas líneas en el espectro del segundo orden?

{{< details "Solución" >}}

Se toma el primer orden. El espaciamiento es $d = 1\ \text{cm}/3660 = 2732$ nm y

$$
\lambda = d\operatorname{sen}\theta_1, \qquad \operatorname{sen}\theta_2 = 2\operatorname{sen}\theta_1
$$

| $\theta_1$      | $\lambda$ (nm) | $\theta_2$      |
| --------------- | -------------- | --------------- |
| $10{,}09^\circ$ | $478{,}7$      | $20{,}51^\circ$ |
| $13{,}71^\circ$ | $647{,}6$      | $28{,}30^\circ$ |
| $14{,}77^\circ$ | $696{,}6$      | $30{,}66^\circ$ |

{{< /details >}}

## Problema 3

**Una rendija.** Luz de $587{,}5$ nm de longitud de onda ilumina una simple
rendija de $0{,}75$ mm de ancho.

a) ¿A qué distancia de la rendija debe localizarse la pantalla si el primer
mínimo en el patrón de difracción se encuentra a $0{,}850$ mm del centro del
máximo principal?

b) ¿Cuál es el ancho del máximo central?

{{< details "Solución" >}}

a) El primer mínimo cumple $a\operatorname{sen}\theta = \lambda$, con
$\operatorname{sen}\theta \approx y/L$:

$$
L = \frac{ay}{\lambda} = \frac{(0{,}75\times10^{-3})(0{,}850\times10^{-3})}{587{,}5\times10^{-9}} = 1{,}09\ \text{m}
$$

b) El máximo central va de un primer mínimo al otro: $2y = 1{,}70$ mm.

{{< /details >}}

## Problema 4

**Doble rendija.** En un arreglo de doble rendija (ver figura), $d = 0{,}15$ mm,
$L = 140$ cm, $\lambda = 643$ nm, $y = 1{,}8$ cm.

a) ¿Cuál es la diferencia de camino para los rayos desde las dos rendijas que
llegan a $P$?

b) Exprese esta diferencia de camino en términos de $\lambda$.

c) ¿$P$ corresponde a un máximo, mínimo o posición intermedia?

{{< svg src="doble-rendija.typ" alt="Dos rendijas separadas una distancia d y una pantalla a la distancia L. El punto P está a la altura y sobre el centro O" >}}

{{< details "Solución" >}}

a)

$$
\delta = d\operatorname{sen}\theta \approx \frac{dy}{L} = \frac{(0{,}15\times10^{-3})(1{,}8\times10^{-2})}{1{,}40} = 1{,}93\ \text{μm}
$$

b) $\delta/\lambda = 1{,}93/0{,}643 = 3{,}00$, es decir, $\delta = 3\lambda$.

c) La diferencia es un número entero de longitudes de onda. $P$ corresponde al
máximo de tercer orden.

{{< /details >}}

## Problema 5

**Interferómetro de Michelson.** Luz monocromática es enviada hacia un
interferómetro de Michelson. El espejo móvil se desplaza $0{,}382$ mm causando
que el patrón del interferómetro se reproduzca 1700 veces. Determine la longitud
de onda de la luz y su color asociado.

{{< details "Solución" >}}

La luz recorre dos veces el desplazamiento del espejo, y el patrón se repite
cada vez que el camino cambia en $\lambda$:

$$
\lambda = \frac{2\,\Delta x}{N} = \frac{2(0{,}382\times10^{-3})}{1700} = 449\ \text{nm}
$$

Es luz azul.

{{< /details >}}
