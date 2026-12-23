---
title: "Mecánica Cuántica II: examen parcial 2023-I"
layout: "exam"
exam: "Examen parcial"
semester: "2023-I"
author: "pablo-rivera"
date: 2026-12-23
draft: false
math: true
---

El enunciado viene de una foto sin encabezado, guardada junto a la del examen
final 2023-I. Se ubica como examen parcial de ese semestre por sus temas.

## Problema 1

El movimiento rotacional de algunos átomos de tierras raras pueden ser
descritos, aproximadamente, por la energía de un rotor rígido dado por:

$$
\hat{H}|3,+3\rangle = E_{3,+3}|3,+3\rangle.
$$

Determine la autofunción de energía $\langle\theta,\phi|3,+3\rangle =
Y_{3,+3}(\theta,\phi)$.

{{< details "Solución" >}}

El hamiltoniano del rotor es $\hat{H} = \hat{L}^2/2I$. Sus autofunciones son las
de $\hat{L}^2$ y $\hat{L}_z$.

**Dependencia en $\phi$.** De $\hat L_z Y = 3\hbar Y$, con $\hat L_z =
-i\hbar\,\partial_\phi$, sale $Y_{3,3} = f(\theta)\,e^{3i\phi}$.

**Dependencia en $\theta$.** El valor $m = 3$ es el máximo para $l = 3$, así que
$\hat{L}_+Y_{3,3} = 0$. Con

$$
\hat{L}_+ = \hbar e^{i\phi}\left(\frac{\partial}{\partial\theta} + i\cot\theta\,\frac{\partial}{\partial\phi}\right)
$$

queda

$$
\frac{df}{d\theta} = 3\cot\theta\,f \quad\Rightarrow\quad f = C\sin^3\theta.
$$

**Normalización.**

$$
1 = 2\pi|C|^2\int_0^\pi\sin^7\theta\,d\theta = 2\pi|C|^2\,\frac{32}{35} \quad\Rightarrow\quad |C| = \frac{1}{8}\sqrt{\frac{35}{\pi}}.
$$

Con el signo de la convención de Condon y Shortley,

$$
Y_{3,+3}(\theta,\phi) = -\frac{1}{8}\sqrt{\frac{35}{\pi}}\,\sin^3\theta\,e^{3i\phi}.
$$

**Comprobación.** Al aplicar $\hat{L}^2$ a esta función se obtiene
$12\hbar^2\,Y_{3,3}$, que es $l(l+1)\hbar^2\,Y_{3,3}$ con $l = 3$. La energía es
$E_{3,+3} = 6\hbar^2/I$.

{{< /details >}}

## Problema 2

Partículas de carga $-e$ y masa $m$ se mueven en un potencial parabólico
unidimensional, en un _quantum dot_. Si un campo eléctrico paralelo al eje $x$
es aplicado sobre el quantum dot, determine el corrimiento de energía de segundo
orden y el autovector correspondiente, para los electrones que finalmente se
encuentren en el autoestado $n = 3$.

{{< details "Solución" >}}

Sea $\mathcal{E}$ el campo eléctrico. La energía de una carga $-e$ en él es
$\hat{H}_1 = e\mathcal{E}\hat{x}$. Los niveles sin campo son $E_n =
\hbar\omega\left(n + \frac{1}{2}\right)$.

**Elementos de matriz.** Con $\hat{x} = \sqrt{\hbar/2m\omega}\,(\hat{a} +
\hat{a}^\dagger)$, el estado $n = 3$ solo se conecta con sus vecinos:

$$
\langle 2|\hat{x}|3\rangle = \sqrt{\frac{3\hbar}{2m\omega}}, \qquad \langle 4|\hat{x}|3\rangle = \sqrt{\frac{4\hbar}{2m\omega}}.
$$

La corrección de primer orden es cero, porque $\langle 3|\hat{x}|3\rangle = 0$.

**Corrimiento de segundo orden.**

$$
E_3^{(2)} = \sum_{k\neq 3}\frac{|\langle k|\hat{H}_1|3\rangle|^2}{E_3 - E_k} = \frac{e^2\mathcal{E}^2\hbar}{2m\omega}\left(\frac{3}{\hbar\omega} - \frac{4}{\hbar\omega}\right) = -\frac{e^2\mathcal{E}^2}{2m\omega^2}.
$$

**Autovector.** El corrimiento de segundo orden corresponde al autovector de
primer orden:

