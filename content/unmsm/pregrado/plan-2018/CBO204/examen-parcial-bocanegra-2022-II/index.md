---
title: "Cálculo II: examen parcial 2022-II (Bocanegra)"
layout: "exam"
exam: "Examen parcial (Bocanegra)"
semester: "2022-II"
author: "lito-bocanegra"
original: "https://drive.google.com/file/d/13CDAlho-BxtdAiR5CfzwkIxGhozuPXu2/view"
date: 2026-12-22
draft: false
math: true
---

La hoja no indica el semestre. Se ubica en 2022-II por la fecha del archivo.

Justifique cada una de sus respuestas.

## Problema 1

(2 puntos cada una) Determine si las siguientes proposiciones son verdaderas (V)
o falsas (F), justificándolas adecuadamente.

**a)** La función

$$
g(x) = \frac{1}{\sqrt{2}}\ln\left|\frac{\tan(x/2)-1+\sqrt{2}}{\tan(x/2)-1-\sqrt{2}}\right|
$$

es una antiderivada de $f(x) = \dfrac{1}{\operatorname{sen} x+\cos x}$.

**b)** La función

$$
f(x) = \begin{cases} 1, & x \in \mathbb{Q}\cap[0, 1] \\ 2, & x \in \mathbb{I}\cap[0, 1] \end{cases}
$$

es integrable.

**c)** La función

$$
f(x) = \begin{cases} -x^2+36, & x \in [4, 6] \\ e^x, & x \in [6, 8] \end{cases}
$$

es integrable y $\displaystyle\int_4^8f(x)\,dx \lt 0$.

**Nota:** en la parte c) la función aparece definida dos veces en $x = 6$. El
valor en un solo punto no cambia la integral.

{{< details "Solución" >}}

**a)** Verdadera. Con $u = \tan\frac{x}{2}$ la integral de $f$ es

$$
\int \frac{2\,du}{1+2u-u^2} = \int \frac{2\,du}{2-(u-1)^2} = \frac{1}{\sqrt{2}}\ln\left|\frac{\sqrt{2}+(u-1)}{\sqrt{2}-(u-1)}\right|+C
$$

Dentro del valor absoluto se puede cambiar el signo del denominador, y queda
$g(x)$.

**b)** Falsa. En cada intervalo de una partición hay racionales e irracionales.
El supremo es 2 y el ínfimo es 1. Todas las sumas superiores valen 2 y todas las
inferiores valen 1, así que las dos integrales son distintas.

**c)** Falsa. $f$ es continua por tramos y sí es integrable, pero $f(x) \ge 0$
en todo el intervalo y la integral es positiva:

$$
\int_4^6(36-x^2)\,dx+\int_6^8e^x\,dx = \frac{64}{3}+e^8-e^6 \approx 2599
$$

{{< /details >}}

## Problema 2

(4 puntos) Halle

$$
\int \frac{2x^2-2}{(x^2-x+1)(x^2+x+1)}\,dx
$$

{{< details "Solución" >}}

Se divide arriba y abajo entre $x^2$ y se toma $w = x+\frac{1}{x}$, con $dw =
\left(1-\frac{1}{x^2}\right)dx$:

$$
\int \frac{2\left(1-\frac{1}{x^2}\right)}{\left(x+\frac{1}{x}-1\right)\left(x+\frac{1}{x}+1\right)}\,dx = \int \frac{2\,dw}{w^2-1} = \ln\left|\frac{w-1}{w+1}\right|+C
$$

Al volver a $x$,

$$
\int \frac{2x^2-2}{(x^2-x+1)(x^2+x+1)}\,dx = \ln\frac{x^2-x+1}{x^2+x+1}+C
$$

La derivada del resultado coincide con el integrando para todo $x$, también en
$x = 0$.

{{< /details >}}

## Problema 3

(5 puntos) Dada la función $f(x) = x^2+2x$, $x \in [1, 2]$, verifique que

$$
\underline{\int}_1^2f(x)\,dx = \overline{\int}_1^2f(x)\,dx
$$

e indique dicho valor.

{{< details "Solución" >}}

Se divide $[1, 2]$ en $n$ partes iguales, con $x_i = 1+\frac{i}{n}$. En esos
puntos

$$
f(x_i) = 3+\frac{4i}{n}+\frac{i^2}{n^2}
$$

La función es creciente en $[1, 2]$. El ínfimo de cada parte está en el extremo
izquierdo y el supremo en el derecho:

$$
U_n = \frac{1}{n}\sum_{i=1}^nf(x_i) = 3+\frac{2(n+1)}{n}+\frac{(n+1)(2n+1)}{6n^2}
$$

$$
L_n = \frac{1}{n}\sum_{i=0}^{n-1}f(x_i) = U_n-\frac{f(2)-f(1)}{n} = U_n-\frac{5}{n}
$$

Para todo $n$ se cumple

$$
L_n \le \underline{\int}_1^2f(x)\,dx \le \overline{\int}_1^2f(x)\,dx \le U_n
$$

Cuando $n \to \infty$, $L_n$ y $U_n$ tienden al mismo número. Las dos integrales
son iguales y su valor es

$$
3+2+\frac{1}{3} = \frac{16}{3}
$$

{{< /details >}}

## Problema 4

(5 puntos) Si $a = \dfrac{\sqrt{3}}{3}$, halle el valor de

$$
\int_{-a}^a\frac{dx}{(1+x^2)\sqrt{1-x^2}}
$$

{{< details "Solución" >}}

Con $x = \operatorname{sen}\theta$ la raíz se simplifica. Luego se divide arriba
y abajo entre $\cos^2\theta$:

$$
\int \frac{d\theta}{1+\operatorname{sen}^2\theta} = \int \frac{\sec^2\theta\,d\theta}{1+2\tan^2\theta} = \frac{1}{\sqrt{2}}\arctan\left(\sqrt{2}\tan\theta\right)
$$

En el límite superior $\operatorname{sen}\theta = \frac{1}{\sqrt{3}}$ y
$\tan\theta = \frac{1}{\sqrt{2}}$. El integrando es par:

$$
\int_{-a}^a\frac{dx}{(1+x^2)\sqrt{1-x^2}} = 2\cdot\frac{1}{\sqrt{2}}\arctan 1 = \frac{\pi}{2\sqrt{2}} \approx 1{,}11
$$

{{< /details >}}
