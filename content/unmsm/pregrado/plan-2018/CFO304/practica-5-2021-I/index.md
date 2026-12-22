---
title: "Álgebra Lineal: práctica calificada 5, 2021-I"
layout: "exam"
exam: "Práctica calificada 5"
semester: "2021-I"
author: "soledad-ramirez-carrasco"
original: "https://drive.google.com/file/d/1pFacdXOjpKCZoxc6ZX2XAWtf0ThgA4N0/view"
date: 2026-12-22
draft: false
math: true
---

Control N.° 5, 7 de setiembre de 2021. $\mathcal{L}(V)$ es el espacio de las
transformaciones lineales de $V$ en $V$.

## Problema 1

(8 puntos) Sea $T\in\mathcal{L}(\mathbb{R}^3)$ definida por:

$$
T(x,y,z)=(-x-3y+4z,\,-4x+4z,\,3x-4y)
$$

Determine si $T$ es diagonalizable. Justifique.

{{< details "Solución" >}}

La matriz de $T$ en la base canónica es:

$$
A=\begin{bmatrix}-1&-3&4\\-4&0&4\\3&-4&0\end{bmatrix}
$$

Su polinomio característico es:

$$
\det(\lambda I-A)=\lambda^3+\lambda^2-8\lambda-12=(\lambda-3)(\lambda+2)^2
$$

El autovalor $\lambda=-2$ tiene multiplicidad algebraica 2. Falta su
multiplicidad geométrica:

$$
A+2I=\begin{bmatrix}1&-3&4\\-4&2&4\\3&-4&2\end{bmatrix}\longrightarrow\begin{bmatrix}1&-3&4\\0&-10&20\\0&5&-10\end{bmatrix}\longrightarrow\begin{bmatrix}1&-3&4\\0&1&-2\\0&0&0\end{bmatrix}
$$

El rango es 2, así que $\dim E_{-2}=3-2=1$, con $E_{-2}=L\{(2,2,1)\}$. Como
$1\lt2$, no hay una base de autovectores y **$T$ no es diagonalizable**.

{{< /details >}}

## Problema 2

(12 puntos) Dada la transformación lineal $T\in\mathcal{L}(\mathbb{R}^2)$
definida por:

$$
T(x,y)=(-7x+5y,\,-x-3y)
$$

Obtenga la representación matricial más simple asociada a $T$. Exhiba la base
que consigue dicha representación matricial.

{{< details "Solución" >}}

La matriz de $T$ en la base canónica y su polinomio característico son:

$$
A=\begin{bmatrix}-7&5\\-1&-3\end{bmatrix},\qquad\lambda^2+10\lambda+26=0\ \Rightarrow\ \lambda=-5\pm i
$$

No hay autovalores reales, así que $T$ no es diagonalizable en $\mathbb{R}^2$.
La forma más simple es la canónica real, con la parte real $-5$ en la diagonal y
la parte imaginaria $\pm1$ fuera de ella.

Se define $N=T+5I$, que cumple $N^2=-I$. Con $u=(1,0)$:

$$
w=N(u)=(-2,-1),\qquad N(w)=-u
$$

Por tanto, $T(u)=-5u+w$ y $T(w)=-u-5w$. En la base $B=\{(1,0);(-2,-1)\}$:

$$
[T]_B=\begin{bmatrix}-5&-1\\1&-5\end{bmatrix}
$$

{{< /details >}}
