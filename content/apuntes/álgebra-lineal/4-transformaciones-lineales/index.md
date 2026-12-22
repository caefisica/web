---
title: "Transformaciones lineales"
description:
  "Funciones que respetan la suma y el producto por un escalar, su núcleo, su
  imagen y su matriz en cada base."
lead:
  "Funciones que respetan la suma y el producto por un escalar, su núcleo, su
  imagen y su matriz en cada base."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 40
types: ["matemática"]
---

## Qué es lineal

Una función $T:V\to W$ entre dos espacios con los mismos escalares es **lineal**
si, para todos los vectores $u, v$ y todo escalar $k$,

$$
T(ku + v) = kT(u) + T(v). \tag{1}
$$

De ahí, $T(0) = 0$. Si eso falla, no es lineal. Son lineales las rotaciones
alrededor del origen, las proyecciones, multiplicar por una matriz, derivar e
integrar.

{{< svg src="cuadricula.typ" alt="A la izquierda, una cuadrícula de cuadrados con los vectores e1 y e2. A la derecha, la misma cuadrícula convertida en paralelogramos iguales, con los vectores T(e1) y T(e2)." caption="Una transformación lineal deja el origen fijo y lleva rectas paralelas a rectas paralelas. Las imágenes de $e_1$ y $e_2$ la determinan." >}}

### Basta conocerla en una base

Si $\{v_1, \dots, v_n\}$ es una base de $V$, puedes elegir libremente las
imágenes $T(v_i)$, y con eso $T$ queda determinada. Para hallar $T(v)$, escribe
$v$ en esa base.

**Ejemplo.** Halla $T:\mathbb{R}^2\to\mathbb{R}^3$ con $T(1, 1) = (2, 0, 1)$ y
$T(1, -1) = (0, 4, 1)$. Como

$$
(x, y) = \frac{x + y}{2}(1, 1) + \frac{x - y}{2}(1, -1),
$$

resulta

$$
T(x, y) = \frac{x + y}{2}(2, 0, 1) + \frac{x - y}{2}(0, 4, 1) = (x + y,\ 2x - 2y,\ x).
$$

## Núcleo e imagen

$$
\operatorname{Nuc}(T) = \{v\in V \mid T(v) = 0\}, \qquad \operatorname{Im}(T) = \{T(v) \mid v\in V\}. \tag{2}
$$

El núcleo es un subespacio de $V$ y la imagen, uno de $W$. Para hallar el
núcleo, resuelve $T(v) = 0$. La imagen está generada por las imágenes de una
base de $V$: escalónalas para quedarte con las independientes.

El **teorema de la dimensión** los relaciona:

$$
\dim V = \dim\operatorname{Nuc}(T) + \dim\operatorname{Im}(T). \tag{3}
$$

Con él, hallar uno te da la dimensión del otro.

| Nombre       | Condición                       | Qué significa                        |
| ------------ | ------------------------------- | ------------------------------------ |
| Monomorfismo | $\operatorname{Nuc}(T) = \{0\}$ | Inyectiva: no junta dos vectores     |
| Epimorfismo  | $\operatorname{Im}(T) = W$      | Sobreyectiva: llega a todo $W$       |
| Isomorfismo  | Las dos                         | Tiene inversa, que también es lineal |

Si $\dim V = \dim W$ y es finita, cumplir una de las dos condiciones obliga a
cumplir la otra.

**Ejemplo.** Sea $T(x, y, z) = (x + y, y + z)$. De $T(v) = 0$ salen $x = -y$ y
$z = -y$, así que $\operatorname{Nuc}(T) = L\{(1, -1, 1)\}$. Por (3), la imagen
tiene dimensión $3 - 1 = 2$: es todo $\mathbb{R}^2$. $T$ es epimorfismo y no es
monomorfismo.

## La matriz de una transformación

Elige una base $B = \{v_1, \dots, v_n\}$ de $V$ y una $C$ de $W$. La matriz de
$T$ tiene en la columna $j$ las coordenadas de $T(v_j)$ en $C$. Entonces

$$
[T(v)]_C = [T]\,[v]_B. \tag{4}
$$

La matriz multiplica **coordenadas**, no vectores. Si la base no es la canónica,
sigue tres pasos: halla $[v]_B$, multiplica y vuelve a armar el vector con la
base $C$.

La composición $S\circ T$ corresponde al producto de las matrices, en el mismo
orden: primero actúa la de la derecha.

### Cambiar de base

Sea $A$ la matriz de $T:K^n\to K^n$ en la base canónica, y $P$ la matriz que
tiene como **columnas** los vectores de otra base $B$. Entonces

$$
[T]_B = P^{-1}AP. \tag{5}
$$

Dos matrices que se relacionan así son **semejantes**. Tienen la misma traza, el
mismo determinante y el mismo rango, porque describen la misma transformación.

**Ejemplo.** Sea $T(x, y) = (x + 3y, 3x + y)$ y $B = \{(1, 1), (1, -1)\}$. Aquí
es más rápido aplicar $T$ a la base:

$$
T(1, 1) = (4, 4) = 4(1, 1), \qquad T(1, -1) = (-2, 2) = -2(1, -1).
$$

Entonces

$$
A = \begin{bmatrix}1&3\\3&1\end{bmatrix}, \qquad [T]_B = \begin{bmatrix}4&0\\0&-2\end{bmatrix}.
$$

Las dos tienen traza 2 y determinante $-8$. En la base $B$ la transformación se
entiende de un vistazo: estira por 4 en una dirección, y en la otra estira por 2
e invierte. El [capítulo 6]({{< relref
"/apuntes/álgebra-lineal/6-autovalores-y-formas-canónicas" >}}) muestra cómo
hallar esa base.

## Preguntas

**1.** ¿Son lineales $T(x, y) = (x + 1, y)$ y $S(x, y) = (xy, 0)$?

{{< details "Solución" >}}

Ninguna. $T(0, 0) = (1, 0)\neq0$. Con $S$ sí se cumple $S(0, 0) = 0$, pero
$S(2, 2) = (4, 0)$ y $2S(1, 1) = (2, 0)$. Que $T(0) = 0$ es necesario, pero no
suficiente.

{{< /details >}}

**2.** ¿Puede ser inyectiva una transformación lineal de $\mathbb{R}^4$ en
$\mathbb{R}^3$? ¿Y sobreyectiva una de $\mathbb{R}^3$ en $\mathbb{R}^4$?

{{< details "Solución" >}}

No. En la primera, la imagen tiene dimensión 3 como mucho, así que el núcleo
tiene al menos dimensión 1. En la segunda, la imagen tiene dimensión 3 como
mucho y no llena $\mathbb{R}^4$.

{{< /details >}}

**3.** Halla la matriz de la derivada $D:P_2\to P_2$ en la base $\{1, x, x^2\}$,
su núcleo y su imagen. ¿Cuánto vale $D^3$?

{{< details "Solución" >}}

$D(1) = 0$, $D(x) = 1$ y $D(x^2) = 2x$. Las coordenadas van en las columnas:

$$
[D] = \begin{bmatrix}0&1&0\\0&0&2\\0&0&0\end{bmatrix}.
$$

El núcleo son las constantes, y la imagen, los polinomios de grado menor o igual
a 1: $1 + 2 = 3$, como pide (3). $D^3 = 0$, porque la tercera derivada de un
polinomio de grado 2 es cero.

{{< /details >}}
