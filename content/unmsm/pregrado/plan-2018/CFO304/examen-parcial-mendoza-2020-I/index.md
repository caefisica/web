---
title: "Álgebra Lineal: examen parcial 2020-I (Mendoza)"
layout: "exam"
exam: "Examen parcial (Mendoza)"
semester: "2020-I"
author: "wilfredo-mendoza-quispe"
original: "https://drive.google.com/file/d/1Qiy9jrKl9IdTQu1ArhrY5wEC4MTId_ub/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 4 de agosto de 2020.

## Problema 1

Justifique la verdad o falsedad de los enunciados siguientes:

- i) Si $Ax=B$ es un sistema de $n$ ecuaciones con $n$ incógnitas, entonces el
  sistema necesariamente tiene solución única.
- ii) Si $A=(a_{ij})_{n\times n}$ en $\mathbb{C}^{n\times n}$ es tal que
  $a_{ij}=|A|$ si $i\ge j$ y $a_{ij}=0$ en otro caso, entonces $|A|=1$.
- iii) Si $A$ es una matriz inversible de orden $n$, entonces
  $\operatorname{adj}(|A|A)=|A|^n\cdot A^{-1}$.
- iv) Sea $S=\{(1,0,-1),(2,-1,0),(0,-1,2)\}\subset\mathbb{R}^3$, entonces
  $\dim(\langle S\rangle)=3$.
- v) Sea $V$ un $K$-espacio vectorial finito dimensional y $B\subset V$ un
  conjunto linealmente independiente, entonces $B$ es una base.

{{< details "Solución" >}}

**i) Falso.** El sistema $x+y=1$, $x+y=2$ no tiene solución, y $x+y=1$,
$2x+2y=2$ tiene infinitas. La solución es única solo si $\det A\neq0$.

**ii) Falso.** $A$ es triangular inferior y todas las entradas de su diagonal
valen $|A|$. Entonces $|A|=|A|^n$. La matriz nula cumple la condición con
$|A|=0$. Además, para $n\ge3$ hay otras soluciones no nulas en $\mathbb{C}$: las
raíces de $|A|^{n-1}=1$.

**iii) Verdadero.** Para un escalar $k$ se cumple
$\operatorname{adj}(kA)=k^{n-1}\operatorname{adj}(A)$, porque cada cofactor es
un determinante de orden $n-1$. Con $k=|A|$ y $\operatorname{adj}(A)=|A|A^{-1}$:

$$
\operatorname{adj}(|A|A)=|A|^{n-1}\,|A|\,A^{-1}=|A|^nA^{-1}
$$

**iv) Falso.** El determinante de los tres vectores es cero:

$$
\begin{vmatrix}1&0&-1\\2&-1&0\\0&-1&2\end{vmatrix}=1(-2)-1(-2)=0
$$

Los dos primeros son independientes y $(0,-1,2)=(2,-1,0)-2(1,0,-1)$. Entonces
$\dim(\langle S\rangle)=2$.

**v) Falso.** Falta que $B$ genere $V$. Por ejemplo, $\{(1,0)\}$ es linealmente
independiente en $\mathbb{R}^2$ pero no es una base.

{{< /details >}}

## Problema 2

Resuelva:

- i) Dado el sistema

$$
\begin{aligned}2x+y-z+w&=-6\\2y+3z+5w&=\lambda\\4x-5z-3w&=-5\end{aligned}
$$

elegir $\lambda$ de manera que el sistema de ecuaciones tenga solución.

- ii) Sea $A\in\mathbb{R}^{3\times3}$ tal que $A^t\cdot A=0$. Muestre que $A=0$.

{{< details "Solución" >}}

**i)** Al restar a la tercera ecuación el doble de la primera queda

$$
-2y-3z-5w=-5+12=7
$$

El primer miembro es el opuesto del de la segunda ecuación. Al sumarlas resulta
$0=\lambda+7$. El sistema tiene solución solo si $\lambda=-7$, y en ese caso
tiene infinitas, con dos parámetros libres.

**ii)** Se mira la diagonal de $A^tA$. La entrada $(j,j)$ es la suma de los
cuadrados de la columna $j$ de $A$:

