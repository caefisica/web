---
title: "Álgebra Lineal: práctica calificada 4, 2021-I"
layout: "exam"
exam: "Práctica calificada 4"
semester: "2021-I"
author: "soledad-ramirez-carrasco"
original: "https://drive.google.com/file/d/1SHwIsY9WA2odj5k4csd8tXZtjJ1gdKzg/view"
date: 2026-12-22
draft: false
math: true
---

Control N.° 4, 19 de agosto de 2021.

## Problema 1

(3 puntos) Sea $A\in\mathbb{R}^{n\times n}$ una matriz que tiene autovalores,
¿entonces $A$ y $A^t$ tienen los mismos autovalores? Justifique.

{{< details "Solución" >}}

**Sí.** Los autovalores son las raíces del polinomio característico. Una matriz
y su transpuesta tienen el mismo determinante, así que:

$$
\det(A^t-\lambda I)=\det\left[(A-\lambda I)^t\right]=\det(A-\lambda I)
$$

Los dos polinomios característicos son iguales y tienen las mismas raíces, con
las mismas multiplicidades. Los autovectores, en cambio, pueden ser distintos.

{{< /details >}}

## Problema 2

(6 puntos) Halle los autovalores de la matriz $A\in\mathbb{R}^{3\times3}$,

$$
A=\begin{bmatrix}1&1&2\\1&2&1\\2&1&1\end{bmatrix}
$$

{{< details "Solución" >}}

Cada fila de $A$ suma 4, así que $\lambda=4$ es un autovalor con autovector
$(1,1,1)$. El polinomio característico lo confirma:

$$
\det(\lambda I-A)=\lambda^3-4\lambda^2-\lambda+4=(\lambda-4)(\lambda-1)(\lambda+1)
$$

Los autovalores son $4$, $1$ y $-1$. Su suma coincide con la traza, $4$, y su
producto con el determinante, $-4$.

{{< /details >}}

## Problema 3

Dada la transformación lineal $T:\mathbb{R}^3\to\mathbb{R}^3$ definida por
$T(x,y,z)=(x,y,-z)$.

- a) (3 puntos) Calcule los autovalores de $T$.
- b) (8 puntos) Halle los autoespacios de $T$ asociados a cada uno de los
  autovalores. Determine la dimensión de dichos autoespacios.

{{< details "Solución" >}}

**a)** La matriz de $T$ en la base canónica es diagonal, con entradas $1$, $1$ y
$-1$. El polinomio característico es $(\lambda-1)^2(\lambda+1)$ y los
autovalores son $\lambda=1$, con multiplicidad 2, y $\lambda=-1$.

**b)** Para $\lambda=1$ se resuelve $T(x,y,z)=(x,y,z)$, que exige $-z=z$, es
decir, $z=0$:

$$
E_1=\{(x,y,0) \mid x,y\in\mathbb{R}\}=L\{(1,0,0);(0,1,0)\},\qquad\dim E_1=2
$$

Para $\lambda=-1$ se resuelve $T(x,y,z)=(-x,-y,-z)$, que exige $x=y=0$:

$$
E_{-1}=\{(0,0,z) \mid z\in\mathbb{R}\}=L\{(0,0,1)\},\qquad\dim E_{-1}=1
$$

$T$ es la reflexión respecto al plano $xy$. Los vectores del plano no cambian y
los del eje $z$ se invierten.

{{< /details >}}
