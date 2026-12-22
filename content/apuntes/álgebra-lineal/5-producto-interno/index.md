---
title: "Producto interno y espacio dual"
description:
  "Longitudes y ángulos en cualquier espacio vectorial, bases ortonormales y las
  funciones lineales que dan números."
lead:
  "Longitudes y ángulos en cualquier espacio vectorial, bases ortonormales y las
  funciones lineales que dan números."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 50
types: ["matemática"]
---

## Producto interno

Un **producto interno** asigna a cada par de vectores un escalar $\langle u,
v\rangle$ con tres propiedades:

1. Es lineal en la primera entrada: $\langle ku + v, w\rangle = k\langle u,
   w\rangle + \langle v, w\rangle$.
2. Al intercambiar los vectores se conjuga: $\langle v, u\rangle =
   \overline{\langle u, v\rangle}$.
3. Es positivo: $\langle v, v\rangle\geq0$, y solo vale cero si $v = 0$.

Con escalares reales, la segunda dice que es simétrico. Con complejos, un
escalar sale **conjugado** de la segunda entrada: $\langle u, kv\rangle =
\bar{k}\langle u, v\rangle$. En mecánica cuántica se usa el convenio contrario,
lineal en la segunda.

| Espacio                                | Producto interno usual              |
| -------------------------------------- | ----------------------------------- |
| $\mathbb{R}^n$                         | $\sum u_iv_i$                       |
| $\mathbb{C}^n$                         | $\sum u_i\overline{v_i}$            |
| Funciones reales continuas en $[a, b]$ | $\displaystyle\int_a^bf(x)g(x)\,dx$ |
| Matrices reales                        | $\operatorname{tr}(A^tB)$           |

La **norma** es $\|v\| = \sqrt{\langle v, v\rangle}$. Dos vectores son
**ortogonales** si $\langle u, v\rangle = 0$. Siempre se cumple la desigualdad
de Cauchy-Schwarz:

$$
|\langle u, v\rangle| \leq \|u\|\,\|v\|. \tag{1}
$$

La igualdad vale solo si $u$ y $v$ son dependientes.

## Bases ortonormales

Una base es **ortonormal** si sus vectores son ortogonales entre sí y tienen
norma 1. En ella, las coordenadas se hallan sin resolver ningún sistema:

$$
v = \langle v, e_1\rangle e_1 + \dots + \langle v, e_n\rangle e_n. \tag{2}
$$

Además, vectores ortogonales y no nulos siempre son linealmente independientes.

### Proyección

La proyección de $v$ sobre $u$ es la parte de $v$ en la dirección de $u$:

$$
\operatorname{proy}_uv = \frac{\langle v, u\rangle}{\langle u, u\rangle}\,u. \tag{3}
$$

Lo que queda, $v - \operatorname{proy}_uv$, es ortogonal a $u$.

{{< svg src="proyeccion.typ" alt="El vector v se separa en su proyección sobre u y una parte perpendicular a u." caption="El vector $v$ es la suma de su proyección sobre $u$ y una parte ortogonal a $u$." >}}

### Gram-Schmidt

Este método convierte cualquier base $\{v_1, v_2, \dots\}$ en una ortogonal. A
cada vector le quitas sus proyecciones sobre los anteriores ya corregidos:

$$
\begin{aligned}u_1 &= v_1,\\u_2 &= v_2 - \operatorname{proy}_{u_1}v_2,\\u_3 &= v_3 - \operatorname{proy}_{u_1}v_3 - \operatorname{proy}_{u_2}v_3.\end{aligned} \tag{4}
$$

Al final, divide cada uno entre su norma.

**Ejemplo.** Con $v_1 = (1, 1, 0)$ y $v_2 = (1, 0, 1)$,

$$
u_2 = (1, 0, 1) - \frac{1}{2}(1, 1, 0) = \left(\frac{1}{2}, -\frac{1}{2}, 1\right).
$$

Puedes usar $(1, -1, 2)$, que tiene la misma dirección. La base ortonormal es
$\frac{1}{\sqrt2}(1, 1, 0)$ y $\frac{1}{\sqrt6}(1, -1, 2)$.

