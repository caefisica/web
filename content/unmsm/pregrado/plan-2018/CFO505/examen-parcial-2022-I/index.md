---
title: "Física Moderna I: examen parcial 2022-I"
layout: "exam"
exam: "Examen parcial"
semester: "2022-I"
author: "sthy-warren-flores-daorta"
original: "https://drive.google.com/file/d/1FDE31O-LNEUWyMlQWJxmw99Nvt8hr9VA/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 12 de julio de 2022. Cada problema vale 4 puntos.

## Problema 1

Dos ranuras separadas 0,26 mm se colocan a 0,7 m de una pantalla y se las
ilumina con luz coherente con longitud de onda de 660 nm. La intensidad en el
centro del máximo central ($\theta=0^\circ$) es $I_0$.

a) ¿Cuál es la distancia sobre la pantalla desde el centro del máximo central al
primer mínimo?

b) ¿Cuál es la distancia sobre la pantalla desde el centro del máximo central al
punto donde la intensidad ha caído a $I_0/2$?

{{< details "Solución" >}}

Con ángulos pequeños, la intensidad a una distancia $y$ del centro es

$$
I = I_0\cos^2\left(\frac{\pi d\,y}{\lambda D}\right)
$$

a) El primer mínimo está donde el argumento vale $\pi/2$:

$$
y = \frac{\lambda D}{2d} = \frac{660\times10^{-9}\times0{,}7}{2\times0{,}26\times10^{-3}} = 0{,}89\ \text{mm}
$$

b) La intensidad es $I_0/2$ donde el argumento vale $\pi/4$, a la mitad de la
distancia anterior: $y=\lambda D/4d=0{,}44$ mm.

{{< /details >}}

## Problema 2

Se iluminan dos ranuras idénticas con luz láser de longitud de onda
$\lambda=500$ nm, con lo cual se produce un patrón de interferencia en una
pantalla situada a 90 cm de las ranuras. Las bandas brillantes están a 1 cm unas
de otras, y en el patrón faltan las terceras bandas brillantes a ambos lados del
máximo central. Determine el ancho y la separación de las dos ranuras.

{{< details "Solución" >}}

Las bandas brillantes están separadas $\Delta y=\lambda D/d$:

$$
d = \frac{\lambda D}{\Delta y} = \frac{500\times10^{-9}\times0{,}90}{0{,}010} = 45\ \text{μm}
$$

La tercera banda falta porque allí cae el primer mínimo de difracción de cada
ranura. Las dos condiciones ocurren en el mismo ángulo,
$d\operatorname{sen}\theta=3\lambda$ y $a\operatorname{sen}\theta=\lambda$:

$$
a = \frac d3 = 15\ \text{μm}
$$

La separación entre los centros de las ranuras es 45 μm y el ancho de cada una,
15 μm.

{{< /details >}}

## Problema 3

Una nave espacial extraterrestre vuela en lo alto a gran distancia mientras
usted se halla en el patio de su casa. Usted ve que su reflector se enciende
durante 0,190 s. Según la medición del primer oficial de la nave espacial, el
reflector permanece encendido durante 12,0 ms.

a) ¿Cuál de estos dos tiempos medidos es el tiempo propio?

b) ¿Cuál es la rapidez de la nave con respecto a la Tierra, expresada como
fracción de la rapidez $c$ de la luz?

{{< details "Solución" >}}

a) El tiempo propio es el de la nave, 12,0 ms. El reflector va en la nave, así
que para el oficial se enciende y se apaga en el mismo lugar.

b) La dilatación del tiempo da

$$
\gamma = \frac{0{,}190}{0{,}0120} = 15{,}8, \qquad \frac vc = \sqrt{1-\frac1{\gamma^2}} = 0{,}998
$$

{{< /details >}}

## Problema 4

Dos partículas creadas en un acelerador de alta energía se desplazan en sentidos
opuestos. La rapidez de una de las partículas, medida en el laboratorio, es de
$0{,}650c$, y la rapidez de cada partícula con respecto a la otra es de
$0{,}950c$. ¿Cuál es la rapidez de la segunda partícula, medida en el
laboratorio?

{{< details "Solución" >}}

Sea $u$ la rapidez que se busca, en unidades de $c$. Las partículas van en
sentidos opuestos, así que su rapidez relativa es

$$
0{,}950 = \frac{u+0{,}650}{1+0{,}650\,u}
$$

Se despeja $u$:

$$
u = \frac{0{,}950-0{,}650}{1-0{,}950\times0{,}650} = 0{,}784
$$

La segunda partícula tiene una rapidez de $0{,}784c$ en el laboratorio.

{{< /details >}}

## Problema 5

Dos estrellas, que se comportan como cuerpos negros ideales, irradian la misma
energía total por segundo. La más fría tiene una temperatura $T$ en su
superficie y un diámetro que es 3,0 veces el diámetro de la estrella más
caliente.

a) ¿Cuál es la temperatura de la estrella más caliente en términos de $T$?

b) ¿Cuál es la razón entre la longitud de onda de máxima intensidad de la
estrella caliente y la longitud de onda de máxima intensidad de la estrella
fría?

{{< details "Solución" >}}

a) La potencia total es $P=\sigma T^4\,\pi D^2$, con $D$ el diámetro. Al igualar
las dos potencias:

$$
T_c^4D^2 = T^4(3{,}0D)^2 \quad\Rightarrow\quad T_c = \sqrt{3{,}0}\;T = 1{,}7\,T
$$

b) Por la ley de Wien, $\lambda_\text{máx}$ es inversamente proporcional a la
temperatura:

$$
\frac{\lambda_c}{\lambda_f} = \frac{T}{T_c} = \frac{1}{\sqrt{3{,}0}} = 0{,}58
$$

{{< /details >}}
