---
title: "Óptica: examen sustitutorio 2022-I"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2022-I"
author: "moises-humberto-garcia-santivanez"
original: "https://drive.google.com/file/d/1p1BAGLB6tEGTbnaH6Ctnyji8199luH9W/view"
date: 2026-12-22
draft: false
math: true
---

Segunda parte del examen. Duración: 1 hora.

## Problema 1

**Líneas espectrales.** Tres líneas espectrales discretas se presentan a ángulos
de $10{,}09^\circ$, $13{,}71^\circ$ y $14{,}77^\circ$ en el espectro de primer
orden de un espectrómetro de red. Si la red tiene 3660 rejillas/cm, ¿cuál es la
longitud de onda de la luz? ¿A qué ángulos se encuentran estas líneas en el
espectro de segundo orden?

{{< details "Solución" >}}

Las longitudes de onda son $478{,}7$, $647{,}6$ y $696{,}6$ nm. En el segundo
orden las líneas están a $20{,}51^\circ$, $28{,}30^\circ$ y $30{,}66^\circ$. Es
el mismo problema de la [segunda práctica](../practica-2-2022-i/#problema-2),
donde está el desarrollo.

{{< /details >}}

## Problema 2

**Rotar la polarización.** Se quiere rotar el plano de polarización de un haz de
luz polarizada en $45^\circ$, con una reducción máxima de su intensidad del
$10\,\%$. ¿Cuántos polarizadores se requieren? ¿Cuál será el ángulo entre
polarizadores adyacentes?

{{< details "Solución" >}}

Se reparte el giro en $N$ polarizadores ideales, cada uno a $45^\circ/N$ del
anterior. Por la ley de Malus,

$$
\frac{I}{I_0} = \left[\cos^2\left(\frac{45^\circ}{N}\right)\right]^N \geq 0{,}90
$$

- $N = 5$: $0{,}883$
- $N = 6$: $0{,}902$

Se requieren **6 polarizadores**, con $7{,}5^\circ$ entre cada par. El primero
forma también $7{,}5^\circ$ con la polarización inicial.

{{< /details >}}

## Problema 3

**Difracción por una rendija.** Un haz de luz verde es difractado por una
rejilla de $0{,}550$ mm de espesor. El patrón de difracción se forma en una
pantalla que se encuentra a $2{,}06$ m de la rejilla. La distancia entre la
posición de intensidad cero a ambos lados de la franja central brillante es
$4{,}1$ mm. Determine la longitud de onda de la luz.

**Nota:** los datos corresponden a una sola rendija de $0{,}550$ mm de ancho.

{{< details "Solución" >}}

El primer mínimo está a $y = 4{,}1/2 = 2{,}05$ mm del centro. De
$a\operatorname{sen}\theta = \lambda$,

$$
\lambda \approx \frac{ay}{L} = \frac{(0{,}550\times10^{-3})(2{,}05\times10^{-3})}{2{,}06} = 547\ \text{nm}
$$

El valor corresponde a luz verde.

{{< /details >}}

## Problema 4

**Suma con fasores.** Use la teoría de fasores para determinar la amplitud
resultante y la constante de fase cuando se combinan las siguientes funciones
armónicas:

$$
E_1 = \operatorname{sen}\left(\omega t+\frac{\pi}{6}\right), \qquad E_2 = 3\operatorname{sen}\left(\omega t+\frac{7\pi}{2}\right), \qquad E_3 = 6\operatorname{sen}\left(\omega t+\frac{4\pi}{3}\right)
$$

Grafique.

{{< details "Solución" >}}

Los fasores tienen ángulos de $30^\circ$, $630^\circ = 270^\circ$ y $240^\circ$.
Se suman sus componentes:

$$
E_x = \cos30^\circ + 3\cos270^\circ + 6\cos240^\circ = 0{,}866 + 0 - 3 = -2{,}13
$$

$$
E_y = \operatorname{sen}30^\circ + 3\operatorname{sen}270^\circ + 6\operatorname{sen}240^\circ = 0{,}5 - 3 - 5{,}20 = -7{,}70
$$

$$
E_0 = \sqrt{E_x^2+E_y^2} = 7{,}99, \qquad \alpha = 180^\circ + \arctan\frac{7{,}70}{2{,}13} = 254{,}5^\circ = 4{,}44\ \text{rad}
$$

La resultante es $E = 7{,}99\operatorname{sen}(\omega t+4{,}44)$.

{{< svg src="fasores.typ" alt="Los fasores E1, E2 y E3 puestos uno tras otro y la resultante E, que apunta hacia abajo y a la izquierda" >}}

{{< /details >}}
