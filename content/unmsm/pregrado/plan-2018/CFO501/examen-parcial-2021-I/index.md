---
title: "Óptica: examen parcial 2021-I"
layout: "exam"
exam: "Examen parcial"
semester: "2021-I"
author: "victor-anthony-garcia-rivera"
original: "https://drive.google.com/file/d/1FWd6OPnP_YI7dCav5WQMyaSXGEr8eIqQ/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Máximos de una rendija** (2 puntos). Encuentre la intensidad relativa entre el
enésimo máximo y la zona brillante central en un patrón de difracción de
Fraunhofer de una rendija.

{{< details "Solución" >}}

Para una rendija de ancho $a$,

$$
\frac{I}{I_0} = \left(\frac{\operatorname{sen}\beta}{\beta}\right)^2, \qquad \beta = \frac{\pi a\operatorname{sen}\theta}{\lambda}
$$

Los máximos secundarios cumplen $\tan\beta = \beta$. Están casi a la mitad entre
dos mínimos, en $\beta_n \approx (n+\tfrac{1}{2})\pi$, donde
$\operatorname{sen}^2\beta_n \approx 1$:

$$
\frac{I_n}{I_0} \approx \frac{1}{\left(n+\frac{1}{2}\right)^2\pi^2}
$$

| $n$ | Aproximación | Valor exacto |
| --- | ------------ | ------------ |
| 1   | $0{,}0450$   | $0{,}0472$   |
| 2   | $0{,}0162$   | $0{,}0165$   |
| 3   | $0{,}0083$   | $0{,}0083$   |

{{< /details >}}

## Problema 2

**Anillos de Newton** (2 puntos). El radio de curvatura de la superficie convexa
de una lente plana convexa es de 30 cm. Esta lente está colocada, con la cara
convexa hacia abajo, sobre una lámina plana de vidrio. Este arreglo es iluminado
desde arriba con una $\lambda = 650$ nm. Calcular el diámetro del tercer anillo
brillante en la figura de interferencia.

{{< details "Solución" >}}

La capa de aire a la distancia $r$ del centro tiene espesor $t \approx r^2/2R$.
Uno de los dos reflejos invierte su fase, así que los anillos brillantes cumplen
$2t = (m+\tfrac{1}{2})\lambda$:

$$
r_m = \sqrt{\left(m+\tfrac{1}{2}\right)\lambda R}
$$

El primer anillo tiene $m = 0$ y el tercero, $m = 2$:

$$
r = \sqrt{2{,}5(650\times10^{-9})(0{,}30)} = 0{,}698\ \text{mm}, \qquad D = 1{,}40\ \text{mm}
$$

{{< /details >}}

## Problema 3

**Poder de resolución** (2 puntos). ¿Cuál debe ser el poder de resolución de una
red de difracción capaz de resolver estas $\lambda_1 = 546{,}07532$ nm y
$\lambda_2 = 546{,}07355$ nm en el tercer orden?

{{< details "Solución" >}}

$$
\mathcal{R} = \frac{\lambda}{\Delta\lambda} = \frac{546{,}074}{0{,}00177} = 3{,}09\times10^5
$$

Como $\mathcal{R} = mN$, en el tercer orden la luz debe cubrir $N =
\mathcal{R}/3 \approx 1{,}03\times10^5$ líneas.

{{< /details >}}

## Problema 4

**Difracción de Bragg** (3 puntos). Si los planos de una red cristalina están
separados por $3{,}5$ Å, ¿qué longitud de ondas electromagnéticas se requiere
para que el primer máximo de la interferencia de Bragg se presente, cuando las
ondas inciden en los planos con un ángulo de $15^\circ$, y en qué parte del
espectro electromagnético se encuentran dichas ondas? ¿En cuáles otros ángulos
ocurrirán máximos de interferencia con luminosidad intensa?

{{< details "Solución" >}}

De la ley de Bragg, $2d\operatorname{sen}\theta = m\lambda$, con $m = 1$:

$$
\lambda = 2(3{,}5)\operatorname{sen}15^\circ = 1{,}81\ \text{Å}
$$

Son rayos X. Los otros ángulos cumplen $\operatorname{sen}\theta_m =
m\operatorname{sen}15^\circ$:

- $m = 2$: $\theta = 31{,}2^\circ$
- $m = 3$: $\theta = 50{,}9^\circ$

Con $m = 4$ el seno pasaría de 1, así que no hay más máximos.

{{< /details >}}

## Problema 5

**Luz parcialmente polarizada** (3 puntos). Sea un haz de luz natural como una
mixtura de luz polarizada y no. Cuando este haz de luz atraviesa por una lámina
polaroide, se encuentra que la intensidad de la luz transmitida puede variar por
un factor de cinco, dependiendo de la orientación del polaroide. Encontrar las
intensidades relativas de las dos componentes (polarizada y no) del haz
incidente.

