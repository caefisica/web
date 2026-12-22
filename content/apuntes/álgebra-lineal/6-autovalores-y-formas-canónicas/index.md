---
title: "Autovalores y formas canónicas"
description:
  "Cómo hallar la base en la que una transformación se ve lo más simple posible,
  y qué hacer cuando no se puede diagonalizar."
lead:
  "Cómo hallar la base en la que una transformación se ve lo más simple posible,
  y qué hacer cuando no se puede diagonalizar."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 60
types: ["matemática"]
---

## Autovalores y autovectores

Un **autovector** de $T$ es un vector $v\neq0$ que no cambia de dirección: solo
se multiplica por un número, su **autovalor** $\lambda$.

$$
T(v) = \lambda v, \qquad v\neq0. \tag{1}
$$

{{< svg src="autovectores.typ" alt="Dos autovectores que se alargan sobre su propia recta al aplicarles T, y otro vector que cambia de dirección." caption="Con $T(x, y) = (2x + y, x + 2y)$, el vector $(1, 1)$ se estira por 3 y $(1, -1)$ no cambia. El vector $(0, 1)$ sí cambia de dirección." >}}

La ecuación (1) dice que $(A - \lambda I)v = 0$ tiene una solución distinta de
cero. Eso ocurre solo si el determinante es cero. Los autovalores son las raíces
del **polinomio característico**:

$$
p(\lambda) = \det(\lambda I - A). \tag{2}
$$

Para una matriz de $2\times2$ es $\lambda^2 - \operatorname{tr}(A)\,\lambda +
\det A$. En general, con las raíces complejas y sus repeticiones,

$$
\sum\lambda_i = \operatorname{tr}A, \qquad \prod\lambda_i = \det A. \tag{3}
$$

Usa (3) para comprobar tus cuentas. En una matriz triangular, los autovalores
están en la diagonal.

El **autoespacio** $E_\lambda$ es el conjunto de soluciones de $(A - \lambda
I)v = 0$. Es un subespacio.

**Ejemplo.** Para $A = \begin{bmatrix}4&1\\2&3\end{bmatrix}$, $p(\lambda) =
\lambda^2 - 7\lambda + 10 = (\lambda - 5)(\lambda - 2)$. Los autoespacios son

$$
E_5 = L\{(1, 1)\}, \qquad E_2 = L\{(1, -2)\}.
$$

## Diagonalizar

Si hay una base de autovectores, la matriz de $T$ en ella es diagonal. Con los
autovectores como columnas de $P$,

$$
P^{-1}AP = D. \tag{4}
$$

Los autovalores van en $D$ en el mismo orden que sus autovectores en $P$. Cada
autovalor tiene dos multiplicidades:

- La **algebraica**: cuántas veces es raíz de $p(\lambda)$.
- La **geométrica**: $\dim E_\lambda = n - r(A - \lambda I)$.

La geométrica es al menos 1 y nunca supera a la algebraica. $T$ es
**diagonalizable** si todas las raíces de $p$ están en $K$ y, para cada una, las
dos multiplicidades son iguales.

Dos atajos:

- Si hay $n$ autovalores distintos, es diagonalizable. Al revés no vale: la
  identidad es diagonal y tiene uno solo.
- Toda matriz **real y simétrica** es diagonalizable, con autovalores reales y
  una base ortonormal de autovectores. Es el teorema espectral. Lo mismo vale
  para las matrices complejas con $\overline{A}^t = A$, que son los observables
  de la mecánica cuántica.

**Ejemplo.** $\begin{bmatrix}3&1\\0&3\end{bmatrix}$ tiene solo el autovalor 3,
con multiplicidad algebraica 2. Pero $r(A - 3I) = 1$, así que la geométrica
es 1. No es diagonalizable.

### Potencias

Si $A = PDP^{-1}$, entonces

$$
A^n = PD^nP^{-1}, \tag{5}
$$

y $D^n$ solo pide elevar los números de la diagonal. También sirve para sistemas
de ecuaciones diferenciales $x' = Ax$: cada autovector da una solución
$e^{\lambda t}v$.

El teorema de **Cayley-Hamilton** dice que toda matriz cumple su propio
polinomio: $p(A) = 0$.

## Transformaciones nilpotentes

$N$ es **nilpotente** si alguna de sus potencias es cero. El **índice** es el
menor $k$ con $N^k = 0$. Su único autovalor es 0, su polinomio característico es
$\lambda^n$, y el índice nunca supera a $n$. Una nilpotente distinta de cero no
es diagonalizable.

Si $N^{k-1}v\neq0$, los vectores $N^{k-1}v, \dots, Nv, v$ son linealmente
independientes. En esa **cadena**, la matriz tiene unos encima de la diagonal.
Con $k = 3$:

$$
\begin{bmatrix}0&1&0\\0&0&1\\0&0&0\end{bmatrix}. \tag{6}
$$

## La forma de Jordan

Si todas las raíces de $p$ están en $K$, siempre hay una base en la que la
matriz está formada por **bloques de Jordan** en la diagonal:

