---
title: "Física Electrónica I: examen final 2022-II"
layout: "exam"
exam: "Examen final"
semester: "2022-II"
author: "oscar-rolando-baltuano-elias"
original: "https://drive.google.com/file/d/10RvTnoHZzoHdyVJQ55R5FMmsOtkb_vTj/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 21 de diciembre de 2022. Duración: 1 hora.

## Problema 1

En el circuito con diodos que se muestra, determine la corriente que circula en
las resistencias $R_1$ y $R_2$.

{{< img src="diodos.png" alt="Fuente V1 de 12 V, resistencia R1 de 5 kΩ en paralelo con el diodo D1, y resistencia R2 de 2 kΩ en paralelo con el diodo D2, que apunta hacia arriba" >}}

{{< details "Solución" >}}

Usamos el modelo de caída constante con $0.7$ V, un valor típico para el silicio
del 1N4148.

$D_1$ apunta en el sentido de la corriente que entrega la fuente, así que
conduce. $D_2$ tiene el cátodo en el lado positivo de $R_2$, así que está en
inversa y no conduce.

El voltaje en $R_1$ es el del diodo $D_1$:

$$
I_{R1} = \frac{0.7\ \text{V}}{5\ \text{k}\Omega} = 0.14\ \text{mA}
$$

El resto del voltaje cae en $R_2$:

$$
I_{R2} = \frac{12 - 0.7}{2\ \text{k}\Omega} = 5.65\ \text{mA}
$$

Comprobación: por $D_1$ pasan $5.65 - 0.14 = 5.51$ mA en sentido directo, y
$D_2$ soporta $11.3$ V en inversa.

Con diodos ideales, $D_1$ es un cortocircuito. Entonces $I_{R1} = 0$ e $I_{R2} =
6$ mA.

{{< /details >}}

## Problema 2

En el circuito RL siguiente, determine:

1. La función de transferencia $H(s)$.
2. El valor de los polos y los ceros de $H(s)$.
3. ¿Qué conclusión se puede inferir a partir de $H(s)$ respecto del
   comportamiento del circuito en función de $s$ (frecuencia compleja)?

{{< img src="circuito-rl.png" alt="La entrada Vi pasa por una resistencia de 10 kΩ y la salida Vo se toma en una bobina de 100 µH conectada a tierra" >}}

{{< details "Solución" >}}

**1.** Es un divisor de voltaje con impedancias $R$ y $sL$:

$$
H(s) = \frac{V_o}{V_i} = \frac{sL}{R+sL} = \frac{s}{s+R/L}
$$

**2.** Hay un cero en $s = 0$ y un polo en

$$
s = -\frac{R}{L} = -\frac{10^4\ \Omega}{10^{-4}\ \text{H}} = -10^8\ \text{rad/s}
$$

**3.** Con $s = j\omega$ y $\omega_c = R/L$,

$$
|H| = \frac{\omega/\omega_c}{\sqrt{1+(\omega/\omega_c)^2}}
$$

- Si $\omega \to 0$, $|H| \to 0$. La bobina se comporta como un cortocircuito.
- Si $\omega = \omega_c$, $|H| = 1/\sqrt{2}$. La frecuencia de corte es $f_c =
  \omega_c/2\pi = 15.9$ MHz.
- Si $\omega \to \infty$, $|H| \to 1$. La bobina se comporta como un circuito
  abierto.

El circuito es un filtro pasa-altas de primer orden. Es estable porque el polo
está en el semiplano izquierdo. Su respuesta transitoria decae con $\tau = L/R =
10$ ns.

{{< /details >}}

## Problema 3

¿Qué se entiende por modelo de un diodo? Explique en forma resumida cuál es la
ventaja o desventaja de cada modelo.

{{< details "Solución" >}}

Un modelo de un diodo es una descripción simplificada de su curva de corriente y
voltaje. Reemplaza al diodo real por una ecuación o por elementos simples para
poder resolver el circuito.

- **Diodo ideal.** Es un cortocircuito en directa y un circuito abierto en
  inversa. Es el más rápido de usar. Ignora la caída de $0.7$ V, así que falla
  cuando los voltajes del circuito son pequeños.
- **Caída constante.** En directa equivale a una fuente de unos $0.7$ V. Es
  simple y basta para la mayoría de los cálculos a mano. No muestra que el
  voltaje cambia un poco con la corriente.
- **Lineal por tramos.** Añade una resistencia $r_d$ en serie con la fuente de
  $0.7$ V. Es más preciso con corrientes grandes. Hay que elegir $r_d$ para la
  zona de trabajo.
- **Exponencial.** Usa la ecuación de Shockley, $I = I_s(e^{V/nV_T}-1)$. Es el
  más preciso de los cuatro. Lleva a ecuaciones no lineales que se resuelven con
  métodos numéricos o con la recta de carga.

{{< /details >}}

## Problema 4

Explique brevemente los siguientes conceptos:

1. Resonancia
2. Reactancia
3. Impedancia
4. Fasor
5. Filtro pasa-banda
6. Diodo rectificador
7. Circuito tanque (sintonizador)

{{< details "Solución" >}}

1. **Resonancia.** Es la condición en la que las reactancias inductiva y
   capacitiva se cancelan. Ocurre en $\omega_0 = 1/\sqrt{LC}$. El circuito se ve
   resistivo desde la fuente.
2. **Reactancia.** Es la parte imaginaria de la impedancia. Vale $\omega L$ para
   una bobina y $-1/\omega C$ para un condensador. No disipa energía.
3. **Impedancia.** Es el cociente $Z = V/I$ entre los fasores de voltaje y
   corriente. Es un número complejo, $Z = R + jX$, y se mide en ohmios.
4. **Fasor.** Es un número complejo que guarda la amplitud y la fase de una
   señal sinusoidal de frecuencia fija.
5. **Filtro pasa-banda.** Es un circuito que deja pasar las frecuencias entre
   dos cortes, $f_1$ y $f_2$, y atenúa las demás. Su ancho de banda es $f_2 -
   f_1$.
6. **Diodo rectificador.** Es un diodo hecho para convertir corriente alterna en
   corriente continua pulsante. Conduce en un solo sentido y soporta corrientes
   y voltajes inversos altos.
7. **Circuito tanque.** Es una bobina en paralelo con un condensador. La energía
   pasa del campo magnético al eléctrico y de vuelta con frecuencia $f_0 =
   1/(2\pi\sqrt{LC})$. En esa frecuencia su impedancia es máxima. Por eso sirve
   para sintonizar una emisora de radio.

{{< /details >}}