{{< details "Solución" >}}

Sean $I_p$ la parte con polarización lineal e $I_n$ la natural. El polaroide
deja pasar siempre $I_n/2$, y de la otra parte entre 0 e $I_p$:

$$
\frac{I_{\max}}{I_{\min}} = \frac{I_p + I_n/2}{I_n/2} = 5 \quad\Rightarrow\quad I_p = 2I_n
$$

Dos tercios de la intensidad corresponden a la luz polarizada y un tercio a la
no polarizada.

{{< /details >}}

## Problema 6

**Ley de Malus** (3 puntos). Una luz polarizada incide sobre un disco
polarizador con la dirección $\vec{E}_0$ paralela a la dirección del eje de
transmisión. ¿Qué ángulo debe girar el polarizador para que la intensidad del
haz de luz transmitida se vea reducida en un factor de 3, 5 y 10?

{{< details "Solución" >}}

De $I = I_0\cos^2\theta = I_0/k$ se obtiene $\theta = \arccos(1/\sqrt{k})$:

- $k = 3$: $\theta = 54{,}7^\circ$
- $k = 5$: $\theta = 63{,}4^\circ$
- $k = 10$: $\theta = 71{,}6^\circ$

{{< /details >}}

## Problema 7

**Doble rendija** (3 puntos). En una pantalla de observación, tenemos que la
franja brillante de tercer orden está a $4{,}2$ cm del eje central (que pasa por
el centro de la pantalla que contiene las dos rendijas que producen la
difracción y la pantalla de observación). La pantalla de observación está a una
distancia de $1{,}6$ m de la fuente de luz (la doble rendija, cuya distancia de
separación es de $0{,}04$ mm).

a) Determine la longitud de la onda de luz.

b) Calcular la distancia entre las franjas brillantes adyacentes.

{{< details "Solución" >}}

a)

$$
\lambda = \frac{yd}{mL} = \frac{(4{,}2\times10^{-2})(4\times10^{-5})}{3(1{,}6)} = 350\ \text{nm}
$$

Es luz ultravioleta: las franjas se registran con un detector, no a simple
vista.

b)

$$
\Delta y = \frac{\lambda L}{d} = \frac{y}{3} = 1{,}4\ \text{cm}
$$

{{< /details >}}

## Problema 8

**Película de aceite** (4 puntos). Una película de aceite ($n = 1{,}45$) que
flota sobre agua es iluminada por luz blanca con incidencia normal. La película
es de 280 nm de grosor. Encuentre:

a) La longitud de onda en la región visible de la luz reflejada.

b) La longitud de onda en la región visible de la luz transmitida.

{{< details "Solución" >}}

El camino óptico dentro de la película es $2nt = 2(1{,}45)(280) = 812$ nm. El
reflejo en la cara superior invierte la fase, porque el aceite tiene mayor
índice que el aire. El de la cara inferior no la invierte, porque el agua
($1{,}33$) tiene menor índice que el aceite.

a) La luz reflejada se refuerza si $2nt = (m+\tfrac{1}{2})\lambda$. Con $m = 0$,
1 y 2 resultan 1624, 541 y 325 nm. La única visible es **541 nm**, verde.

b) La transmitida se refuerza cuando la reflejada se anula, $2nt = m\lambda$.
Con $m = 1$ y 2 resultan 812 y 406 nm. La visible es **406 nm**, violeta.

{{< /details >}}

## Problema 9

**Polarizador giratorio** (4 puntos). Si los ejes de transmisión de los discos
polarizadores de la izquierda y derecha son perpendiculares, ver figura de
abajo, y el disco central gira sobre el eje común con una velocidad angular
$\omega$, encuentre el valor de la intensidad del haz de luz que sale por la
derecha cuando un haz de luz no polarizada incide sobre el polarizador izquierdo
con intensidad $I_{\max}$.

{{< svg src="polarizadores.typ" alt="Tres discos polarizadores. Los de los extremos están fijos con ejes perpendiculares y el central gira un ángulo theta igual a omega t" >}}

{{< details "Solución" >}}

El primer disco deja pasar la mitad de la luz natural, $I_{\max}/2$. El central
forma un ángulo $\omega t$ con el primero y $90^\circ - \omega t$ con el
tercero:

$$
I = \frac{I_{\max}}{2}\cos^2\omega t\operatorname{sen}^2\omega t = \frac{I_{\max}}{8}\operatorname{sen}^2 2\omega t
$$

$$
I = \frac{I_{\max}}{16}\left(1-\cos4\omega t\right)
$$

La intensidad oscila con frecuencia $4\omega$, entre 0 e $I_{\max}/8$.

{{< /details >}}
