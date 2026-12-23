---
title: "Física Electrónica I: examen final 2021-II"
layout: "exam"
exam: "Examen final"
semester: "2021-II"
author: "oscar-rolando-baltuano-elias"
original: "https://drive.google.com/file/d/14b9pGG34w9xTZjF7pBZVVBiICRh-VOkk/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 29 de enero de 2022. Duración: 1 hora.

## Problema 1

En el circuito RL siguiente, determine:

1. La función de transferencia $H(s)$.
2. El valor de los polos y los ceros de $H(s)$.
3. ¿Qué conclusión se puede inferir a partir de $H(s)$ respecto del
   comportamiento del circuito en función de $s$ (frecuencia compleja)?

{{< svg src="circuito-lc.typ" alt="La entrada pasa por una bobina de 470 µH y la salida se toma en un condensador de 1 µF conectado a tierra" >}}

El enunciado dice "circuito RL", pero la figura del examen muestra una bobina y
un condensador.

{{< details "Solución" >}}

Resolvemos el circuito de la figura, con $L = 470\ \mu\text{H}$ y $C = 1\
\mu\text{F}$.

**1.** Es un divisor de voltaje con impedancias $sL$ y $1/sC$:

$$
H(s) = \frac{V_o}{V_i} = \frac{1/sC}{sL + 1/sC}
= \frac{1}{1+s^2LC} = \frac{\omega_0^2}{s^2+\omega_0^2}
$$

$$
\omega_0 = \frac{1}{\sqrt{LC}} = 4.61\times 10^4\ \text{rad/s}
$$

**2.** El denominador se anula en $s^2 = -\omega_0^2$. Hay dos polos imaginarios
conjugados:

$$
s = \pm j\omega_0 = \pm j\,4.61\times 10^4\ \text{rad/s}
$$

El numerador es constante, así que no hay ceros finitos.

**3.** Con $s = j\omega$ se obtiene $|H| = 1/|1-\omega^2/\omega_0^2|$.

- Si $\omega \ll \omega_0$, $|H| \approx 1$ y la señal pasa.
- Si $\omega \gg \omega_0$, $|H| \approx \omega_0^2/\omega^2$ y la señal se
  atenúa 40 dB por década.
- Si $\omega = \omega_0$, es decir $f_0 = 7.34$ kHz, $|H|$ crece sin límite. Es
  la resonancia.

El circuito es un filtro pasa-bajas de segundo orden. Los polos están sobre el
eje imaginario porque no hay resistencia: una oscilación libre no se amortigua.
En un circuito real, la resistencia de la bobina mueve los polos a la izquierda
y limita el pico.

{{< /details >}}

## Problema 2

En los circuitos (a) y (b) que se muestran, $V_s = 10$ V y $V_z = 5.1$ V.
Calcule la corriente $i$ y el voltaje $V$ en ambos circuitos. Todos los diodos
son de silicio con $V_u = 0.8$ V.

{{< svg src="diodos.typ" alt="Circuito (a): fuente Vs, resistencia de 1 kΩ en paralelo con un diodo, otra resistencia de 1 kΩ con voltaje V y un diodo Zener. Circuito (b): fuente Vs, resistencia superior de 5 kΩ con voltaje V, dos diodos, y resistencias de 10 kΩ, 5 kΩ y 10 kΩ, por la última pasa i" >}}

{{< details "Solución" >}}

Suponemos el estado de cada diodo, resolvemos y comprobamos el signo de las
corrientes.

**Circuito (a).** Suponemos que el diodo conduce, con $0.8$ V, y que el Zener
está en ruptura, con $5.1$ V. La ley de voltajes da

$$
V = 10 - 0.8 - 5.1 = 4.1\ \text{V}, \qquad
i = \frac{4.1\ \text{V}}{1\ \text{k}\Omega} = 4.1\ \text{mA}
$$

Comprobación: por la resistencia en paralelo con el diodo pasan $0.8$ mA. Por el
diodo pasan $4.1 - 0.8 = 3.3$ mA en sentido directo. En el Zener la corriente
entra por el cátodo, como corresponde a la ruptura.