$$
(A^tA)_{jj}=\sum_{i=1}^{3}a_{ij}^2=0
$$

Las entradas son reales, así que cada cuadrado es no negativo. Una suma nula
obliga a que $a_{ij}=0$ para todo $i$. Esto vale para cada columna, y entonces
$A=0$.

{{< /details >}}

## Problema 3

Resuelva:

- a) Usando operaciones elementales calcular $A^{-1}$ de
  $A=\begin{bmatrix}1&0&-1\\1&-1&b\\b&1&0\end{bmatrix}$, para $b\neq-\frac12$.
- b) Dada la ecuación $BXA=C$, donde $B=\operatorname{adj}(A)$,
  $C=\operatorname{adj}(B)$ y
  $A=\begin{bmatrix}9&0&1\\0&2&0\\1&1&1\end{bmatrix}$. Calcular
  $\operatorname{rang}(X)$.

{{< details "Solución" >}}

**a)** Se parte de $[A\mid I]$. Con $F_2\to F_2-F_1$ y $F_3\to F_3-bF_1$:

$$
\left[\begin{array}{ccc|ccc}1&0&-1&1&0&0\\0&-1&b+1&-1&1&0\\0&1&b&-b&0&1\end{array}\right]
$$

Con $F_3\to F_3+F_2$ la tercera fila es $(0,0,2b+1\mid-b-1,1,1)$. Se puede
dividir entre $2b+1$ porque $b\neq-\frac12$. Luego se usan $F_1\to F_1+F_3$ y
$F_2\to-F_2+(b+1)F_3$:

$$
A^{-1}=\frac{1}{2b+1}\begin{bmatrix}b&1&1\\-b^2&-b&b+1\\-b-1&1&1\end{bmatrix}
$$

**b)** El determinante es $|A|=9(2)+1(-2)=16\neq0$. Entonces $A$ es inversible,
y también lo son $B=\operatorname{adj}(A)=16A^{-1}$ y $C=\operatorname{adj}(B)$.
Al despejar,

$$
X=B^{-1}CA^{-1}
$$

es un producto de matrices inversibles, así que $\operatorname{rang}(X)=3$.

También se puede hallar $X$. Como
$\operatorname{adj}(\operatorname{adj}A)=|A|\,A$ para matrices de orden 3:

$$
X=\left(\frac{A}{16}\right)(16A)A^{-1}=A
$$

{{< /details >}}

## Problema 4

Resuelva:

- i) Muestre que $\dim_{\mathbb{R}}\mathbb{C}^n=2n$.
- ii) Calcular los generadores del $\mathbb{R}$-espacio vectorial

$$
S=\left\{\begin{pmatrix}a&b\\0&a\end{pmatrix}:a,b\in\mathbb{R}\right\}
$$

{{< details "Solución" >}}

**i)** Sean $e_1,\dots,e_n$ los vectores canónicos de $\mathbb{C}^n$. Se prueba
que $\{e_1,\dots,e_n,ie_1,\dots,ie_n\}$ es una base sobre $\mathbb{R}$.

- **Genera.** Todo $z=(z_1,\dots,z_n)$ con $z_k=x_k+iy_k$ se escribe como
  $z=\sum_kx_ke_k+\sum_ky_k(ie_k)$, con $x_k,y_k$ reales.
- **Es linealmente independiente.** Si esa suma es cero, cada componente cumple
  $x_k+iy_k=0$. Como $x_k$ e $y_k$ son reales, ambos son cero.

La base tiene $2n$ elementos, así que $\dim_{\mathbb{R}}\mathbb{C}^n=2n$.

**ii)** Se separan los parámetros:

$$
\begin{pmatrix}a&b\\0&a\end{pmatrix}=a\begin{pmatrix}1&0\\0&1\end{pmatrix}+b\begin{pmatrix}0&1\\0&0\end{pmatrix}
$$

Los generadores son $\begin{pmatrix}1&0\\0&1\end{pmatrix}$ y
$\begin{pmatrix}0&1\\0&0\end{pmatrix}$. Son independientes, así que forman una
base y $\dim S=2$.

{{< /details >}}
