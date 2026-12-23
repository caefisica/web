---
title: "Cálculo I: examen parcial 2020-I (forma A)"
layout: "exam"
exam: "Examen parcial, forma A"
semester: "2020-I"
original: "https://drive.google.com/file/d/1Th1UJE5IiBMA1kSSladPwWnSrKbPJ7yo/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(4 puntos) Sea $f(x) = 2 - \log_2(4 - 2x)$.

**a)** Determine si $f$ es inyectiva.

**b)** Determine si $f$ es sobreyectiva.

**c)** Encuentre la función inversa.

**d)** Determine el valor de $x$ cuando $f(x) = -3$.

{{< details "Solución" >}}

El dominio pide $4 - 2x \gt 0$, es decir, $x \lt 2$.

**a)** Sí. Si $f(x_1) = f(x_2)$, entonces $\log_2(4 - 2x_1) = \log_2(4 - 2x_2)$.
El logaritmo es inyectivo, así que $4 - 2x_1 = 4 - 2x_2$ y $x_1 = x_2$.

**b)** Sí, como función de $\langle -\infty, 2\rangle$ en $\mathbb{R}$. Cuando
$x$ recorre el dominio, $4 - 2x$ toma todos los valores positivos y su logaritmo
toma todos los valores reales. El rango es $\mathbb{R}$.

**c)** De $y = 2 - \log_2(4 - 2x)$ se obtiene $4 - 2x = 2^{2 - y}$. Al despejar
$x$ y cambiar de nombre a las variables,

$$
f^{-1}(x) = 2 - 2^{1 - x}, \qquad x \in \mathbb{R}
$$

**d)** $x = f^{-1}(-3) = 2 - 2^{4} = -14$. Comprobación: $2 - \log_2 32 = 2 -
5 = -3$.

{{< /details >}}

## Problema 2

(4 puntos) Demuestre que

$$
\lim_{x \to a} (mx + b) = ma + b
$$

{{< details "Solución" >}}

Sea $\varepsilon \gt 0$. Hay que hallar $\delta \gt 0$ tal que $0 \lt |x - a|
\lt \delta$ implique $|(mx + b) - (ma + b)| \lt \varepsilon$. La diferencia es

$$
|(mx + b) - (ma + b)| = |m|\,|x - a|
$$

- Si $m \ne 0$, se toma $\delta = \dfrac{\varepsilon}{|m|}$. Entonces $|m|\,|x -
  a| \lt |m|\,\delta = \varepsilon$.
- Si $m = 0$, la diferencia es $0 \lt \varepsilon$ para todo $x$, y sirve
  cualquier $\delta$.

En los dos casos se cumple la definición de límite.

{{< /details >}}

## Problema 3

(4 puntos) Calcule los siguientes límites al infinito:

**a)** El límite

$$
\lim_{x \to \infty} \frac{\sqrt{x}}{\sqrt{x + \sqrt{x + \sqrt{x}}}}
$$

**b)** El límite

$$
\lim_{x \to \infty} \frac{3^{x+1}}{1 - 2^{2x}}
$$

{{< details "Solución" >}}

**a)** Se divide el numerador y el denominador entre $\sqrt{x}$:

$$
\frac{\sqrt{x}}{\sqrt{x + \sqrt{x + \sqrt{x}}}} = \frac{1}{\sqrt{1 + \sqrt{\dfrac1x + \dfrac{1}{x\sqrt{x}}}}} \longrightarrow \frac{1}{\sqrt{1 + 0}} = 1
$$

**b)** Como $2^{2x} = 4^x$, se divide entre $4^x$:

$$
\frac{3 \cdot 3^x}{1 - 4^x} = \frac{3\left(\frac34\right)^x}{4^{-x} - 1} \longrightarrow \frac{0}{0 - 1} = 0
$$

{{< /details >}}

## Problema 4

(4 puntos) Encuentre las asíntotas oblicuas de $f(x) = \sqrt{x^2 - 1}$ y esboce
la gráfica correspondiente.

{{< details "Solución" >}}

El dominio es $\langle -\infty, -1] \cup [1, +\infty\rangle$. Para $x \to
+\infty$,

$$
m = \lim_{x \to +\infty} \frac{\sqrt{x^2 - 1}}{x} = 1
$$

$$
b = \lim_{x \to +\infty} \left(\sqrt{x^2 - 1} - x\right) = \lim_{x \to +\infty} \frac{-1}{\sqrt{x^2 - 1} + x} = 0
$$

La asíntota por la derecha es $y = x$. La función es par, así que por la
izquierda la asíntota es $y = -x$.

La gráfica es la mitad superior de la hipérbola $x^2 - y^2 = 1$.

{{< svg src="hiperbola.typ" alt="Mitad superior de la hipérbola x cuadrado menos y cuadrado igual a 1, con vértices en (-1, 0) y (1, 0) y las asíntotas y igual a x, y igual a menos x" >}}

{{< /details >}}

## Problema 5

(4 puntos) Encuentre el límite de las siguientes funciones exponencial y
trigonométrica:

**a)** El límite

$$
\lim_{x \to \infty} \left(\frac{x^3 + 2x + 3}{x^3 + 4}\right)^{x^2 + 2}
$$

**b)** El límite

$$
\lim_{t \to 0} \left(\frac{\tan(2t)}{\operatorname{sen}(2t) - 1}\right)
$$

{{< details "Solución" >}}

**a)** Tiene la forma $1^\infty$. Se escribe la base como $1 + u$, con

$$
u = \frac{x^3 + 2x + 3}{x^3 + 4} - 1 = \frac{2x - 1}{x^3 + 4} \longrightarrow 0
$$

Entonces $(1 + u)^{x^2 + 2} = \left[(1 + u)^{1/u}\right]^{u(x^2 + 2)}$. El
corchete tiende a $e$ y el exponente tiende a

$$
\lim_{x \to \infty} \frac{(2x - 1)(x^2 + 2)}{x^3 + 4} = 2
$$

El límite es $e^2$.

**b)** No es una forma indeterminada. El numerador tiende a 0 y el denominador a
$-1$, así que el límite es $\dfrac{0}{-1} = 0$.

{{< /details >}}