### Complemento ortogonal

$W^\perp$ es el conjunto de los vectores ortogonales a todo $W$. En dimensión
finita,

$$
V = W\oplus W^\perp. \tag{5}
$$

En $\mathbb{R}^3$, el complemento del plano $ax + by + cz = 0$ es la recta
$L\{(a, b, c)\}$.

## El espacio dual

Un **funcional lineal** es una transformación lineal $f:V\to K$: recibe un
vector y da un número. En $\mathbb{R}^3$, todos tienen la forma $f(x, y, z) =
ax + by + cz$. El conjunto de todos es el **espacio dual** $V^\ast$. Si $V$
tiene dimensión finita, $\dim V^\ast = \dim V$.

A cada base $\{v_1, \dots, v_n\}$ de $V$ le corresponde una **base dual**
$\{f_1, \dots, f_n\}$ de $V^\ast$:

$$
f_i(v_j) = \begin{cases}1 & i = j,\\0 & i\neq j.\end{cases} \tag{6}
$$

El funcional $f_i$ da la coordenada $i$ de un vector en esa base. En la
práctica, pon los vectores de la base como columnas de una matriz $P$. Los
coeficientes de $f_i$ son la **fila** $i$ de $P^{-1}$.

**Ejemplo.** Para $\{(1, 1), (1, -1)\}$,

$$
P^{-1} = \begin{bmatrix}\frac12&\frac12\\\frac12&-\frac12\end{bmatrix}, \qquad f_1(x, y) = \frac{x + y}{2}, \quad f_2(x, y) = \frac{x - y}{2}.
$$

Si $V$ tiene dimensión finita y un producto interno, cada funcional es el
producto por un vector fijo: $f(v) = \langle v, w\rangle$. Es el teorema de
Riesz. Los _bras_ de la mecánica cuántica son funcionales, y los _kets_, los
vectores.

## Formas bilineales

Una **forma bilineal** $\varphi:V\times V\to K$ es lineal en cada entrada por
separado. Todo producto interno real lo es. Una forma bilineal no tiene por qué
ser simétrica ni positiva. Con una base, se escribe con una matriz: $\varphi(u,
v) = [u]^tM[v]$.

## Preguntas

**1.** Completa $\frac{1}{3}(1, 2, 2)$ y $\frac{1}{3}(2, 1, -2)$ a una base
ortonormal de $\mathbb{R}^3$.

{{< details "Solución" >}}

Los dos tienen norma 1, y su producto es $\frac{1}{9}(2 + 2 - 4) = 0$. El
tercero es su producto vectorial:

$$
\frac{1}{9}(1, 2, 2)\times(2, 1, -2) = \frac{1}{9}(-6, 6, -3) = \frac{1}{3}(-2, 2, -1).
$$

El opuesto también sirve.

{{< /details >}}

**2.** Halla la base dual de $\{(1, 0, 0), (1, 1, 0), (1, 1, 1)\}$.

{{< details "Solución" >}}

$$
P = \begin{bmatrix}1&1&1\\0&1&1\\0&0&1\end{bmatrix}, \qquad P^{-1} = \begin{bmatrix}1&-1&0\\0&1&-1\\0&0&1\end{bmatrix}.
$$

Las filas dan $f_1 = x - y$, $f_2 = y - z$ y $f_3 = z$.

{{< /details >}}

**3.** Con $\langle f, g\rangle = \int_{-1}^1f(x)g(x)\,dx$, aplica Gram-Schmidt
a $\{1, x, x^2\}$.

{{< details "Solución" >}}

$\langle x, 1\rangle = 0$, así que $x$ no cambia. Para $x^2$, $\langle x^2,
x\rangle = 0$, $\langle x^2, 1\rangle = \frac{2}{3}$ y $\langle 1, 1\rangle =
2$:

$$
u_3 = x^2 - \frac{2/3}{2} = x^2 - \frac{1}{3}.
$$

Son, salvo un factor, los polinomios de Legendre. Aparecen en el átomo de
hidrógeno y en el electromagnetismo.

{{< /details >}}
