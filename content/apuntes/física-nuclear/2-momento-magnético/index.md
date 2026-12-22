---
title: "Momento angular y momento magnético"
description:
  "Cómo se suman los momentos angulares dentro del núcleo, qué momento magnético
  resulta y qué hace un campo magnético con él."
lead:
  "Cómo se suman los momentos angulares dentro del núcleo, qué momento magnético
  resulta y qué hace un campo magnético con él."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 20
types: ["física"]
---

## Sumar momentos angulares

Al sumar dos momentos angulares $j_1$ y $j_2$, el total $J$ puede valer

$$
J = |j_1 - j_2|,\ |j_1 - j_2| + 1,\ \dots,\ j_1 + j_2, \tag{1}
$$

y sus componentes sobre un eje se suman: $M = m_1 + m_2$. Para tres momentos,
suma dos y luego agrega el tercero a cada resultado.

Para construir los estados, empieza por el de $M = J = j_1 + j_2$, que es un
solo producto. Aplica el operador que baja $M$,

$$
J_-|J, M\rangle = \hbar\sqrt{J(J + 1) - M(M - 1)}\,|J, M - 1\rangle, \tag{2}
$$

para obtener los demás. El estado que empieza la siguiente escalera, $J - 1$, es
el que queda **ortogonal** con el mismo $M$.

## El espín del núcleo

Cada nucleón tiene momento angular orbital $\ell$ y espín $\frac{1}{2}$. Su
total es $j = \ell\pm\frac{1}{2}$. La suma de todos los nucleones es el **espín
nuclear** $I$. Tres hechos evitan casi toda la cuenta:

- Los nucleones iguales se **aparean**: dos en el mismo nivel suman cero.
- Un núcleo con $Z$ y $N$ pares tiene $I = 0$.
- Con $A$ impar, $I$ es el $j$ del nucleón que queda solo.

La **paridad** dice si la función de onda cambia de signo cuando inviertes los
tres ejes. Para un nucleón es $(-1)^\ell$. Se anota junto al espín, como en
$\frac{5}{2}^+$. Los niveles se nombran con la letra de $\ell$ (s, p, d, f, g, h
para 0, 1, 2, 3, 4, 5) y con $j$: $d_{5/2}$ tiene $\ell = 2$ y $j =
\frac{5}{2}$.

## El momento magnético

Una carga que gira equivale a una espira con corriente. Para un nucleón, la
unidad natural es el **magnetón nuclear**:

$$
\mu_N = \frac{e\hbar}{2m_p} = 3.152\times10^{-8}\ \text{eV/T}. \tag{3}
$$

Es unas 1836 veces menor que el de Bohr, porque el protón es así de pesado. El
momento de un nucleón tiene una parte orbital y una de espín:

$$
\vec{\mu} = \left(g_\ell\,\vec{\ell} + g_s\,\vec{s}\right)\frac{\mu_N}{\hbar}. \tag{4}
$$

| Nucleón | $g_\ell$ | $g_s$    |
| ------- | -------- | -------- |
| Protón  | 1        | $5.586$  |
| Neutrón | 0        | $-3.826$ |

Una partícula puntual de espín $\frac{1}{2}$ tendría $g_s = 2$, y una neutra,
cero. Los valores medidos muestran que el protón y el neutrón tienen partes más
pequeñas: los quarks.

### Las líneas de Schmidt

Supón que el momento magnético de un núcleo con $A$ impar es el del nucleón
solo. Al proyectar (4) sobre $\vec{j}$ se obtiene, para $j =
\ell\pm\frac{1}{2}$,

$$
g_j = g_\ell\pm\frac{g_s - g_\ell}{2\ell + 1}, \qquad \mu = g_j\,j\,\mu_N. \tag{5}
$$

En los dos casos, eso es

$$
\frac{\mu}{\mu_N} = \begin{cases}
g_\ell\,\ell + \dfrac{g_s}{2} & j = \ell + \frac{1}{2},\\[2ex]
\dfrac{j}{j + 1}\left[g_\ell(\ell + 1) - \dfrac{g_s}{2}\right] & j = \ell - \frac{1}{2}.
\end{cases} \tag{6}
$$

