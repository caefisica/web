---
title: "Sistemas de ecuaciones lineales"
description:
  "Cómo resolver un sistema por eliminación y cómo saber, antes de resolverlo,
  cuántas soluciones tiene."
lead:
  "Cómo resolver un sistema por eliminación y cómo saber, antes de resolverlo,
  cuántas soluciones tiene."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 10
types: ["matemática"]
---

## Tres casos

Un sistema lineal de $m$ ecuaciones con $n$ incógnitas se escribe $Ax = b$. $A$
es la matriz de los coeficientes, de $m\times n$. Solo puede pasar una de tres
cosas:

- Tiene **una** solución.
- Tiene **infinitas** soluciones.
- No tiene **ninguna**: es incompatible.

{{< svg src="casos.typ" alt="Tres pares de rectas en el plano: dos que se cortan en un punto, dos que coinciden y dos paralelas." caption="Dos ecuaciones con dos incógnitas son dos rectas: se cortan, coinciden o son paralelas." >}}

## Eliminación de Gauss

Tres operaciones con las filas no cambian las soluciones:

1. Intercambiar dos filas.
2. Multiplicar una fila por un número distinto de cero.
3. Sumar a una fila un múltiplo de otra.

Úsalas en la matriz ampliada $[A\mid b]$ hasta que cada fila empiece más a la
derecha que la anterior. Esa es la **forma escalonada**. El primer número no
nulo de cada fila es su **pivote**. Después, despeja de abajo hacia arriba.

**Ejemplo.** Resuelve

$$
\begin{aligned}x + y + z &= 6\\2x - y + z &= 3\\x + 2y - z &= 2\end{aligned}
$$

Resta la primera fila a las otras, dos veces a la segunda y una a la tercera.
Luego intercambia las dos últimas:

$$
\left[\begin{array}{ccc|c}1&1&1&6\\2&-1&1&3\\1&2&-1&2\end{array}\right]\to
\left[\begin{array}{ccc|c}1&1&1&6\\0&1&-2&-4\\0&-3&-1&-9\end{array}\right]\to
\left[\begin{array}{ccc|c}1&1&1&6\\0&1&-2&-4\\0&0&-7&-21\end{array}\right]
$$

La última fila da $z = 3$. La segunda, $y = -4 + 2(3) = 2$. La primera, $x = 6 -
2 - 3 = 1$. Reemplaza en las ecuaciones originales para comprobar.

## Contar las soluciones

El **rango** de una matriz, $r(A)$, es el número de pivotes. Con él, el teorema
de Rouché-Frobenius separa los tres casos:

| Condición               | Soluciones                           |
| ----------------------- | ------------------------------------ |
| $r(A) < r(A\mid b)$     | Ninguna                              |
| $r(A) = r(A\mid b) = n$ | Una                                  |
| $r(A) = r(A\mid b) < n$ | Infinitas, con $n - r(A)$ parámetros |

El primer caso se reconoce por una fila $0 = c$ con $c\neq0$. Las variables sin
pivote son las **libres**: cada una es un parámetro.

**Ejemplo.** En el sistema

$$
\begin{aligned}x + 2y - z &= 1\\2x + 4y - z &= 4\end{aligned}
$$

restar dos veces la primera a la segunda da $z = 2$. Entonces $x = 3 - 2y$. La
variable $y$ es libre:

$$
(x, y, z) = (3, 0, 2) + t(-2, 1, 0), \qquad t\in\mathbb{R}. \tag{1}
$$

El conjunto de soluciones es una recta. El vector $(3, 0, 2)$ es una solución
**particular** y $t(-2, 1, 0)$ son las soluciones de $Ax = 0$. Siempre es así:
la solución general es una particular más todas las del sistema homogéneo.

### El sistema homogéneo

$Ax = 0$ siempre tiene la solución $x = 0$. Tiene otras solo si $r(A) < n$. Si
hay más incógnitas que ecuaciones, siempre las tiene, porque $r(A)\leq m < n$.

## La regla de Cramer

Si $A$ es cuadrada y $\det A\neq0$, la solución es única y

$$
x_i = \frac{\det A_i}{\det A}, \tag{2}
$$

donde $A_i$ es $A$ con la columna $i$ reemplazada por $b$. Es útil con letras o
con sistemas de $2\times2$. Para sistemas más grandes, la eliminación es mucho
más rápida.

Si $\det A = 0$, la regla no se puede usar. El sistema puede tener infinitas
soluciones o ninguna: escalona para saberlo.

## Preguntas

**1.** ¿Cuántas soluciones tiene este sistema según el valor de $k$?

$$
\begin{aligned}kx + y &= 1\\x + ky &= 1\end{aligned}
$$

{{< details "Solución" >}}

El determinante es $k^2 - 1$.

- Si $k\neq\pm1$, hay una solución: $x = y = \frac{1}{k + 1}$.
- Si $k = 1$, las dos ecuaciones son $x + y = 1$. Hay infinitas.
- Si $k = -1$, son $-x + y = 1$ y $x - y = 1$. Al sumarlas queda $0 = 2$: no hay
  ninguna.

{{< /details >}}

**2.** Halla $c$ para que este sistema tenga solución:

$$
\begin{aligned}x - y + z &= 1\\2x + y - z &= 3\\4x - y + z &= c\end{aligned}
$$

{{< details "Solución" >}}

El primer miembro de la tercera ecuación es el doble del de la primera más el de
la segunda. Para que no haya contradicción, $c = 2(1) + 3 = 5$. Con ese valor,
la tercera ecuación sobra y hay infinitas soluciones con un parámetro.

{{< /details >}}

**3.** Un sistema tiene 3 ecuaciones y 5 incógnitas. ¿Puede tener una sola
solución?

{{< details "Solución" >}}

No. El rango es como mucho 3, menor que $n = 5$. Si tiene solución, tiene
infinitas, con al menos dos parámetros. También puede no tener ninguna.

{{< /details >}}
