---
title: "Matemática Básica: examen final 2020-II (Rodríguez)"
layout: "exam"
exam: "Examen final (Rodríguez)"
semester: "2020-II"
author: "renzo-emerson-rodriguez-calderon"
original: "https://drive.google.com/file/d/1XVXi5oK9JFCZFFA2X7mDYECz6-QTBhIP/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 90 minutos. Las respuestas sin la debida justificación se califican
con puntuación nula.

## Problema 1

(3 puntos) Sea $A \in \mathbb{R}^{3 \times 3}$ tal que $|A| = 4$ y su adjunta es
la siguiente. Calcule el valor de $k$.

$$
\operatorname{adj}(A) = \begin{bmatrix} 4 & -8 & 4 \\ -7 & 9 & -5 \\ -6 & 10 & k \end{bmatrix}
$$

{{< details "Solución" >}}

De $A \operatorname{adj}(A) = |A|\,I$ se obtiene, para una matriz de orden 3,

$$
|\operatorname{adj}(A)| = |A|^{2} = 16
$$

Se desarrolla el determinante por la primera fila:

$$
4(9k + 50) + 8(-7k - 30) + 4(-70 + 54) = -20k - 104
$$

Entonces $-20k - 104 = 16$ y $k = -6$.

{{< /details >}}

## Problema 2

(3 puntos) Considere el siguiente sistema:

$$
\begin{cases} 2x + 3y - z = a \\ x - y + 3z = b \\ 3x + 7y - 5z = c \end{cases}
$$

Encuentre las condiciones sobre $a$, $b$ y $c$ para que el sistema sea
inconsistente.

{{< details "Solución" >}}

Se suman la segunda y la tercera ecuación:

$$
4x + 6y - 2z = b + c
$$

El lado izquierdo es el doble del de la primera ecuación, así que también vale
$2a$.

- Si $b + c \ne 2a$, las ecuaciones se contradicen y el sistema es
  **inconsistente**.
- Si $b + c = 2a$, la tercera ecuación sale de las otras dos. Las dos primeras
  no son proporcionales, así que hay infinitas soluciones.

La condición es $b + c \ne 2a$.

{{< /details >}}

## Problema 3

(4 puntos) ¿Para qué valores de $a$ existe la inversa de la siguiente matriz?

$$
A = \begin{bmatrix} a+1 & a & a & a \\ a & a+1 & a & a \\ a & a & a+1 & a \\ a & a & a & a+1 \end{bmatrix}
$$

{{< details "Solución" >}}

La inversa existe cuando $|A| \ne 0$. Si se suman a la primera fila las otras
tres, todos sus elementos pasan a ser $4a + 1$, y ese factor sale del
determinante:

$$
|A| = (4a + 1)\begin{vmatrix} 1 & 1 & 1 & 1 \\ a & a+1 & a & a \\ a & a & a+1 & a \\ a & a & a & a+1 \end{vmatrix}
$$

A cada una de las otras filas se le resta $a$ veces la primera. Queda una matriz
triangular con unos en la diagonal, de determinante 1. Entonces

$$
|A| = 4a + 1
$$

La inversa existe para todo $a \ne -\dfrac14$.

{{< /details >}}

## Problema 4

(3 puntos) Resuelva el siguiente sistema:

$$
\begin{cases} a + b + c = 11 \\ ab + ac + bc - c = 37 \\ ab + abc = 64 \end{cases}
$$

{{< details "Solución" >}}

Sean $s = a + b$ y $p = ab$. El sistema queda

$$
c = 11 - s, \qquad p + c(s - 1) = 37, \qquad p(1 + c) = 64
$$

Conviene usar $t = 1 + c$. Entonces $s = 12 - t$, y la segunda ecuación da

$$
p = 37 - (t - 1)(11 - t) = t^2 - 12t + 48
$$

Se reemplaza en la tercera:

$$
t^3 - 12t^2 + 48t - 64 = (t - 4)^3 = 0
$$

Entonces $t = 4$, $c = 3$, $s = 8$ y $p = 16$. Los números $a$ y $b$ son las
raíces de $u^2 - 8u + 16 = (u - 4)^2 = 0$. La única solución es

$$
a = 4, \qquad b = 4, \qquad c = 3
$$

{{< /details >}}

## Problema 5

(3 puntos) Sea $A \in \mathbb{R}^{2 \times 2}$ tal que $A^2 + A + I_2 = 0$.
Pruebe que $\det(A) = 1$.

{{< details "Solución" >}}

Se multiplica la igualdad por $A - I_2$:

$$
(A - I_2)(A^2 + A + I_2) = A^3 - I_2 = 0
$$

Entonces $A^3 = I_2$. Al tomar determinantes, $[\det(A)]^3 = 1$. Como $A$ es
real, $\det(A)$ es un número real, y el único real cuyo cubo es 1 es el mismo 1.
Por lo tanto, $\det(A) = 1$.

{{< /details >}}

## Problema 6

(4 puntos) Si el polinomio $p(x) = x^3 - 24x^2 + mx + k$ tiene números primos
como raíces y $m$ es múltiplo de 11, calcule el valor de $k$.

{{< details "Solución" >}}

La suma de las tres raíces es 24, un número par. Si las tres fueran impares, la
suma sería impar, así que una de ellas es 2. Las otras dos, $q$ y $r$, suman 22.

El coeficiente $m$ es la suma de los productos de dos en dos:

$$
m = 2(q + r) + qr = 44 + qr
$$

Como $m$ y 44 son múltiplos de 11, $qr$ también lo es. Entonces una de las
raíces es 11, y la otra es $22 - 11 = 11$.

El producto de las raíces es $-k$:

$$
k = -(2)(11)(11) = -242
$$

{{< /details >}}
