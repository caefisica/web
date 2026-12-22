---
title: "Cálculo II: examen final 2021-0 (Sotelo)"
layout: "exam"
exam: "Examen final (Sotelo)"
semester: "2021-0"
author: "alfredo-sotelo-pejerrey"
original: "https://drive.google.com/file/d/17dQ6PhAXPItQoF2mnZKJ-xoMwP1Jm7so/view"
date: 2026-12-22
draft: false
math: true
---

Cada pregunta vale 4 puntos.

## Problema 1

Si

$$
\int_0^{\frac{1}{3x+1}} f(t)\,dt = \frac{2}{ax}+ax
$$

halle los valores de $a$ para que se cumpla que $f\left(\dfrac{1}{4}\right) =
\dfrac{16}{3}$.

{{< details "Solución" >}}

Se derivan los dos lados respecto de $x$, con la regla de la cadena a la
izquierda:

$$
f\left(\frac{1}{3x+1}\right)\cdot\frac{-3}{(3x+1)^2} = -\frac{2}{ax^2}+a
$$

El argumento vale $\frac{1}{4}$ cuando $x = 1$. Entonces

$$
\frac{16}{3}\cdot\left(-\frac{3}{16}\right) = -\frac{2}{a}+a \quad\Rightarrow\quad a^2+a-2 = 0
$$

Los valores son $a = 1$ y $a = -2$.

{{< /details >}}

## Problema 2

Una parábola de eje vertical corta a la curva $y = x^3+2$ en los puntos $(-1,
1)$ y $(1, 3)$. Sabiendo que la curva mencionada encierra una región de área 2,
halle la ecuación de la parábola.

{{< details "Solución" >}}

La parábola $y = px^2+qx+r$ pasa por los dos puntos si $q = 1$ y $r = 2-p$. La
diferencia entre las curvas es

$$
(x^3+2) - (px^2+x+2-p) = (x^2-1)(x-p)
$$

El área entre los dos puntos dados es, si no hay otro corte entre ellos,

$$
\left|\int_{-1}^{1}(x^3-x-px^2+p)\,dx\right| = \frac{4|p|}{3} = 2 \quad\Rightarrow\quad p = \pm\frac{3}{2}
$$

El tercer corte está en $x = p$, fuera del intervalo $[-1, 1]$, así que la
cuenta es válida. Hay dos parábolas:

$$
y = \frac{3}{2}x^2+x+\frac{1}{2}, \qquad y = -\frac{3}{2}x^2+x+\frac{7}{2}
$$

Se toma como región la que queda entre los dos puntos del enunciado, sin contar
la que se forma hasta el tercer corte.

{{< /details >}}

## Problema 3

Calcule el volumen del sólido generado por la rotación de la región limitada por

$$
a^2y^2-b^2x^2 = a^2b^2, \qquad |x| = a
$$

alrededor del eje $Y$.

{{< details "Solución" >}}

La curva es la hipérbola $y = \pm b\sqrt{1+\frac{x^2}{a^2}}$. La región queda
entre sus dos ramas, para $-a \le x \le a$. Es simétrica respecto del eje $Y$,
así que basta girar la mitad derecha. Con cascarones cilíndricos de radio $x$ y
altura $2b\sqrt{1+\frac{x^2}{a^2}}$:

$$
V = \int_0^a 2\pi x\cdot 2b\sqrt{1+\frac{x^2}{a^2}}\,dx
$$

Con $u = 1+\frac{x^2}{a^2}$ y $x\,dx = \frac{a^2}{2}\,du$:

$$
V = 2\pi a^2b\int_1^2\sqrt{u}\,du = \frac{4\pi a^2b}{3}\left(2\sqrt{2}-1\right)
$$

{{< /details >}}

## Problema 4

Calcule las siguientes integrales impropias:

**a)** $\displaystyle \int_{-\infty}^{+\infty}|x|\,e^{-x^2}\,dx$

**b)** $\displaystyle \int_0^{2a}\frac{x}{\sqrt{2ax-x^2}}\,dx$

{{< details "Solución" >}}

**a)** El integrando es par:

$$
2\int_0^{+\infty}xe^{-x^2}\,dx = \lim_{M\to\infty}\left[-e^{-x^2}\right]_0^M = 1
$$

**b)** Se toma $a > 0$. El integrando no está acotado en $x = 2a$. Como
$2ax-x^2 = a^2-(x-a)^2$, se usa $x = a+a\operatorname{sen}\theta$:

$$
\int_0^{2a}\frac{x}{\sqrt{2ax-x^2}}\,dx = \int_{-\pi/2}^{\pi/2}a(1+\operatorname{sen}\theta)\,d\theta = \pi a
$$

Las dos integrales convergen.

{{< /details >}}

## Problema 5

Estudie la convergencia de la integral impropia:

$$
\int_2^{+\infty}\frac{x}{x^4+1}\,dx
$$

{{< details "Solución" >}}

Para $x \ge 2$ se cumple

$$
0 \lt \frac{x}{x^4+1} \lt \frac{x}{x^4} = \frac{1}{x^3}
$$

La integral de $\frac{1}{x^3}$ entre 2 e infinito converge, porque el exponente
es mayor que 1. Por comparación, la integral dada **converge**.

Además se puede calcular con $u = x^2$:

$$
\int_2^{+\infty}\frac{x}{x^4+1}\,dx = \frac{1}{2}\left[\arctan u\right]_4^{\infty} = \frac{\pi}{4}-\frac{1}{2}\arctan 4 \approx 0{,}122
$$

{{< /details >}}
