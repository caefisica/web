---
title: "Cálculo I: examen parcial 2020-I (forma B)"
layout: "exam"
exam: "Examen parcial, forma B"
semester: "2020-I"
original: "https://drive.google.com/file/d/1k_beWNcmIn8oVOPhL_dX9iykGNW9JVhp/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Dadas las funciones

$$
f(x) = \begin{cases} |x - 1| \cdot [\![\operatorname{sgn}(3 - x)]\!], & x \in [0, 6] \\[1ex] x^2, & x \in \langle 6, 10\rangle \end{cases}
$$

$$
g(x) = \begin{cases} |x - 2|, & x \in \langle -8, 3\rangle \\[1ex] x\,|x - 2|, & x \in \langle 3, 8] \end{cases}
$$

**a)** (3 puntos) Determine $(f \cdot g)(x)$.

**b)** (1 punto) Grafique y determine el dominio del producto de funciones.

{{< details "Solución" >}}

**a)** La función signo vale 1 para $x \lt 3$, 0 para $x = 3$ y $-1$ para $x \gt
3$. Son enteros, así que el máximo entero no los cambia. Entonces $f(x) = |x -
1|$ en $[0, 3\rangle$ y $f(x) = -(x - 1)$ en $\langle 3, 6]$.

El producto existe donde existen las dos funciones: $[0, 10\rangle$ para $f$, y
$\langle -8, 8]$ sin el punto 3 para $g$. Se separa en tres tramos:

$$
(f \cdot g)(x) = \begin{cases} |x - 1|\,|x - 2|, & x \in [0, 3\rangle \\[1ex] -x(x - 1)(x - 2), & x \in \langle 3, 6] \\[1ex] x^3(x - 2), & x \in \langle 6, 8] \end{cases}
$$

**b)** $\operatorname{Dom}(f \cdot g) = [0, 3\rangle \cup \langle 3, 8]$.

Los valores de cada tramo son muy distintos, así que la gráfica se dibuja en
tres partes. En el primer tramo va de 2 a 2 y toca el eje en 1 y 2. En el
segundo baja de $-6$ a $-120$. En el tercero sube de 864 a 3072.

{{< svg src="producto.typ" alt="Tres paneles con la gráfica del producto: de 0 a 3 toca el eje en 1 y en 2, de 3 a 6 baja de -6 a -120, y de 6 a 8 sube de 864 a 3072" >}}

{{< /details >}}

## Problema 2

Sea

$$
f(x) = \frac{x^2 - 3}{\sqrt{x^2 - 16}}
$$

**a)** (1 punto) Encuentre $\displaystyle\lim_{x \to -\infty} f(x)$.

**b)** (3 puntos) Determine las ecuaciones de las asíntotas y grafique. Utilice
límites.

{{< details "Solución" >}}

**a)** Para $x$ grande en valor absoluto, $\sqrt{x^2 - 16} = |x|\sqrt{1 -
16/x^2}$. Entonces

$$
\lim_{x \to -\infty} f(x) = \lim_{x \to -\infty} |x|\,\frac{1 - 3/x^2}{\sqrt{1 - 16/x^2}} = +\infty
$$

**b)** El dominio es $\langle -\infty, -4\rangle \cup \langle 4,
+\infty\rangle$.

**Asíntotas verticales.** En $x = \pm 4$ el numerador vale 13 y el denominador
tiende a 0 por valores positivos:

$$
\lim_{x \to 4^+} f(x) = +\infty, \qquad \lim_{x \to -4^-} f(x) = +\infty
$$

Las asíntotas verticales son $x = 4$ y $x = -4$.

**Asíntotas oblicuas.** Por la derecha,

$$
m = \lim_{x \to +\infty} \frac{f(x)}{x} = \lim_{x \to +\infty} \frac{1 - 3/x^2}{\sqrt{1 - 16/x^2}} = 1
$$

$$
b = \lim_{x \to +\infty} \left[f(x) - x\right] = \lim_{x \to +\infty} \frac{x^2 - 3 - x\sqrt{x^2 - 16}}{\sqrt{x^2 - 16}} = 0
$$

El último límite es 0 porque $x\sqrt{x^2 - 16} = x^2 - 8 - \dots$, de modo que
el numerador tiende a $-3 + 8 = 5$ y el denominador crece sin límite.

La asíntota por la derecha es $y = x$. Como $f$ es par, por la izquierda es $y =
-x$. No hay asíntotas horizontales.

{{< svg src="asintotas.typ" alt="Gráfica de f: dos ramas en forma de U sobre x menor que -4 y x mayor que 4, con asíntotas verticales en 4 y -4 y oblicuas y igual a x, y igual a menos x" >}}

El mínimo de cada rama está en $x = \pm\sqrt{29}$, con $f = 2\sqrt{13} \approx
7{,}2$.

{{< /details >}}

## Problema 3

Sea

$$
\lim_{x \to 3} \frac{4}{x - 2} = 4
$$

**a)** (3 puntos) Demuestre el límite dado utilizando la definición de límite.

