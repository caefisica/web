---
title: "Álgebra Lineal: práctica calificada 2, 2021-I"
layout: "exam"
exam: "Práctica calificada 2"
semester: "2021-I"
author: "soledad-ramirez-carrasco"
original: "https://drive.google.com/file/d/1g5xNH2Q_sKkiEMnz05Q4p3MPZDCa61Pq/view"
date: 2026-12-22
draft: false
math: true
---

Control N.° 2, 22 de junio de 2021.

## Problema 1

(6 puntos) Sea

$$
A=\begin{bmatrix}x&0&0&y\\y&-x&0&0\\0&y&x&0\\0&0&y&x\end{bmatrix}\in\mathbb{R}^{4\times4}
$$

donde $x\neq0$, $y\neq0$. Calcule $r(A)$.

{{< details "Solución" >}}

Se calcula el determinante por la primera fila, que solo tiene dos entradas no
nulas:

$$
\det A=x\begin{vmatrix}-x&0&0\\y&x&0\\0&y&x\end{vmatrix}-y\begin{vmatrix}y&-x&0\\0&y&x\\0&0&y\end{vmatrix}
$$

Los dos menores son triangulares y valen $-x^3$ y $y^3$. Entonces:

$$
\det A=-x^4-y^4=-(x^4+y^4)
$$

Como $x$ e $y$ son reales y no nulos, $\det A\lt0$. La matriz es inversible y su
rango es $r(A)=4$.

{{< /details >}}

## Problema 2

(10 puntos) Dada la matriz $A\in\mathbb{R}^{3\times3}$,

$$
A=\begin{bmatrix}a-b-c&2a&2a\\2b&b-c-a&2b\\2c&2c&c-a-b\end{bmatrix}
$$

Halle la raíz cúbica del determinante de $A$. Indique como respuesta la
expresión más reducida.

{{< details "Solución" >}}

Al sumar las filas 2 y 3 a la primera, sus tres entradas quedan iguales a
$a+b+c$. Ese factor sale del determinante:

$$
\det A=(a+b+c)\begin{vmatrix}1&1&1\\2b&b-c-a&2b\\2c&2c&c-a-b\end{vmatrix}
$$

Se resta la primera columna a las otras dos:

$$
\det A=(a+b+c)\begin{vmatrix}1&0&0\\2b&-(a+b+c)&0\\2c&0&-(a+b+c)\end{vmatrix}
$$

El determinante triangular da $(a+b+c)^2$, así que:

$$
\det A=(a+b+c)^3,\qquad\sqrt[3]{\det A}=a+b+c
$$

{{< /details >}}

## Problema 3

(4 puntos) Dado el sistema de ecuaciones lineales:

$$
\left\{\begin{aligned}ax+by&=m\\cx+dy&=n\end{aligned}\right.\qquad a,b,c,d,m,n\in\mathbb{R}
$$

Si $ad-bc\neq0$ y $D^{-1}=ad-bc$, halle el valor de $y$ que satisface el
sistema.

- a) $D(an-cm)$
- b) $D^{-1}(an-cm)$
- c) $D(md-nb)$
- d) $D^{-1}(md-nb)$

{{< details "Solución" >}}

Por la regla de Cramer:

$$
y=\frac{\begin{vmatrix}a&m\\c&n\end{vmatrix}}{\begin{vmatrix}a&b\\c&d\end{vmatrix}}=\frac{an-cm}{ad-bc}
$$

Como $D^{-1}=ad-bc$, se tiene $D=1/(ad-bc)$. Entonces $y=D(an-cm)$, que es la
opción **a)**. La opción c) corresponde a $x$.

{{< /details >}}
