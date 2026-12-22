---
title: "Física Electrónica I: examen parcial 2021-II"
layout: "exam"
exam: "Examen parcial"
semester: "2021-II"
author: "oscar-rolando-baltuano-elias"
original: "https://drive.google.com/file/d/1sKH6vjpD1ab08tpPyfx7YVfMioN5h9Df/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 2 de diciembre de 2021. Duración: 2 horas.

## Problema 1

En el circuito que se muestra en la figura, calcule el valor de la corriente
$i$.

{{< img src="circuito.png" alt="Circuito de tres mallas con fuentes de 5 V, 12 V y 15 V. La fuente de 12 V tiene su terminal positivo en el nudo inferior central. La corriente i va de ese nudo hacia la derecha por una resistencia de 2 kΩ" >}}

{{< details "Solución" >}}

Usamos el método de nudos. Tomamos como referencia el nudo inferior central,
donde $V = 0$. La línea larga de cada batería es su terminal positivo.

- La fuente de 12 V tiene el positivo en la referencia. El nudo central está a
  $-12$ V.
- La fuente de 5 V tiene el positivo en la referencia. Su otro terminal está a
  $-5$ V.
- La fuente de 15 V tiene el positivo en el nudo derecho, de voltaje $V_C$. Su
  otro terminal está a $V_C - 15$.

Sea $V_A$ el voltaje del nudo superior. Con las resistencias en kΩ y las
corrientes en mA, la ley de corrientes en $A$ y en $C$ da

$$
\frac{V_A+5}{2} + \frac{V_A+12}{1} + \frac{V_A-V_C}{3} = 0
$$

$$
\frac{V_C-V_A}{3} + \frac{V_C}{2} + \frac{(V_C-15)+12}{2} = 0
$$

Al multiplicar por 6 quedan

$$
11V_A - 2V_C = -87, \qquad -2V_A + 8V_C = 9
$$

La solución es $V_A = -8.07$ V y $V_C = -0.893$ V. La corriente pedida va de la
referencia al nudo $C$:

$$
i = \frac{0 - V_C}{2\ \text{k}\Omega} = \frac{25}{56}\ \text{mA} \approx 0.446\ \text{mA}
$$

{{< /details >}}

## Problema 2

En el circuito CR siguiente, la señal de entrada es una onda rectangular como la
que se muestra. Determine, tanto para la carga como para la descarga del
condensador:

1. Las ecuaciones de la corriente $i(t)$.
2. Los voltajes en la resistencia, $V_{R1}(t)$.

{{< img src="circuito-cr.png" alt="Circuito CR: la entrada Vi pasa por un condensador C1 de 1 µF y la salida Vo se toma en una resistencia R1 de 2 kΩ conectada a tierra" >}}

{{< img src="onda.png" alt="Onda rectangular de entrada entre +5 V y −5 V, con periodo de 40 µs" >}}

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

Calcule el valor de la corriente $I$ que entrega la fuente de alimentación. La
fuente de voltaje entrega una onda sinusoidal de $10$ V de valor pico y una
frecuencia de $2$ kHz. Además, $R = 100\ \Omega$, $L = 97.5\ \mu\text{H}$ y $C =
65\ \mu\text{F}$.

{{< img src="rlc-paralelo.png" alt="Fuente de voltaje V en paralelo con una resistencia R, una bobina L y un condensador C; la corriente I sale de la fuente" >}}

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

## Problema 4

Explique brevemente los siguientes conceptos:

1. Impedancia
2. Fasor
3. Fuente de voltaje
4. Constante tau
5. Inductor
6. Resonancia
7. Reactancia
8. Subamortiguado

{{< details "Solución" >}}

1. **Impedancia.** Es el cociente $Z = V/I$ entre los fasores de voltaje y
   corriente. Es un número complejo, $Z = R + jX$, y se mide en ohmios. Extiende
   la ley de Ohm a la corriente alterna.
2. **Fasor.** Es un número complejo que guarda la amplitud y la fase de una
   señal sinusoidal de frecuencia fija. La señal es la parte real de $V
   e^{j\omega t}$.
3. **Fuente de voltaje.** Es un elemento que mantiene un voltaje dado entre sus
   terminales. Si es ideal, ese voltaje no depende de la corriente. Una fuente
   real tiene una resistencia interna en serie.
4. **Constante tau.** Es el tiempo característico de un circuito de primer
   orden: $\tau = RC$ o $\tau = L/R$. En un tiempo $\tau$ se completa el 63 %
   del cambio, y después de $5\tau$ se completa más del 99 %.
5. **Inductor.** Es un elemento que guarda energía en un campo magnético, $E =
   \frac{1}{2}LI^2$. Cumple $v = L\,di/dt$, así que su corriente no puede
   cambiar de golpe.
6. **Resonancia.** Es la condición en la que las reactancias inductiva y
   capacitiva se cancelan. Ocurre en $\omega_0 = 1/\sqrt{LC}$. El circuito se ve
   resistivo desde la fuente.
7. **Reactancia.** Es la parte imaginaria de la impedancia. Vale $\omega L$ para
   una bobina y $-1/\omega C$ para un condensador. No disipa energía.
8. **Subamortiguado.** Es la respuesta de un circuito de segundo orden con poco
   amortiguamiento, $\alpha < \omega_0$. El circuito oscila con una amplitud que
   decae de forma exponencial.

{{< /details >}}