**b)** (1 punto) Grafique e interprete el resultado para $\varepsilon = 0{,}5$.

{{< details "Solución" >}}

**a)** Sea $\varepsilon \gt 0$. La diferencia con el límite es

$$
\left|\frac{4}{x - 2} - 4\right| = \frac{4\,|x - 3|}{|x - 2|}
$$

Si $|x - 3| \lt \dfrac12$, entonces $x - 2 \gt \dfrac12$ y la diferencia es
menor que $8\,|x - 3|$. Se toma

$$
\delta = \min\left\{\frac12,\ \frac{\varepsilon}{8}\right\}
$$

Si $0 \lt |x - 3| \lt \delta$, la diferencia es menor que $8\delta \le
\varepsilon$. Esto demuestra el límite.

**b)** Para $\varepsilon = 0{,}5$ se pide que $3{,}5 \lt \dfrac{4}{x - 2} \lt
4{,}5$. Al despejar,

$$
\frac{26}{9} \lt x \lt \frac{22}{7}, \qquad \text{es decir,} \qquad 2{,}889 \lt x \lt 3{,}143
$$

El extremo más cercano a 3 está a una distancia $\dfrac19$. Con cualquier
$\delta \le \dfrac19$, si $x$ está a menos de $\delta$ de 3, la función está a
menos de 0,5 de 4. La fórmula de la parte a) da $\delta = \dfrac{1}{16}$, que
cumple.

{{< svg src="epsilon.typ" alt="Curva 4 entre x menos 2 cerca de x igual a 3, con la franja horizontal de 3,5 a 4,5 y la franja vertical de radio un noveno alrededor de 3" >}}

{{< /details >}}

## Problema 4

Un resorte se estira por las fuerzas que se le aplican. Su movimiento está
modelado por la función $f(t) = A\operatorname{sen}(Bt - C)$, que mide (en
metros) la distancia dirigida del cuerpo desde su posición central, que
consideramos el origen, después de $t$ segundos. El sentido positivo es hacia
arriba. La gráfica pasa por el punto $(0; -1)$.

{{< svg src="resorte.typ" alt="Onda senoidal de amplitud 2 y periodo 2 pi que empieza en el punto (0, -1) y sube" >}}

**a)** (2 puntos) Encuentre el modelo de la vibración del resorte que está
trasladada en el plano e indique su dominio.

**b)** (2 puntos) Halle e interprete el límite

$$
\lim_{t \to \frac{\pi}{6}} \frac{f(t)}{\dfrac{\sqrt3}{2} - \cos(t)}
$$

{{< details "Solución" >}}

**a)** Se lee la gráfica:

- El valor máximo es 2 y el mínimo es $-2$, así que $A = 2$.
- La onda se repite cada $2\pi$, así que $B = 1$.
- En $t = 0$ vale $-1$ y va subiendo: $2\operatorname{sen}(-C) = -1$, de donde
  $C = \dfrac{\pi}{6}$.

$$
f(t) = 2\operatorname{sen}\left(t - \frac{\pi}{6}\right), \qquad t \ge 0
$$

El dominio es $[0, +\infty\rangle$ porque $t$ es un tiempo.

**b)** Tiene la forma $\dfrac00$. Con la regla de L'Hôpital,

$$
\lim_{t \to \frac{\pi}{6}} \frac{2\operatorname{sen}\left(t - \frac{\pi}{6}\right)}{\frac{\sqrt3}{2} - \cos t} = \lim_{t \to \frac{\pi}{6}} \frac{2\cos\left(t - \frac{\pi}{6}\right)}{\operatorname{sen} t} = \frac{2}{1/2} = 4
$$

En $t = \dfrac{\pi}{6}$ el cuerpo pasa por su posición central y el cociente no
está definido. Cerca de ese instante, la posición $f(t)$ es casi 4 veces la
diferencia $\dfrac{\sqrt3}{2} - \cos t$.

{{< /details >}}

## Problema 5

LUX SA es una empresa que fabrica envases metálicos de forma cilíndrica cerrada,
que tienen un área de superficie de $120\pi\ \text{m}^2$.

**a)** (2,5 puntos) Exprese el volumen del envase cilíndrico como una función de
la longitud de su radio $r$.

**b)** (1,5 puntos) Determine el dominio de la función.

{{< details "Solución" >}}

**a)** El área total es la de las dos tapas más la lateral:

$$
2\pi r^2 + 2\pi r h = 120\pi \quad\Longrightarrow\quad h = \frac{60 - r^2}{r}
$$

El volumen es $V = \pi r^2 h$:

$$
V(r) = \pi r\,(60 - r^2) = 60\pi r - \pi r^3
$$

**b)** El radio y la altura son positivos. La condición $h \gt 0$ pide $r^2 \lt
60$:

$$
\operatorname{Dom} V = \langle 0,\ 2\sqrt{15}\rangle \approx \langle 0;\ 7{,}75\rangle\ \text{m}
$$

{{< /details >}}
