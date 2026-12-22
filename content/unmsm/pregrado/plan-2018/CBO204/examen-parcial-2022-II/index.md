---
title: "Cálculo II: examen parcial 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
original: "https://drive.google.com/file/d/1c7cAEnSgV7lTGRxux0dkRt-HvBrt6owy/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Determine el valor de verdad de las siguientes proposiciones y justifique en
cada caso.

**i)** (1 punto) Si las raíces de $M(x)$ son 1 y 2, entonces la integral de
$\dfrac{1}{M(x)}$ es de la forma $A\ln|x-1|+B\ln|x-2|$, donde $A, B \in
\mathbb{R}$.

**ii)** (2 puntos) Si

$$
\int_1^{x^3+x}|\operatorname{sen} t|\,dt = F(x)
$$

entonces $F$ es decreciente en todo su dominio.

**iii)** (2 puntos) La primitiva de una función $f$ es $F$. Si $f(1) = 2$ y
$F(1) = 3$, entonces con esos datos es posible construir la ecuación de la recta
tangente a la curva $F$ en el punto $(1, 3)$. Si es verdadera, encuentre la
ecuación de dicha recta.

{{< details "Solución" >}}

**i)** Verdadera si $M$ es un polinomio de grado 2, que es lo que sugiere el
enunciado. En ese caso $M(x) = k(x-1)(x-2)$ y

$$
\frac{1}{M(x)} = \frac{1}{k}\left[\frac{1}{x-2}-\frac{1}{x-1}\right]
$$

$$
\int \frac{dx}{M(x)} = -\frac{1}{k}\ln|x-1|+\frac{1}{k}\ln|x-2|+C
$$

Si alguna raíz es múltiple, ya no se cumple. Por ejemplo, con $M(x) =
(x-1)^2(x-2)$ aparece también un término $\frac{1}{x-1}$.

**ii)** Falsa. Por el teorema fundamental del cálculo,

$$
F'(x) = |\operatorname{sen}(x^3+x)|\,(3x^2+1) \ge 0
$$

La derivada nunca es negativa y solo se anula en puntos aislados. $F$ es
creciente.

**iii)** Verdadera. La pendiente de la tangente es $F'(1) = f(1) = 2$, y la
recta pasa por $(1, 3)$:

$$
y-3 = 2(x-1) \quad\Rightarrow\quad y = 2x+1
$$

{{< /details >}}

## Problema 2

(3 puntos) Calcule la integral

$$
\int \frac{\sqrt{x}}{x-\sqrt[3]{x^4}}\,dx
$$

{{< details "Solución" >}}

Los índices de las raíces son 2 y 3. Se toma $x = t^6$, con $dx = 6t^5\,dt$:

$$
\int \frac{t^3\cdot 6t^5}{t^6-t^8}\,dt = \int \frac{6t^2}{1-t^2}\,dt = \int\left[\frac{6}{1-t^2}-6\right]dt
$$

Con $t = \sqrt[6]{x}$ el resultado es

$$
\int \frac{\sqrt{x}}{x-\sqrt[3]{x^4}}\,dx = 3\ln\left|\frac{1+\sqrt[6]{x}}{1-\sqrt[6]{x}}\right|-6\sqrt[6]{x}+C
$$

{{< /details >}}

## Problema 3

(4 puntos) Aplique el criterio adecuado y determine

$$
\int \frac{(x+2)\,dx}{(3+2x-x^2)^{3/2}}
$$

{{< details "Solución" >}}

Se completa el cuadrado: $3+2x-x^2 = 4-(x-1)^2$. Con $x-1 =
2\operatorname{sen}\theta$ se tiene $x+2 = 3+2\operatorname{sen}\theta$, $dx =
2\cos\theta\,d\theta$ y el denominador es $8\cos^3\theta$:

$$
\frac{1}{4}\int \frac{3+2\operatorname{sen}\theta}{\cos^2\theta}\,d\theta = \frac{1}{4}\left(3\tan\theta+2\sec\theta\right)+C
$$

Sea $w = \sqrt{3+2x-x^2} = 2\cos\theta$. Entonces $\tan\theta = \frac{x-1}{w}$ y
$\sec\theta = \frac{2}{w}$:

$$
\int \frac{(x+2)\,dx}{(3+2x-x^2)^{3/2}} = \frac{3x+1}{4\sqrt{3+2x-x^2}}+C
$$

{{< /details >}}

## Problema 4

(4 puntos) Determine mediante sumas el área de la región acotada por la función
$f(x) = ⟦x⟧+|x-1|$ y el eje $OX$ en el intervalo $[0, 2]$.

{{< details "Solución" >}}

Se separa la función por tramos. En $[0, 1)$, $⟦x⟧ = 0$ y $f(x) = 1-x$. En $[1,
2)$, $⟦x⟧ = 1$ y $f(x) = 1+x-1 = x$. El valor en $x = 2$ es un solo punto y no
cambia el área.

En cada tramo se usan $n$ partes iguales, con $\Delta x = \frac{1}{n}$:

$$
S_1 = \sum_{i=1}^n\left(1-\frac{i}{n}\right)\frac{1}{n} = 1-\frac{n+1}{2n} \to \frac{1}{2}
$$

$$
S_2 = \sum_{i=1}^n\left(1+\frac{i}{n}\right)\frac{1}{n} = 1+\frac{n+1}{2n} \to \frac{3}{2}
$$

El área es $\frac{1}{2}+\frac{3}{2} = 2$.

{{< /details >}}

## Problema 5

(4 puntos) Si $f$ es una función continua sobre $\langle 0, +\infty\rangle$ y
$f\left(\dfrac{1}{4}\right) = \dfrac{16}{3}$, determine el valor o los valores
de $c \in \mathbb{R}$ tales que

$$
\int_0^{\frac{1}{3x+1}}f(t)\,dt = \frac{2}{cx}+cx
$$

{{< details "Solución" >}}

Se derivan los dos lados respecto de $x$:

$$
f\left(\frac{1}{3x+1}\right)\cdot\frac{-3}{(3x+1)^2} = -\frac{2}{cx^2}+c
$$

En $x = 1$ el argumento de $f$ es $\frac{1}{4}$ y el lado izquierdo vale
$\frac{16}{3}\cdot\left(-\frac{3}{16}\right) = -1$:

$$
c-\frac{2}{c} = -1 \quad\Rightarrow\quad c^2+c-2 = 0
$$

Los valores son $c = 1$ y $c = -2$.

{{< /details >}}
