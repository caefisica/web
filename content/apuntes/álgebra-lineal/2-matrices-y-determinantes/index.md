---
title: "Matrices y determinantes"
description:
  "Las reglas del producto de matrices, cómo hallar una inversa y qué dice el
  determinante."
lead:
  "Las reglas del producto de matrices, cómo hallar una inversa y qué dice el
  determinante."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 20
types: ["matemática"]
---

## El producto

Si $A$ es de $m\times n$ y $B$ es de $n\times p$, el producto $AB$ es de
$m\times p$. Cada entrada es una fila de $A$ por una columna de $B$:

$$
(AB)_{ij} = \sum_{k=1}^{n}a_{ik}b_{kj}. \tag{1}
$$

Casi todas las reglas de los números siguen valiendo. Fallan tres:

- En general, $AB\neq BA$.
- $AB = 0$ no obliga a que $A = 0$ o $B = 0$.
- $AB = AC$ no obliga a que $B = C$. Sí lo hace si $A$ tiene inversa.

Por la primera, $(A + B)^2 = A^2 + AB + BA + B^2$. No juntes los dos términos
del medio.

## Transpuesta y traza

La **transpuesta** $A^t$ cambia filas por columnas. En un producto, invierte el
orden:

$$
(AB)^t = B^tA^t. \tag{2}
$$

Una matriz es **simétrica** si $A^t = A$, y **antisimétrica** si $A^t = -A$. La
diagonal de una antisimétrica real es cero.

La **traza** es la suma de la diagonal. Cumple $\operatorname{tr}(AB) =
\operatorname{tr}(BA)$, aunque $AB$ y $BA$ sean distintas.

## La inversa

La inversa de una matriz cuadrada $A$ cumple $AA^{-1} = A^{-1}A = I$. Si existe,
es única. También invierte el orden de un producto:

$$
(AB)^{-1} = B^{-1}A^{-1}. \tag{3}
$$

Para una matriz de $2\times2$, con $ad - bc\neq0$,

$$
\begin{bmatrix}a&b\\c&d\end{bmatrix}^{-1} = \frac{1}{ad - bc}\begin{bmatrix}d&-b\\-c&a\end{bmatrix}. \tag{4}
$$

Para matrices más grandes, usa **Gauss-Jordan**: escribe $[A\mid I]$ y opera con
las filas hasta tener $[I\mid A^{-1}]$.

**Ejemplo.**

$$
\left[\begin{array}{ccc|ccc}1&0&2&1&0&0\\0&1&1&0&1&0\\1&0&1&0&0&1\end{array}\right]\to
\left[\begin{array}{ccc|ccc}1&0&2&1&0&0\\0&1&1&0&1&0\\0&0&1&1&0&-1\end{array}\right]\to
\left[\begin{array}{ccc|ccc}1&0&0&-1&0&2\\0&1&0&-1&1&1\\0&0&1&1&0&-1\end{array}\right]
$$

Primero restaste la fila 1 a la 3 y le cambiaste el signo. Después usaste la
fila 3 para limpiar su columna. La inversa es la mitad derecha. Multiplícala por
$A$ para comprobar.

## El determinante

El determinante es un número que se calcula solo para matrices cuadradas. En
$\mathbb{R}^2$, su valor absoluto es el área del paralelogramo que forman las
columnas. En $\mathbb{R}^3$, es un volumen. Si vale cero, las columnas están en
una misma recta o en un mismo plano.

{{< svg src="area.typ" alt="Paralelogramo formado por los vectores (3, 1) y (1, 2), con área 5." caption="Las columnas $(3, 1)$ y $(1, 2)$ forman un paralelogramo de área $3(2) - 1(1) = 5$." >}}

Para una matriz de $2\times2$ es $ad - bc$. Para una más grande, desarrolla por
una fila $i$:

$$
\det A = \sum_{j=1}^{n}(-1)^{i+j}a_{ij}M_{ij}, \tag{5}
$$