$$
J = \begin{bmatrix}\lambda&1&0\\0&\lambda&1\\0&0&\lambda\end{bmatrix} = \lambda I + N. \tag{7}
$$

Para cada autovalor:

- El **número de bloques** es la multiplicidad geométrica.
- La **suma de sus tamaños** es la multiplicidad algebraica.
- El **bloque más grande** tiene como tamaño el menor $k$ con el que
  $r\left((A - \lambda I)^k\right)$ deja de bajar.

Hasta multiplicidad 3, los dos primeros datos bastan. Si es diagonalizable,
todos los bloques son de $1\times1$.

**Ejemplo.** Para $A = \begin{bmatrix}3&1\\-1&1\end{bmatrix}$, $p(\lambda) =
(\lambda - 2)^2$ y

$$
N = A - 2I = \begin{bmatrix}1&1\\-1&-1\end{bmatrix}, \qquad N^2 = 0.
$$

Toma un vector fuera del núcleo de $N$, como $v = (1, 0)$. Entonces $Nv = (1,
-1)$, y en la base $\{(1, -1), (1, 0)\}$

$$
[T]_B = \begin{bmatrix}2&1\\0&2\end{bmatrix}.
$$

El orden importa: si pones $v$ primero, el 1 queda debajo de la diagonal.

## Autovalores complejos

Una matriz real puede tener autovalores complejos. Vienen en pares $a\pm bi$. Si
se admiten escalares complejos, se trabaja igual que antes. Sobre $\mathbb{R}$
no se puede diagonalizar, y la forma más simple usa un bloque de $2\times2$ por
cada par.

Sea $p + iq$ un autovector de $a + bi$, con $p$ y $q$ reales. En la base $\{p,
q\}$,

$$
[T]_B = \begin{bmatrix}a&b\\-b&a\end{bmatrix}. \tag{8}
$$

Es una rotación combinada con un estiramiento por $\sqrt{a^2 + b^2}$.

**Ejemplo.** Para $A = \begin{bmatrix}1&-2\\1&3\end{bmatrix}$, $p(\lambda) =
\lambda^2 - 4\lambda + 5$ y $\lambda = 2\pm i$. Un autovector de $2 + i$ es $(2,
-1 - i)$, así que $p = (2, -1)$ y $q = (0, -1)$. En esa base la matriz es
$\begin{bmatrix}2&1\\-1&2\end{bmatrix}$.

## Qué hacer en un examen

Si te piden la representación matricial más simple de $T$:

1. Escribe la matriz y su polinomio característico.
2. Si las raíces son reales, compara las multiplicidades. Si coinciden,
   diagonaliza. Si no, usa Jordan.
3. Si hay raíces complejas y el espacio es real, usa el bloque (8).
4. Escribe la base, en orden, y comprueba una columna aplicando $T$.

## Preguntas

**1.** Halla $A^{10}$ para $A = \begin{bmatrix}2&1\\1&2\end{bmatrix}$.

{{< details "Solución" >}}

Los autovalores son 3 y 1, con autovectores $(1, 1)$ y $(1, -1)$. De (5),

$$
A^n = \frac{1}{2}\begin{bmatrix}3^n + 1&3^n - 1\\3^n - 1&3^n + 1\end{bmatrix}, \qquad A^{10} = \begin{bmatrix}29525&29524\\29524&29525\end{bmatrix}.
$$

{{< /details >}}

**2.** ¿Es diagonalizable $A = \begin{bmatrix}2&0&0\\1&2&0\\0&0&3\end{bmatrix}$?
Halla su forma de Jordan.

{{< details "Solución" >}}

Es triangular: sus autovalores son 2, con multiplicidad algebraica 2, y 3. Como
$r(A - 2I) = 2$, la multiplicidad geométrica de 2 es $3 - 2 = 1$. No es
diagonalizable. El 2 tiene un solo bloque, de $2\times2$:

$$
J = \begin{bmatrix}2&1&0\\0&2&0\\0&0&3\end{bmatrix}.
$$

{{< /details >}}

**3.** Halla el índice y los bloques de Jordan de $N(x, y, z, w) = (y, 0, w,
0)$.

{{< details "Solución" >}}

$N^2(x, y, z, w) = N(y, 0, w, 0) = 0$: el índice es 2. El núcleo es $y = w = 0$,
de dimensión 2, así que hay dos bloques. El más grande es de $2\times2$ y los
tamaños suman 4: son dos bloques de $2\times2$.

{{< /details >}}

**4.** Muestra que $A$ tiene inversa si y solo si 0 no es un autovalor. ¿Qué
autovalores tiene $A^{-1}$?

{{< details "Solución" >}}

0 es un autovalor si $\det(0I - A) = (-1)^n\det A = 0$, que es justo cuando no
hay inversa.

Si $Av = \lambda v$, al multiplicar por $A^{-1}$ queda $A^{-1}v =
\frac{1}{\lambda}v$. Los autovalores de $A^{-1}$ son los inversos, con los
mismos autovectores.

{{< /details >}}
