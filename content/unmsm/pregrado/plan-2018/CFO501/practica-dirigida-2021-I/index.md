---
title: "Óptica: práctica dirigida 2021-I"
layout: "exam"
exam: "Práctica dirigida 1"
semester: "2021-I"
author: "victor-anthony-garcia-rivera"
original: "https://drive.google.com/file/d/1BkkSUiOVB-p3wLGyOZhQSw39EGFIyfQ-/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Desvío en un prisma.** Un prisma tiene una sección transversal en la forma de
un triángulo isósceles con una relación base/altura $= 1/2$. Si un rayo de luz
con $\lambda = 1540$ nm incide a una de las caras del triángulo paralelamente a
la base, el $n$ del prisma es $1{,}8$. ¿Cuál es el ángulo de desvío del rayo
cuando atraviesa el prisma? Además, ¿qué sucederá si el haz incidente tiene un
$\lambda = 540$ nm y $n$ del vidrio es $1{,}9$? Calcule el incremento del
desvío.

{{< details "Solución" >}}

La mitad del ángulo del vértice cumple $\tan(A/2) = (b/2)/h = 1/4$, así que
$A/2 = 14{,}04^\circ$ y $A = 28{,}07^\circ$. Un rayo paralelo a la base incide
con $\theta_1 = A/2$. Con $n = 1{,}8$:

$$
\operatorname{sen}\theta_1' = \frac{\operatorname{sen}14{,}04^\circ}{1{,}8} \quad\Rightarrow\quad \theta_1' = 7{,}74^\circ
$$

$$
\theta_2' = A - \theta_1' = 20{,}33^\circ, \qquad \operatorname{sen}\theta_2 = 1{,}8\operatorname{sen}20{,}33^\circ \quad\Rightarrow\quad \theta_2 = 38{,}7^\circ
$$

$$
\delta = \theta_1 + \theta_2 - A = 24{,}7^\circ
$$

Con $n = 1{,}9$ el mismo cálculo da $\delta = 28{,}3^\circ$. El desvío aumenta
en $3{,}6^\circ$: la luz de 540 nm se desvía más que la de 1540 nm.

{{< /details >}}

## Problema 2

**Lámina de caras paralelas.** Un haz de luz pasa desde un medio 1 a 2, siendo
este último una lámina de metal de grosor $t$ con índice de refracción $n_2$.
Suponiendo que el haz que emerge en el medio 1 desde el otro lado es paralelo al
haz incidente, ¿qué sucederá con $d$ si el grosor de la lámina se duplica?

{{< img src="lamina.png" alt="Rayo que atraviesa una lámina de grosor t e índice n2 y sale paralelo al rayo incidente, desplazado una distancia d" >}}

{{< details "Solución" >}}

Dentro de la lámina el rayo recorre $t/\cos\theta_2$ y se aparta del camino
original en un ángulo $\theta_1-\theta_2$:

$$
d = \frac{t\operatorname{sen}(\theta_1-\theta_2)}{\cos\theta_2}
$$

Los ángulos dependen solo de $\theta_1$ y de los índices. Por eso $d$ es
proporcional a $t$: si el grosor se duplica, $d$ también se duplica.

{{< /details >}}

## Problema 3

**Telescopio con dos elementos.** Quiero construir un telescopio con un espejo
cóncavo para colectar la luz de objetos estelares. Para tal objetivo construyo
primero un plato esférico con un radio de curvatura de $4{,}0$ m; adicionalmente
tengo un lente cóncavo pequeño de distancia focal $0{,}2$ m que deseo colocar
frente al espejo grande, cerca al punto focal. Hago un agujero sobre el espejo
grande para poder ver la imagen mediante una cámara fotográfica, la cual estará
conectada a mi computador. Para tal fin, la imagen final se debe formar a 10 cm
a la derecha del espejo grande. Entonces, ¿dónde debo colocar la lente pequeña?

**Nota:** una lente deja pasar la luz y no la devuelve hacia el agujero. Para
que la imagen se forme detrás del espejo grande, el elemento pequeño debe ser un
espejo. La solución trata un espejo cóncavo y agrega el caso convexo.

