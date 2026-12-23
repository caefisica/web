---
title: "Física Electrónica I: examen sustitutorio 2022-II"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2022-II"
author: "oscar-rolando-baltuano-elias"
original: "https://drive.google.com/file/d/16WmOar4hqK-VUVxWyfpaUizuH8SY41-P/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 29 de diciembre de 2022. Duración: 1 hora y 15 minutos.

## Problema 1

Sobre el circuito RC que se observa a continuación se aplica una onda
rectangular con valor máximo de $+12$ V, valor mínimo de $-12$ V y frecuencia de
$50$ Hz. Grafique la forma de onda del voltaje que se obtendría en el capacitor
y determine las ecuaciones que describirían esta forma de onda. (Sugerencia:
utilice el teorema de Thévenin).

{{< svg src="onda.typ" alt="Onda rectangular entre +12 V y −12 V con periodo de 20 ms" >}}

{{< svg src="circuito-rc.typ" alt="Fuente de onda rectangular con una resistencia de 2 kΩ en cada conductor, conectada a un condensador de 100 nF en paralelo con una resistencia de 4 kΩ" >}}

{{< details "Solución" >}}

Quitamos el capacitor y buscamos el equivalente de Thévenin entre sus
terminales. Las dos resistencias de 2 kΩ están en serie con la fuente:

$$
V_{th} = \pm 12\cdot\frac{4}{2+2+4} = \pm 6\ \text{V}, \qquad
R_{th} = (2+2)\parallel 4 = 2\ \text{k}\Omega
$$

La constante de tiempo es

$$
\tau = R_{th}C = (2\ \text{k}\Omega)(100\ \text{nF}) = 0.2\ \text{ms}
$$

El periodo es $T = 1/50 = 20$ ms. Cada nivel dura $10$ ms, que son $50\tau$. El
capacitor llega a su valor final mucho antes de cada salto. Por eso cada tramo
empieza en $\mp 6$ V y termina en $\pm 6$ V.

Medimos $t$ desde el inicio de cada tramo. Cuando la fuente está en $+12$ V,

$$
v_C(t) = 6 - 12\,e^{-t/0.2\,\text{ms}}\ \text{V}
$$

Cuando la fuente está en $-12$ V,

$$
v_C(t) = -6 + 12\,e^{-t/0.2\,\text{ms}}\ \text{V}
$$

Si el capacitor empieza descargado, solo el primer tramo es distinto: $v_C(t) =
6\,(1-e^{-t/0.2\,\text{ms}})$ V.

{{< svg src="voltaje-capacitor.typ" alt="Voltaje del capacitor: sube de −6 V a +6 V en cerca de 1 ms, se mantiene, y a los 10 ms baja de +6 V a −6 V de la misma forma" >}}

La onda es casi rectangular, con los bordes redondeados y la mitad de la
amplitud de la fuente.

{{< /details >}}

## Problema 2

Calcule el valor de la corriente $I$ que entrega la fuente de alimentación. La
fuente de voltaje entrega una onda sinusoidal de $10$ V de valor pico y una
frecuencia de $2$ kHz. Además, $R = 100\ \Omega$, $L = 97.5\ \mu\text{H}$ y $C =
65\ \mu\text{F}$.

{{< svg src="../examen-parcial-2021-II/rlc-paralelo.typ" alt="Fuente de voltaje V en paralelo con una resistencia R, una bobina L y un condensador C; la corriente I sale de la fuente" >}}

{{< details "Solución" >}}

Con $\omega = 2\pi(2000) = 12566$ rad/s, las reactancias son

$$
X_L = \omega L = 1.2252\ \Omega, \qquad
X_C = \frac{1}{\omega C} = 1.2243\ \Omega
$$

Son casi iguales. El circuito está prácticamente en resonancia, porque

$$
f_0 = \frac{1}{2\pi\sqrt{LC}} = 1999\ \text{Hz}
$$

Los tres elementos tienen el mismo voltaje, así que sumamos las corrientes con
la admitancia:

$$
Y = \frac{1}{R} + j\left(\frac{1}{X_C}-\frac{1}{X_L}\right)
= 0.0100 + j\,0.0006\ \text{S}
$$

$$
I = VY = 0.100 + j\,0.006\ \text{A}
\quad\Rightarrow\quad
|I| \approx 0.100\ \text{A de valor pico}
$$

La corriente se adelanta $3.6^\circ$ al voltaje. En la práctica, la fuente solo
alimenta a la resistencia: $I \approx V/R = 100$ mA de pico, o $71$ mA eficaces.

Por la bobina y el condensador circulan unos $10/1.225 = 8.2$ A de pico cada
uno. Esas corrientes tienen sentidos opuestos en todo momento y se cancelan casi
por completo, así que no pasan por la fuente.

{{< /details >}}

## Problema 3

En el circuito que se muestra, calcule la corriente $i$ que circula a través de
la resistencia de carga $R_L = 10\ \text{k}\Omega$. (Sugerencia: utilice el
teorema de Thévenin).

{{< svg src="circuito.typ" alt="Fuente de corriente de 2 mA hacia arriba, resistencias de 10 kΩ y 5 kΩ en la rama izquierda, 10 kΩ en el centro, fuente de 6 V con el positivo hacia abajo y 5 kΩ en la rama derecha, fuente de 5 V abajo con el positivo a la izquierda, y RL de 10 kΩ a la derecha con la corriente i hacia abajo" >}}

{{< details "Solución" >}}

Quitamos $R_L$ y tomamos como referencia su terminal inferior.

**Voltaje de Thévenin.** Sea $V$ el voltaje del terminal superior. La fuente de
$6$ V fija el nudo derecho en $V+6$. La fuente de $5$ V fija el nudo inferior
izquierdo en $5$ V. Sea $V_2$ el nudo central izquierdo. Con las resistencias en
kΩ y las corrientes en mA, la ley de corrientes en $V_2$ da

$$
\frac{V_2-V}{10} + \frac{V_2-(V+6)}{10} + \frac{V_2-5}{5} = 0
\quad\Rightarrow\quad V_2 = \frac{V+8}{2}
$$

La fuente de $6$ V une el terminal superior con el nudo derecho. Tratamos los
dos como un supernudo, al que entran $2$ mA:

$$
\frac{V-V_2}{10} + \frac{V+6-V_2}{10} + \frac{V+6}{5} = 2
\quad\Rightarrow\quad 2V - V_2 = 1
$$

Al reemplazar $V_2$ se obtiene $V_{th} = V = \frac{10}{3}$ V.

**Resistencia de Thévenin.** Apagamos las fuentes: la de corriente queda abierta
y las de voltaje en cortocircuito. Las dos resistencias de 10 kΩ quedan en
paralelo, en serie con la de 5 kΩ de la izquierda. Ese grupo queda en paralelo
con la otra de 5 kΩ:

$$
R_{th} = \left[(10\parallel 10)+5\right]\parallel 5 = 10\parallel 5
= \frac{10}{3}\ \text{k}\Omega
$$

**Corriente en la carga.**

$$
i = \frac{V_{th}}{R_{th}+R_L} = \frac{10/3}{10/3+10}\ \text{mA} = 0.25\ \text{mA}
$$

{{< /details >}}
