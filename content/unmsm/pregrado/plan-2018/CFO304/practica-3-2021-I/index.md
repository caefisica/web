---
title: "Álgebra Lineal: práctica calificada 3, 2021-I"
layout: "exam"
exam: "Práctica calificada 3"
semester: "2021-I"
author: "soledad-ramirez-carrasco"
original: "https://drive.google.com/file/d/10B_lt2Glqc6VTA0yDgtNY66SB6Se5s9C/view"
date: 2026-12-22
draft: false
math: true
---

Control N.° 3, 6 de julio de 2021. $L\{\dots\}$ es el subespacio generado por
los vectores entre llaves.

## Problema 1

(3 puntos) Determine cuál o cuáles de los siguientes conjuntos **no** son
subespacios vectoriales de $(\mathbb{R}^2,+,\mathbb{R},\cdot)$.

- i) $R=\{(x,y)\in\mathbb{R}^2 \mid x+y=1\}$
- ii) $S=\{(x,y)\in\mathbb{R}^2 \mid x\le y\}$
- iii) $T=\{(x,y)\in\mathbb{R}^2 \mid x-y\in\mathbb{Z}\}$
- iv) $U=\{(x,y)\in\mathbb{R}^2 \mid x+y=0\}$

{{< details "Solución" >}}

**No son subespacios $R$, $S$ y $T$.**

- i) $R$ no contiene al vector nulo, porque $0+0\neq1$.
- ii) $S$ contiene a $(0,1)$, pero no a $(-1)(0,1)=(0,-1)$, porque $0\le-1$ es
  falso.
- iii) $T$ contiene a $(1,0)$, pero no a $\frac12(1,0)=\left(\frac12,0\right)$,
  porque $\frac12\notin\mathbb{Z}$.
- iv) $U$ sí es subespacio. Contiene al vector nulo. Si $x+y=0$ y $x'+y'=0$,
  entonces $(x+kx')+(y+ky')=0$ para todo $k\in\mathbb{R}$.

{{< /details >}}

## Problema 2

(3 puntos) Determine si $(1,2,2)\in L\{(-1,0,2);(-1,2,4)\}$. Justifique.

{{< details "Solución" >}}

Se buscan $\alpha$ y $\beta$ tales que $(1,2,2)=\alpha(-1,0,2)+\beta(-1,2,4)$:

$$
\begin{aligned}-\alpha-\beta&=1\\2\beta&=2\\2\alpha+4\beta&=2\end{aligned}
$$

Las dos primeras ecuaciones dan $\beta=1$ y $\alpha=-2$. Con esos valores la
tercera da $2(-2)+4(1)=0\neq2$. El sistema es incompatible y el vector **no
pertenece** al subespacio.

{{< /details >}}

## Problema 3

(3 puntos) Si $V=L\{(1,0);(2,2);(3,0)\}$, halle la dimensión de $V$.

{{< details "Solución" >}}

Los vectores $(1,0)$ y $(2,2)$ son linealmente independientes, porque

$$
\begin{vmatrix}1&0\\2&2\end{vmatrix}=2\neq0
$$

El tercero es múltiplo del primero: $(3,0)=3(1,0)$. Entonces $\dim V=2$, es
decir, $V=\mathbb{R}^2$.

{{< /details >}}

## Problema 4

(4 puntos) Hallar la dimensión del subespacio $T=\{(4a,a+b,b-a) \mid
a,b\in\mathbb{R}\}$. Exhiba una base para $T$.

{{< details "Solución" >}}

Se separan los parámetros:

$$
(4a,a+b,b-a)=a(4,1,-1)+b(0,1,1)
$$

Los vectores $(4,1,-1)$ y $(0,1,1)$ generan $T$. Son linealmente independientes,
porque ninguno es múltiplo del otro. Por tanto, $\{(4,1,-1),(0,1,1)\}$ es una
base y $\dim T=2$.

{{< /details >}}

## Problema 5

(4 puntos) Dados los siguientes subconjuntos de $\mathbb{R}^3$,

$$
\begin{aligned}U&=\{(x,y,z)\in\mathbb{R}^3 \mid x=y+z\}\\V&=\{(x,y,z)\in\mathbb{R}^3 \mid 3x-3y=-z\}\end{aligned}
$$

Determine si $U\cap V$ es subespacio de $(\mathbb{R}^3,+,\mathbb{R},\cdot)$.
Justifique.

{{< details "Solución" >}}

Se halla la intersección. De $U$ sale $x-y=z$. Al reemplazar en $V$ queda
$3z=-z$, de donde $z=0$ y $x=y$:

$$
U\cap V=\{(x,x,0) \mid x\in\mathbb{R}\}=L\{(1,1,0)\}
$$

**Sí es subespacio**, porque es el conjunto generado por un vector. Es una recta
que pasa por el origen.

También se puede justificar sin hallarla: $U$ y $V$ son soluciones de ecuaciones
lineales homogéneas, así que son subespacios, y la intersección de dos
subespacios es un subespacio.

{{< /details >}}

## Problema 6

(3 puntos) Dados $u=(1,2,0)$ y $v=(0,1,3)$, determine con cuál de los siguientes
vectores (dados a continuación) puede formar una base $B=\{u,v,w\}$ de
$(\mathbb{R}^3,+,\mathbb{R},\cdot)$.

- a) $w=(1,3,3)$
- b) $w=\left(\frac12,1,0\right)$
- c) $w=\left(2,\frac92,\frac32\right)$
- d) $w=\left(\pi,2\pi+\frac13,1\right)$

**Nota:** con los datos impresos ninguna opción cumple lo pedido.

{{< details "Solución" >}}

Los tres vectores forman una base si su determinante no es cero. Con
$w=(w_1,w_2,w_3)$:

$$
\begin{vmatrix}1&2&0\\0&1&3\\w_1&w_2&w_3\end{vmatrix}=6w_1-3w_2+w_3
$$

Se evalúa en cada opción:

- a) $6-9+3=0$. En efecto, $w=u+v$.
- b) $3-3+0=0$. En efecto, $w=\frac12u$.
- c) $12-\frac{27}{2}+\frac32=0$. En efecto, $w=2u+\frac12v$.
- d) $6\pi-(6\pi+1)+1=0$. En efecto, $w=\pi u+\frac13v$.

Los cuatro vectores están en el plano generado por $u$ y $v$. **Ninguno**
completa una base. Sirve cualquier $w$ con $6w_1-3w_2+w_3\neq0$, por ejemplo
$w=(0,0,1)$.

{{< /details >}}