**Ejemplo.** El $^{17}\text{O}$ tiene un neutrón solo en $d_{5/2}$. Con
$g_\ell = 0$, $\mu = -1.91\,\mu_N$. El valor medido es $-1.89\,\mu_N$.

No siempre sale tan bien. El $^{39}\text{K}$ tiene un protón en $d_{3/2}$, donde
$\ell = 2$ y $j = \ell - \frac{1}{2}$:

$$
\mu = \frac{3}{5}(3 - 2.793)\,\mu_N = 0.12\,\mu_N,
$$

y se mide $0.39\,\mu_N$. Casi todos los valores medidos caen **entre** las dos
líneas de (6). El nucleón solo altera un poco a los demás, y su $g_s$ dentro del
núcleo es menor que cuando está libre.

## En un campo magnético

La energía de un momento magnético en un campo $B$ es $-\vec{\mu}\cdot\vec{B}$.
Un nivel de espín $I$ se separa en $2I + 1$ niveles:

$$
E_m = -g_I\mu_NBm, \qquad m = -I, \dots, I. \tag{7}
$$

Es el **efecto Zeeman nuclear**. La distancia entre dos niveles vecinos es la
misma:

$$
\Delta E = |g_I|\,\mu_NB. \tag{8}
$$

Aquí $g_I = \mu/(I\mu_N)$. No confundas $\mu$ con $g_I$: difieren en un factor
$I$.

{{< svg src="zeeman.typ" alt="Un nivel sin campo que se abre en cuatro rectas al crecer el campo magnético. La de m igual a 3/2 baja y la de m igual a menos 3/2 sube." caption="Un nivel con $I = \frac{3}{2}$ y $\mu > 0$ en un campo magnético." >}}

**Ejemplo.** Para el protón, $I = \frac{1}{2}$ y $g_I = 5.586$. Con $B = 1$ T,
$\Delta E = 1.76\times10^{-7}$ eV. Un fotón de esa energía tiene una frecuencia

$$
\nu = \frac{\Delta E}{h} = 42.6\ \text{MHz}. \tag{9}
$$

Es la **resonancia magnética nuclear**: ondas de radio de esa frecuencia hacen
saltar los protones de un nivel al otro.

## Preguntas

**1.** Sumas dos momentos orbitales con $\ell = 1$. ¿Qué valores tiene $L$?
Comprueba que no se pierde ningún estado.

{{< details "Solución" >}}

$L = 0$, 1 y 2. Cada $L$ tiene $2L + 1$ estados: $1 + 3 + 5 = 9$, los mismos que
$3\times3$.

{{< /details >}}

**2.** El $^7\text{Li}$ tiene un protón solo en $p_{3/2}$ y el $^{13}\text{C}$,
un neutrón solo en $p_{1/2}$. Halla sus momentos magnéticos. Los medidos son
$3.26\,\mu_N$ y $0.70\,\mu_N$.

{{< details "Solución" >}}

En $^7\text{Li}$, $j = \ell + \frac{1}{2}$ con $\ell = 1$: $\mu = (1 +
2.793)\,\mu_N = 3.79\,\mu_N$.

En $^{13}\text{C}$, $j = \ell - \frac{1}{2}$ y $g_\ell = 0$: $\mu =
\frac{1/2}{3/2}(1.913)\,\mu_N = 0.64\,\mu_N$.

Los signos son correctos y los valores se acercan. El del litio difiere un 16 %.

{{< /details >}}

**3.** Un equipo de resonancia de un hospital tiene un campo de 3 T. ¿Qué
frecuencia usa? A 310 K, ¿qué fracción de los protones sobra en el nivel de
abajo?

{{< details "Solución" >}}

$\nu = 3(42.58) = 128$ MHz y $\Delta E = 5.28\times10^{-7}$ eV.

Los dos niveles se pueblan según $e^{-E/k_BT}$. Como $\Delta E\ll k_BT = 0.0267$
eV,

$$
\frac{N_1 - N_2}{N_1 + N_2} \approx \frac{\Delta E}{2k_BT} = 9.9\times10^{-6}.
$$

Sobran unos 10 protones por millón. La señal se ve porque hay muchísimos
protones, y crece con el campo.

{{< /details >}}