{{< details "Solución" >}}

La luz de las estrellas llega paralela y el espejo grande la enfoca a $f = R/2 =
2{,}0$ m. Sea $D$ la distancia entre los dos espejos. La imagen final está a
$D + 0{,}10$ m del espejo pequeño.

**Espejo pequeño cóncavo** ($f = +0{,}2$ m). Se coloca más allá del foco. Su
objeto real está a $u = D - 2{,}0$ m:

$$
\frac{1}{u} + \frac{1}{u+2{,}1} = \frac{1}{0{,}2} \quad\Rightarrow\quad 5u^2 + 8{,}5u - 2{,}1 = 0 \quad\Rightarrow\quad u = 0{,}22\ \text{m}
$$

Se coloca a $D = 2{,}22$ m del espejo grande. Es el telescopio gregoriano.

**Espejo pequeño convexo** ($f = -0{,}2$ m). Se coloca antes del foco, con un
objeto virtual a $u = 2{,}0 - D$:

$$
-\frac{1}{u} + \frac{1}{2{,}1-u} = -\frac{1}{0{,}2} \quad\Rightarrow\quad u = 0{,}18\ \text{m}
$$

Se coloca a $D = 1{,}82$ m. Es el telescopio Cassegrain.

{{< /details >}}

## Problema 4

**Dos antenas.** Dos antenas de radio separadas 300 m, como se muestra en la
figura, transmiten simultáneamente señales idénticas con la misma longitud de
onda $\lambda$. El radio en un automóvil que se desplaza con dirección norte
recibe estas señales. ¿Qué sucede si el vehículo se encuentra en la posición del
segundo máximo, y cuál es la longitud de onda de las señales? ¿Cuánto más lejos
debe viajar el auto para encontrar el siguiente mínimo de recepción?

{{< img src="antenas.png" alt="Dos antenas separadas 300 m. El automóvil viaja al norte por una pista a 1000 m de ellas y está a 400 m de la línea central" >}}

{{< details "Solución" >}}

Las antenas están a 150 m de la línea central. Con el auto a $y = 400$ m, las
distancias son

$$
r_1 = \sqrt{1000^2+250^2} = 1030{,}8\ \text{m}, \qquad r_2 = \sqrt{1000^2+550^2} = 1141{,}3\ \text{m}
$$

En el segundo máximo las señales llegan en fase, se refuerzan y $r_2 - r_1 =
2\lambda$:

$$
\lambda = \frac{110{,}5}{2} = 55{,}2\ \text{m}
$$

El siguiente mínimo exige $r_2 - r_1 = \tfrac{5}{2}\lambda = 138{,}1$ m:

$$
\sqrt{1000^2+(y+150)^2} - \sqrt{1000^2+(y-150)^2} = 138{,}1 \quad\Rightarrow\quad y = 523\ \text{m}
$$

El auto debe avanzar unos 123 m más. La aproximación de ángulos pequeños no
sirve aquí, porque $y$ no es pequeño frente a 1000 m.

{{< /details >}}

## Problema 5

**Doble rendija con electrones.** Un flujo de electrones con energía de $0{,}5$
eV incide en un par de ranuras muy delgadas, las cuales están separadas por 10
µm. ¿Cuál es la distancia entre mínimos adyacentes en una pantalla colocada a 20
m detrás de las rendijas? ($m_e = 9{,}108\times10^{-31}$ kg, $1\ \text{eV} =
1{,}602\times10^{-19}$ J)

{{< details "Solución" >}}

La longitud de onda de De Broglie es

$$
\lambda = \frac{h}{\sqrt{2m_eE}} = \frac{6{,}626\times10^{-34}}{\sqrt{2(9{,}108\times10^{-31})(8{,}01\times10^{-20})}} = 1{,}73\times10^{-9}\ \text{m}
$$

La distancia entre mínimos adyacentes es la misma que entre máximos:

$$
\Delta y = \frac{\lambda L}{d} = \frac{(1{,}73\times10^{-9})(20)}{10^{-5}} = 3{,}5\ \text{mm}
$$

{{< /details >}}