$$
|3\rangle' = |3\rangle + \frac{e\mathcal{E}}{\hbar\omega}\sqrt{\frac{\hbar}{2m\omega}}\left(\sqrt{3}\,|2\rangle - 2\,|4\rangle\right).
$$

**Comprobación.** El problema tiene solución exacta al completar el cuadrado:

$$
\frac{1}{2}m\omega^2x^2 + e\mathcal{E}x = \frac{1}{2}m\omega^2\left(x + \frac{e\mathcal{E}}{m\omega^2}\right)^2 - \frac{e^2\mathcal{E}^2}{2m\omega^2}.
$$

Es el mismo oscilador, desplazado. Todos los niveles bajan
$e^2\mathcal{E}^2/2m\omega^2$, igual que en segundo orden.

{{< /details >}}

## Problema 3

Se tienen cuatro átomos con un orbital $s$ ubicados en los vértices de un
cuadrado de lado $a$, el hamiltoniano que describe el acoplamiento del sistema
está dado por

$$
H = \begin{pmatrix} E_0 & V & 0 & V \\ V & E_0 & V & 0 \\ 0 & V & E_0 & V \\ V & 0 & V & E_0 \end{pmatrix},
$$

donde $E_0$ es la energía del orbital $s$ y $V < 0$ es la energía de
acoplamiento de los átomos.

Utilizando sus altos conocimientos de teoría de perturbaciones y el algebra
matricial del sistema de dos niveles, calcule las correcciones de segundo orden
de los autovalores de energía. No diagonalize la matriz directamente.

{{< details "Solución" >}}

El cuadrado se separa en dos pares de átomos, $(1,2)$ y $(3,4)$. El hamiltoniano
sin perturbar $H_0$ contiene $E_0$ y el acoplamiento dentro de cada par. La
perturbación $W$ contiene los acoplamientos entre pares: el de $1$ con $4$ y el
de $2$ con $3$.

**Sin perturbación.** Cada par es un sistema de dos niveles, con energías $E_0
\pm V$ y estados

$$
|A_\pm\rangle = \frac{|1\rangle \pm |2\rangle}{\sqrt{2}}, \qquad |B_\pm\rangle = \frac{|4\rangle \pm |3\rangle}{\sqrt{2}}.
$$

Cada energía es doble: $E_0 + V$ corresponde a $|A_+\rangle$ y $|B_+\rangle$, y
$E_0 - V$, a $|A_-\rangle$ y $|B_-\rangle$.

**Perturbación en esta base.** Los elementos de matriz entre los dos pares son

$$
\langle A_\pm|W|B_\pm\rangle = \frac{V + V}{2} = V, \qquad \langle A_\pm|W|B_\mp\rangle = \frac{V - V}{2} = 0.
$$

Los elementos entre estados del mismo par también son cero.

**Primer orden.** En cada nivel doble, $W$ es otra matriz de dos niveles, con
autovalores $\pm V$:

$$
E_0 + V \to E_0 + 2V,\ E_0, \qquad E_0 - V \to E_0,\ E_0 - 2V.
$$

**Segundo orden.** Las correcciones dependen de los elementos de $W$ entre un
nivel doble y el otro. Todos son cero, así que

$$
E^{(2)} = 0 \quad\text{para los cuatro autovalores.}
$$

Las energías son $E_0 + 2V$, $E_0$, $E_0$ y $E_0 - 2V$. La del estado
fundamental es $E_0 + 2V$, porque $V < 0$.

**Comprobación.** El cuadrado es una cadena cerrada de cuatro sitios, con $E =
E_0 + 2V\cos k$ y $k = 0,\ \pm\pi/2,\ \pi$. Da los mismos cuatro valores, así
que el primer orden ya es exacto. El
[examen final 2019-I](../examen-final-2019-i/) diagonaliza la misma matriz.

{{< /details >}}

## Formulario

El final del formulario no se ve en la foto.

$$
\begin{aligned}
\hat{a}^\dagger|n\rangle &= \sqrt{n+1}\,|n+1\rangle, & \hat{a}|n\rangle &= \sqrt{n}\,|n-1\rangle, \\
\hat{a}^\dagger &= \sqrt{\frac{m\omega}{2\hbar}}\left(\hat{x} - i\frac{\hat{p}}{m\omega}\right), & \hat{a} &= \sqrt{\frac{m\omega}{2\hbar}}\left(\hat{x} + i\frac{\hat{p}}{m\omega}\right).
\end{aligned}
$$
