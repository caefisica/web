---
title: "Espacios vectoriales"
description:
  "Cómo reconocer un subespacio, cuándo unos vectores forman una base y qué
  significa la dimensión."
lead:
  "Cómo reconocer un subespacio, cuándo unos vectores forman una base y qué
  significa la dimensión."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 30
types: ["matemática"]
---

## Qué es un espacio vectorial

Es un conjunto cuyos elementos se pueden sumar entre sí y multiplicar por
escalares de $K$, con las reglas de siempre: la suma es conmutativa y
asociativa, hay un cero y opuestos, los escalares se distribuyen, y $1v = v$.
Los elementos se llaman **vectores**, aunque no sean flechas:

| Espacio             | Sus vectores                            | Dimensión |
| ------------------- | --------------------------------------- | --------- |
| $K^n$               | Listas de $n$ números                   | $n$       |
| $K^{m\times n}$     | Matrices de $m\times n$                 | $mn$      |
| $P_n$               | Polinomios de grado menor o igual a $n$ | $n + 1$   |
| Funciones continuas | Funciones $f:\mathbb{R}\to\mathbb{R}$   | Infinita  |

## Subespacios

Un subconjunto $W$ de $V$ es un **subespacio** si es un espacio vectorial con
las mismas operaciones. No hace falta revisar todas las reglas. Basta con tres:

1. $0\in W$.
2. Si $u, v\in W$, entonces $u + v\in W$.
3. Si $v\in W$ y $k\in K$, entonces $kv\in W$.

Las soluciones de ecuaciones lineales **homogéneas** siempre forman un
subespacio. Los de $\mathbb{R}^3$ son el origen, las rectas y los planos que
pasan por él, y todo $\mathbb{R}^3$.

Para mostrar que algo **no** es un subespacio basta un contraejemplo con
números. Las señales más comunes son una ecuación con término independiente, una
desigualdad, un producto de variables o un valor absoluto.

## Combinaciones lineales

$L\{v_1, \dots, v_k\}$ es el conjunto de todas las combinaciones $a_1v_1 +
\dots + a_kv_k$. Siempre es un subespacio. Para saber si $w$ está ahí, resuelve
el sistema $a_1v_1 + \dots + a_kv_k = w$.

Los vectores son **linealmente independientes** si

$$
a_1v_1 + \dots + a_kv_k = 0 \quad\Rightarrow\quad a_1 = \dots = a_k = 0. \tag{1}
$$

Si no lo son, alguno es combinación de los demás. Para comprobarlo, ponlos como
filas de una matriz y escalona: son independientes si ninguna fila queda en
cero. Con $n$ vectores de $K^n$, basta ver que el determinante no sea cero.

**Ejemplo.** Los vectores $(1, 2, 1)$, $(2, 1, 0)$ y $(4, 5, 2)$ son
dependientes, porque $(4, 5, 2) = 2(1, 2, 1) + (2, 1, 0)$.

## Base y dimensión

Una **base** de $V$ es un conjunto de vectores linealmente independientes que
genera $V$. Cada vector se escribe entonces de una sola forma como combinación
de la base. Los coeficientes son sus **coordenadas**, $[v]_B$.

{{< svg src="coordenadas.typ" alt="Una cuadrícula inclinada formada por los vectores u y v. El vector w llega al punto que está a dos pasos de u y uno de v." caption="En la base $B = \{u, v\}$, las coordenadas de $w = 2u + v$ son $(2, 1)$." >}}

**Ejemplo.** En la base $B = \{(1, 1), (1, -1)\}$, las coordenadas de $(5, 1)$
son $(3, 2)$, porque $3(1, 1) + 2(1, -1) = (5, 1)$.

Todas las bases de un espacio tienen el mismo número de vectores: su
**dimensión**. De ahí salen dos atajos. En un espacio de dimensión $n$:

- Más de $n$ vectores son siempre dependientes.
- $n$ vectores independientes ya son una base. No hace falta mostrar que
  generan.

La dimensión depende de los escalares. $\mathbb{C}$ tiene dimensión 1 sobre
$\mathbb{C}$ y dimensión 2 sobre $\mathbb{R}$, con base $\{1, i\}$.

### Hallar una base

**Si te dan ecuaciones**, despeja y separa los parámetros. Por ejemplo, en $x -
2y + z = 0$ se tiene $x = 2y - z$:

$$
(2y - z, y, z) = y(2, 1, 0) + z(-1, 0, 1). \tag{2}
$$

Una base es $\{(2, 1, 0), (-1, 0, 1)\}$ y la dimensión es 2.

**Si te dan generadores**, ponlos como filas y escalona. Las filas que no quedan
en cero son una base.

## Intersección y suma

La **intersección** $U\cap W$ de dos subespacios es un subespacio. Se halla al
juntar las ecuaciones de los dos. La **unión** casi nunca lo es: en
$\mathbb{R}^2$, la suma de un vector de un eje y uno del otro queda fuera de los
dos ejes.

La **suma** $U + W$ es el conjunto de todas las sumas $u + w$. También es un
subespacio, y

$$
\dim(U + W) = \dim U + \dim W - \dim(U\cap W). \tag{3}
$$

Si $U\cap W = \{0\}$, la suma es **directa** y se escribe $U\oplus W$. Cada
vector se separa entonces de una sola forma.

**Ejemplo.** Los planos $x - 2y + z = 0$ y $x + y + z = 0$ se cortan donde $3y =
0$, es decir, $y = 0$ y $z = -x$. La intersección es la recta $L\{(1, 0, -1)\}$.
Por (3), la suma tiene dimensión $2 + 2 - 1 = 3$: es todo $\mathbb{R}^3$. No es
directa.

## Preguntas

**1.** ¿Es $W = \{(x, y)\in\mathbb{R}^2 \mid xy = 0\}$ un subespacio?

{{< details "Solución" >}}

No. $(1, 0)$ y $(0, 1)$ están en $W$, pero su suma $(1, 1)$ no. $W$ es la unión
de los dos ejes.

{{< /details >}}

**2.** Halla una base y la dimensión del espacio de las matrices de $2\times2$
con traza cero.

{{< details "Solución" >}}

La condición es $d = -a$. Al separar los parámetros,

$$
\begin{bmatrix}a&b\\c&-a\end{bmatrix} = a\begin{bmatrix}1&0\\0&-1\end{bmatrix} + b\begin{bmatrix}0&1\\0&0\end{bmatrix} + c\begin{bmatrix}0&0\\1&0\end{bmatrix}.
$$

Las tres matrices son una base y la dimensión es 3.

{{< /details >}}

**3.** ¿Para qué valores de $k$ son una base de $\mathbb{R}^3$ los vectores $(1,
1, k)$, $(1, k, 1)$ y $(k, 1, 1)$?

{{< details "Solución" >}}

Son tres vectores en dimensión 3: basta que el determinante no sea cero.

$$
\begin{vmatrix}1&1&k\\1&k&1\\k&1&1\end{vmatrix} = 3k - 2 - k^3 = -(k - 1)^2(k + 2).
$$

Son una base si $k\neq1$ y $k\neq-2$. Con $k = 1$, los tres son iguales. Con
$k = -2$, suman cero.

{{< /details >}}
