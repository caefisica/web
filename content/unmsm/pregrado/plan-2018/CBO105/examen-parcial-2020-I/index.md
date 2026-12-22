---
title: "Matemática Básica: examen parcial 2020-I"
layout: "exam"
exam: "Examen parcial"
semester: "2020-I"
original: "https://drive.google.com/file/d/104q_I_aNTZH_rhngfFb_UkbfL3xEj0_B/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 120 minutos. Las respuestas sin la debida justificación se califican
con puntuación nula.

## Problema 1

(4 puntos) Escriba en lógica formal, detallando el conjunto universo y las
propiedades, la siguiente proposición: "Si existen números reales que son
racionales entonces existen números reales que son irracionales, y si existen
números reales que son irracionales entonces existen números reales que son
racionales". Además, escriba su negación en lógica formal y en lenguaje
coloquial.

{{< details "Solución" >}}

El universo es $\mathbb{R}$. Las propiedades son:

- $P(x)$: $x$ es racional.
- $Q(x)$: $x$ es irracional.

La proposición es

$$
[(\exists x\, P(x)) \to (\exists x\, Q(x))] \land [(\exists x\, Q(x)) \to (\exists x\, P(x))]
$$

Es lo mismo que la bicondicional $(\exists x\, P(x)) \leftrightarrow (\exists
x\, Q(x))$.

Para negarla se usan las leyes de De Morgan, la negación del condicional y la
negación del cuantificador existencial:

$$
[(\exists x\, P(x)) \land (\forall x\, {\sim} Q(x))] \lor [(\exists x\, Q(x)) \land (\forall x\, {\sim} P(x))]
$$

En lenguaje coloquial: "Existen números reales que son racionales y ningún
número real es irracional, o existen números reales que son irracionales y
ningún número real es racional".

{{< /details >}}

## Problema 2

(4 puntos) Determine los valores de $n \in \mathbb{N}$ para los cuales $n^2 -
55$ es un cuadrado perfecto en $\mathbb{N}$.

{{< details "Solución" >}}

Se busca $m \in \mathbb{N}$ con $n^2 - 55 = m^2$. Se factoriza:

$$
(n - m)(n + m) = 55
$$

Los dos factores son enteros positivos y $n - m \lt n + m$. Las únicas opciones
son $1 \cdot 55$ y $5 \cdot 11$:

- $n - m = 1$ y $n + m = 55$ dan $n = 28$ y $m = 27$.
- $n - m = 5$ y $n + m = 11$ dan $n = 8$ y $m = 3$.

Los valores son $n = 8$ y $n = 28$. Comprobación: $64 - 55 = 9 = 3^2$ y $784 -
55 = 729 = 27^2$.

{{< /details >}}

## Problema 3

(4 puntos) Pruebe por inducción que para todo $z = a + bi \in \mathbb{C}$ y todo
número entero positivo $n$ se cumple que

$$
(a + bi)^n = r^n(\cos n\theta + i\operatorname{sen} n\theta)
$$

{{< details "Solución" >}}

Aquí $r = |z|$ y $\theta$ es el argumento de $z$.

**Caso base.** Para $n = 1$ es la forma polar: $a = r\cos\theta$ y $b =
r\operatorname{sen}\theta$.

**Paso inductivo.** Se supone que $z^k = r^k(\cos k\theta + i\operatorname{sen}
k\theta)$. Se multiplica por $z$:

$$
z^{k+1} = r^{k+1}(\cos k\theta + i\operatorname{sen} k\theta)(\cos\theta + i\operatorname{sen}\theta)
$$

Al efectuar el producto, la parte real y la parte imaginaria son el coseno y el
seno de una suma:

$$
\cos k\theta\cos\theta - \operatorname{sen} k\theta\operatorname{sen}\theta = \cos(k+1)\theta
$$

$$
\operatorname{sen} k\theta\cos\theta + \cos k\theta\operatorname{sen}\theta = \operatorname{sen}(k+1)\theta
$$

Entonces $z^{k+1} = r^{k+1}[\cos(k+1)\theta + i\operatorname{sen}(k+1)\theta]$.
Por inducción, la fórmula vale para todo entero positivo $n$. Si $z = 0$, los
dos lados son 0 con cualquier $\theta$.

{{< /details >}}

## Problema 4

(3 puntos) Calcule los números complejos $z$ tales que

$$
7(z - z^2)(1 + z + z^2)^2 = 1
$$

**Nota:** es probable que haya una errata de signo. Con $1 - z + z^2$ en lugar
de $1 + z + z^2$, la ecuación tiene una solución exacta. Abajo se resuelven las
dos versiones.

{{< details "Solución" >}}

**Con el signo menos.** Se parte de la identidad

$$
1 - z^7 - (1 - z)^7 = 7(z - z^2)(1 - z + z^2)^2
$$

La ecuación $7(z - z^2)(1 - z + z^2)^2 = 1$ equivale a $-z^7 = (1 - z)^7$, es
decir, $z^7 = (z - 1)^7$. Como $z = 1$ no es solución, se puede dividir:

$$
\left(\frac{z}{z-1}\right)^7 = 1 \quad\Longrightarrow\quad \frac{z}{z-1} = \omega_k = e^{2\pi ki/7}
$$

El valor $k = 0$ no sirve, porque daría $z = z - 1$. Para los otros, $z =
\omega_k/(\omega_k - 1)$, que se reduce a

$$
z_k = \frac12 - \frac{i}{2}\cot\frac{k\pi}{7}, \qquad k = 1, 2, \ldots, 6
$$

**Como está impresa.** Con $(1 - z)(1 + z + z^2) = 1 - z^3$, la ecuación queda

$$
7(z + z^2 + z^3)(1 - z^3) = 1
$$

Es un polinomio de grado 6 que no se factoriza con coeficientes racionales. Sus
raíces se hallan con un método numérico:

- $z \approx 0{,}1254$ y $z \approx 0{,}9833$
- $z \approx -0{,}6428 \pm 0{,}7741\,i$
- $z \approx -0{,}4116 \pm 0{,}9873\,i$

{{< /details >}}

## Problema 5

(5 puntos) Si $a_n \in \mathbb{R}^+$, $n \in \mathbb{N}$, y $A$ es un conjunto
acotado superiormente, pruebe que $B$ es un conjunto acotado superiormente,
donde

$$
A = \{a_1 + a_2 + \cdots + a_n \mid n \in \mathbb{N}\}
$$

$$
B = \left\{\frac{\sqrt{a_1}}{1} + \frac{\sqrt{a_2}}{2} + \cdots + \frac{\sqrt{a_n}}{n} \;\middle|\; n \in \mathbb{N}\right\}
$$

{{< details "Solución" >}}

Es el mismo enunciado del
[problema 5 del examen parcial 2020-II](../examen-parcial-rodriguez-2020-ii/#problema-5).
Allí está la demostración.

{{< /details >}}
