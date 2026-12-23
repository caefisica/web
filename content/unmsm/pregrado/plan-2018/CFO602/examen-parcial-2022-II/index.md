---
title: "Física Electrónica I: examen parcial 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
author: "oscar-rolando-baltuano-elias"
original: "https://drive.google.com/file/d/1Ly8qnpX5i7uZDzVo_htrqdjxey6xV_gk/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 12 de noviembre de 2022. Duración: 1 hora y 30 minutos.

## Problema 1

En el circuito que se muestra en la figura, calcule el valor de la corriente
$i$.

{{< svg src="circuito.typ" alt="Circuito con una fuente de 10 V a la izquierda, una rama central con 1 kΩ, una fuente de 5 V y 2 kΩ, una rama derecha con 2 kΩ y 1 kΩ, y una resistencia de 3 kΩ entre ambas ramas por donde pasa i hacia la derecha" >}}

{{< details "Solución" >}}

Usamos el método de nudos con referencia en el conductor inferior. El conductor
superior está a $10$ V. Llamamos $V_M$ al nudo central y $V_D$ al nudo derecho.
Con las resistencias en kΩ y las corrientes en mA,

$$
\frac{V_M-10}{1} + \frac{V_M-V_D}{3} + \frac{V_M-5}{2} = 0
$$

$$
\frac{V_D-10}{2} + \frac{V_D-V_M}{3} + \frac{V_D}{1} = 0
$$

Al multiplicar por 6 quedan

$$
11V_M - 2V_D = 75, \qquad -2V_M + 11V_D = 30
$$

La solución es $V_M = 7.56$ V y $V_D = 4.10$ V. Entonces

$$
i = \frac{V_M - V_D}{3\ \text{k}\Omega} = \frac{15}{13}\ \text{mA} \approx 1.15\ \text{mA}
$$

{{< /details >}}

## Problema 2

En el circuito CR siguiente, la señal de entrada es una onda rectangular como la
que se muestra. Determine, tanto para la carga como para la descarga del
condensador:

1. Las ecuaciones de la corriente $i(t)$.
2. Los voltajes en la resistencia, $V_{R1}(t)$.

{{< svg src="../examen-parcial-2021-II/circuito-cr.typ" alt="Circuito CR: la entrada Vi pasa por un condensador C1 de 1 µF y la salida Vo se toma en una resistencia R1 de 2 kΩ conectada a tierra" >}}

{{< svg src="../examen-parcial-2021-II/onda.typ" alt="Onda rectangular de entrada entre +5 V y −5 V, con periodo de 40 µs" >}}

{{< details "Solución" >}}

La constante de tiempo es

$$
\tau = R_1C_1 = (2\ \text{k}\Omega)(1\ \mu\text{F}) = 2\ \text{ms}
$$

El periodo es de $40\ \mu\text{s}$, así que cada nivel dura $T/2 = 20\
\mu\text{s} = \tau/100$. El condensador casi no tiene tiempo de cargarse. En
cada tramo medimos $t$ desde el último salto de la entrada.

**1.** En cada tramo la entrada es constante. La ley de Kirchhoff da

$$
V_i = v_C + R_1C_1\frac{dv_C}{dt}
\quad\Rightarrow\quad
i(t) = \frac{V_i - v_C(0)}{R_1}\,e^{-t/\tau}
$$

Falta $v_C(0)$. En el estado estable, el voltaje del condensador oscila entre
$-V_m$ y $+V_m$. Durante la carga parte de $-V_m$ y llega a $+V_m$ en $T/2$:

$$
V_m = 5 - (5+V_m)\,e^{-T/2\tau}
\quad\Rightarrow\quad
V_m = 5\,\frac{1-e^{-0.01}}{1+e^{-0.01}} = 0.025\ \text{V}
$$

En la carga, con $V_i = +5$ V,

$$
i(t) = \frac{5+0.025}{2\ \text{k}\Omega}\,e^{-t/\tau}
= 2.51\,e^{-t/2\,\text{ms}}\ \text{mA}
$$

En la descarga, con $V_i = -5$ V, la corriente cambia de sentido:

$$
i(t) = -2.51\,e^{-t/2\,\text{ms}}\ \text{mA}
$$

**2.** El voltaje en la resistencia es $V_{R1} = R_1 i$:

$$
V_{R1}(t) = \pm 5.025\,e^{-t/2\,\text{ms}}\ \text{V}
$$

El signo positivo es para la carga y el negativo para la descarga. En los $20\
\mu\text{s}$ de cada tramo el voltaje solo baja de $5.025$ V a $4.975$ V. La
salida es casi igual a la onda de entrada.

Si el condensador empieza descargado, en el primer tramo $v_C(0) = 0$ y la
corriente inicial es $5\ \text{V}/2\ \text{k}\Omega = 2.5$ mA.

{{< /details >}}

## Problema 3

En el circuito serie RLC, calcule los valores de voltaje en todos los
componentes y dibuje el diagrama fasorial. $V_s$ es una señal sinusoidal de $10$
kHz y $10$ V de amplitud. Además, $L = 1$ mH, $C = 0.47\ \mu\text{F}$ y $R = 47\
\Omega$.

{{< svg src="rlc-serie.typ" alt="Fuente Vs en serie con una resistencia R, una bobina L y un condensador C" >}}

{{< details "Solución" >}}

Con $\omega = 2\pi\times 10^4$ rad/s,

$$
X_L = \omega L = 62.8\ \Omega, \qquad
X_C = \frac{1}{\omega C} = 33.9\ \Omega
$$

La impedancia total es

$$
Z = R + j(X_L - X_C) = 47 + j\,29.0\ \Omega
= 55.2\ \Omega\ \angle\ 31.6^\circ
$$

La amplitud de la corriente es

$$
I = \frac{10\ \text{V}}{55.2\ \Omega} = 0.181\ \text{A}
$$

Se atrasa $31.6^\circ$ respecto a la fuente, porque $X_L > X_C$ y el circuito es
inductivo. Las amplitudes de los voltajes son

$$
V_R = IR = 8.51\ \text{V}, \qquad
V_L = IX_L = 11.38\ \text{V}, \qquad
V_C = IX_C = 6.13\ \text{V}
$$

Para el diagrama tomamos la corriente como eje horizontal. $V_R$ está en fase
con la corriente, $V_L$ se adelanta $90^\circ$ y $V_C$ se atrasa $90^\circ$.

{{< svg src="fasores.typ" alt="Diagrama fasorial: VR de 8.51 V sobre el eje horizontal, VL de 11.38 V hacia arriba, VC de 6.13 V hacia abajo y Vs de 10 V a 31.6 grados" >}}

La suma de los fasores recupera la fuente:

$$
\sqrt{V_R^2 + (V_L-V_C)^2} = \sqrt{8.51^2 + 5.25^2} = 10\ \text{V}
$$

Las amplitudes no se suman de manera directa, porque los voltajes no están en
fase. Por eso $V_L$ puede ser mayor que el voltaje de la fuente.

{{< /details >}}