donde $M_{ij}$ es el determinante de $A$ sin la fila $i$ y la columna $j$. Elige
la fila o la columna con más ceros.

### Las propiedades que ahorran cuentas

| Si haces esto                                     | El determinante         |
| ------------------------------------------------- | ----------------------- |
| Sumas a una fila un múltiplo de otra              | No cambia               |
| Intercambias dos filas                            | Cambia de signo         |
| Multiplicas **una** fila por $k$                  | Se multiplica por $k$   |
| Multiplicas toda la matriz de $n\times n$ por $k$ | Se multiplica por $k^n$ |
| Transpones                                        | No cambia               |

Lo mismo vale con las columnas. Además,

$$
\det(AB) = \det A\,\det B, \qquad \det(A^{-1}) = \frac{1}{\det A}, \tag{6}
$$

y el de una matriz triangular es el producto de su diagonal. Por eso conviene
hacer ceros antes de desarrollar.

**Ejemplo.**

$$
\begin{vmatrix}2&1&1\\4&3&1\\2&5&7\end{vmatrix} =
\begin{vmatrix}2&1&1\\0&1&-1\\0&4&6\end{vmatrix} =
\begin{vmatrix}2&1&1\\0&1&-1\\0&0&10\end{vmatrix} = 20.
$$

No existe una regla para $\det(A + B)$. No es $\det A + \det B$.

### La matriz adjunta

El **cofactor** de $a_{ij}$ es $(-1)^{i+j}M_{ij}$. La **adjunta** es la
transpuesta de la matriz de cofactores, y cumple

$$
A\,\operatorname{adj}(A) = (\det A)\,I. \tag{7}
$$

Si $\det A\neq0$, $A^{-1} = \operatorname{adj}(A)/\det A$. Al tomar
determinantes en (7), $\det(\operatorname{adj}A) = (\det A)^{n-1}$.

## Cuándo existe la inversa

Para una matriz $A$ de $n\times n$, todas estas frases dicen lo mismo:

- $A$ tiene inversa.
- $\det A\neq0$.
- $r(A) = n$.
- $Ax = 0$ solo tiene la solución $x = 0$.
- Las columnas de $A$ son linealmente independientes.

Usa la que sea más fácil de comprobar en cada problema.

## Preguntas

**1.** $A$ es de $3\times3$ y $\det A = 2$. Halla $\det(2A)$, $\det(A^{-1})$ y
$\det(\operatorname{adj}A)$.

{{< details "Solución" >}}

$\det(2A) = 2^3(2) = 16$, $\det(A^{-1}) = \frac{1}{2}$ y
$\det(\operatorname{adj}A) = 2^{3-1} = 4$.

{{< /details >}}

**2.** Da dos matrices no nulas de $2\times2$ con $AB = 0$. ¿Puede alguna tener
inversa?

{{< details "Solución" >}}

Por ejemplo,

$$
\begin{bmatrix}1&1\\1&1\end{bmatrix}\begin{bmatrix}1&-1\\-1&1\end{bmatrix} = \begin{bmatrix}0&0\\0&0\end{bmatrix}.
$$

Ninguna puede tenerla. Si existiera $A^{-1}$, al multiplicar $AB = 0$ por la
izquierda quedaría $B = 0$. Con $B^{-1}$, por la derecha, quedaría $A = 0$.

{{< /details >}}

**3.** Demuestra que toda matriz cuadrada es la suma de una simétrica y una
antisimétrica. Hállalas para $\begin{bmatrix}1&4\\2&3\end{bmatrix}$.

{{< details "Solución" >}}

$$
A = \frac{A + A^t}{2} + \frac{A - A^t}{2}.
$$

Al transponer, el primer término no cambia y el segundo cambia de signo. En el
ejemplo,

$$
\begin{bmatrix}1&4\\2&3\end{bmatrix} = \begin{bmatrix}1&3\\3&3\end{bmatrix} + \begin{bmatrix}0&1\\-1&0\end{bmatrix}.
$$

{{< /details >}}