**Circuito (b).** Suponemos que los dos diodos conducen. El nudo izquierdo está
a $0.8$ V. Sea $V_D$ el voltaje del nudo derecho. El diodo superior baja $0.8$
V, así que la ley de corrientes en ese nudo es, en mA,

$$
\frac{10-0.8-V_D}{5} + \frac{0.8-V_D}{5} = \frac{V_D}{10}
\quad\Rightarrow\quad V_D = 4\ \text{V}
$$

$$
i = \frac{4\ \text{V}}{10\ \text{k}\Omega} = 0.4\ \text{mA}, \qquad
V = 10 - 0.8 - 4 = 5.2\ \text{V}
$$

Comprobación: por el diodo superior pasan $5.2/5 = 1.04$ mA. Por el diodo
izquierdo pasan $9.2/10 + 3.2/5 = 1.56$ mA. Las dos corrientes van en sentido
directo.

{{< /details >}}

## Problema 3

En el circuito que se muestra, determine el valor del voltaje $V_o$ en función
de $V_1$ y $V_2$. Considere que todos los amplificadores operacionales son
ideales.

{{< svg src="opamps.typ" alt="Tres amplificadores operacionales. V2 entra por un divisor de 10 kΩ y 10 kΩ al primero. V1 y la salida del primero llegan por resistencias de 2.2 kΩ a la entrada inversora del segundo, con realimentación de 5.1 kΩ. El tercero es no inversor, con 4.7 kΩ y 10 kΩ" >}}

{{< details "Solución" >}}

Analizamos cada etapa por separado.

**Primera etapa.** Es un seguidor de voltaje. Su entrada no consume corriente,
así que el divisor da

$$
V_a = \frac{10}{10+10}\,V_2 = \frac{V_2}{2}
$$

En la figura del examen la salida vuelve a la entrada $+$. Un seguidor estable
necesita que vuelva a la entrada $-$. Lo más probable es que los signos estén
intercambiados por error, y resolvemos con esa lectura.

**Segunda etapa.** Es un sumador inversor:

$$
V_b = -\frac{5.1}{2.2}\left(V_1 + V_a\right)
= -2.318\left(V_1+\frac{V_2}{2}\right)
$$

**Tercera etapa.** Es un amplificador no inversor:

$$
V_o = \left(1+\frac{4.7}{10}\right)V_b = 1.47\,V_b
$$

Al juntar las tres etapas,

$$
V_o = -3.41\,V_1 - 1.70\,V_2
$$

{{< /details >}}

## Problema 4

Se conectan en serie (cascada) tres amplificadores no ideales (cuadro de línea
punteada), con impedancias $Z_i = 200\ \Omega$, $Z_o = 50\ \Omega$ y ganancia
nominal $G$ igual a 10.

1. ¿Cuál sería la ganancia total de los 3 amplificadores combinados?
2. ¿Qué condición o condiciones deberían cumplirse para que la ganancia total
   sea máxima y cuánto valdría dicha ganancia?

{{< svg src="cascada.typ" alt="Tres amplificadores iguales en cascada. Cada uno tiene una impedancia de entrada Zi a tierra, una ganancia G y una impedancia de salida Zo en serie" >}}

{{< details "Solución" >}}

**1.** La salida de cada amplificador ve la entrada del siguiente. $Z_o$ y $Z_i$
forman un divisor de voltaje:

$$
k = \frac{Z_i}{Z_i+Z_o} = \frac{200}{250} = 0.8
$$

Hay dos uniones entre etapas. Suponemos que la fuente de entrada es ideal y que
la salida final está en circuito abierto. Entonces

$$
G_T = G\,k\,G\,k\,G = 10^3\,(0.8)^2 = 640
$$

Si al final se conecta una carga $Z_L$, hay que multiplicar también por
$Z_L/(Z_L+Z_o)$.

**2.** La ganancia es máxima cuando no se pierde voltaje en las uniones, es
decir, cuando $k \to 1$. Eso pide $Z_i \gg Z_o$. En el caso ideal, $Z_i \to
\infty$ y $Z_o \to 0$, y la ganancia es

$$
G_T = G^3 = 1000
$$

{{< /details >}}
