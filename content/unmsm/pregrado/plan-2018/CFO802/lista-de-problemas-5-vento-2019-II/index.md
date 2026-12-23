---
title: "Física del Estado Sólido I: lista de problemas 5, 2019-II (Vento)"
layout: "exam"
exam: "Lista de problemas 5 (Vento)"
semester: "2019-II"
author: "jaime-francisco-vento-flores"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Demuestre que la red recíproca de la red recíproca es la red directa.

{{< details "Solución" >}}

Los vectores primitivos de la red recíproca son los únicos que cumplen

$$
\vec a_i\cdot\vec b_j = 2\pi\delta_{ij}. \qquad (1)
$$

Son únicos porque los $\vec a_i$ no están en un mismo plano, y un vector queda
determinado por sus productos con tres vectores así.

Sean $\vec c_i$ los vectores primitivos de la recíproca de la recíproca. Por la
misma definición, son los únicos que cumplen $\vec b_j\cdot\vec c_i =
2\pi\delta_{ij}$. Por (1), los $\vec a_i$ cumplen esa condición. Entonces $\vec
c_i = \vec a_i$, y las dos redes son la misma.

También se puede comprobar con la fórmula explícita. Con $v = \vec a_1\cdot(\vec
a_2\times\vec a_3)$ y $\vec b_2\times\vec b_3 = (2\pi)^2\vec a_1/v$,

$$
\vec c_1 = 2\pi\,\frac{\vec b_2\times\vec b_3}{\vec b_1\cdot(\vec b_2\times\vec b_3)} = 2\pi\,\frac{(2\pi)^2\vec a_1/v}{(2\pi)^3/v} = \vec a_1.
$$

{{< /details >}}

## Problema 2

Considere la red recíproca de una red de Bravais bidimensional para un conjunto
de vectores primitivos dados por $\vec a_1$ y $\vec a_2$.

- (a) Demuestre que los vectores primitivos de la red recíproca pueden
  expresarse como

  $$
  \vec b_1 = \frac{2\pi}{A_c}\left[|\vec a_2|^2\,\vec a_1-(\vec a_1\cdot\vec a_2)\,\vec a_2\right], \qquad
  \vec b_2 = \frac{2\pi}{A_c}\left[|\vec a_1|^2\,\vec a_2-(\vec a_1\cdot\vec a_2)\,\vec a_1\right],
  $$

  donde $A_c = |\vec a_1\times\vec a_2|^2$.

- (b) Verifique directamente que $\vec b_1$ y $\vec b_2$ satisfacen la relación
  de ortogonalidad $\vec a_i\cdot\vec b_j = 2\pi\delta_{ij}$.

{{< details "Solución" >}}

**(a)** Los dos vectores recíprocos están en el plano, así que $\vec b_1 =
\alpha\vec a_1+\beta\vec a_2$. Las condiciones $\vec a_2\cdot\vec b_1 = 0$ y
$\vec a_1\cdot\vec b_1 = 2\pi$ dan

$$
\alpha\,(\vec a_1\cdot\vec a_2)+\beta\,|\vec a_2|^2 = 0, \qquad
\alpha\,|\vec a_1|^2+\beta\,(\vec a_1\cdot\vec a_2) = 2\pi.
$$

De la primera, $\beta = -\alpha(\vec a_1\cdot\vec a_2)/|\vec a_2|^2$. Al
reemplazar en la segunda,

$$
\alpha = \frac{2\pi|\vec a_2|^2}{|\vec a_1|^2|\vec a_2|^2-(\vec a_1\cdot\vec a_2)^2} = \frac{2\pi|\vec a_2|^2}{A_c}, \qquad
\beta = -\frac{2\pi(\vec a_1\cdot\vec a_2)}{A_c}.
$$

En el último paso se usa $|\vec a_1|^2|\vec a_2|^2-(\vec a_1\cdot\vec
a_2)^2 = |\vec a_1\times\vec a_2|^2$. Es la expresión pedida. La de $\vec b_2$
se obtiene al intercambiar los índices 1 y 2.

Con esta definición, $A_c$ es el cuadrado del área de la celda.

**(b)** Para $\vec b_1$,

$$
\vec a_1\cdot\vec b_1 = \frac{2\pi}{A_c}\left[|\vec a_2|^2|\vec a_1|^2-(\vec a_1\cdot\vec a_2)^2\right] = 2\pi,
$$

$$
\vec a_2\cdot\vec b_1 = \frac{2\pi}{A_c}\left[|\vec a_2|^2(\vec a_1\cdot\vec a_2)-(\vec a_1\cdot\vec a_2)|\vec a_2|^2\right] = 0.
$$

Con los índices intercambiados, $\vec a_2\cdot\vec b_2 = 2\pi$ y $\vec
a_1\cdot\vec b_2 = 0$.

{{< /details >}}

## Problema 3

Una red de Bravais bidimensional tiene los vectores primitivos (en nm)

$$
\vec a_1 = 0{,}4\,\hat e_x, \qquad \vec a_2 = 0{,}1\,\hat e_x+0{,}2\,\hat e_y.
$$

- (a) Calcule los vectores primitivos de la red recíproca.
- (b) Diseñe la red recíproca y construya la primera zona de Brillouin.
- (c) Diseñe los planos con índices de Miller $(11)$, $(10)$ y $(52)$.
- (d) Calcule la distancia entre los planos $(11)$ más próximos.

{{< details "Solución" >}}

Es el mismo enunciado del
[problema 16 de la práctica dirigida 4](../practica-dirigida-4-landauro-2022-ii/#problema-16),
que está resuelto allí, con las figuras.

{{< /details >}}

## Problema 4

- (a) Encuentre la razón de las longitudes de las diagonales de cada cara
  paralelogramo de la primera zona de Brillouin para la red de Bravais cúbica
  centrada en el cuerpo, BCC.
- (b) Encuentre la razón de la longitud de un borde del poliedro que limita la
  primera zona de Brillouin de la red cúbica centrada en las caras, FCC, a la
  longitud de la celda unitaria convencional de la red recíproca.

{{< details "Solución" >}}

Las coordenadas de esta solución están en unidades de $2\pi/a$.

**(a)** La recíproca de una BCC es una FCC. Sus vectores más cortos son los doce
de la forma $(1,1,0)$. Los planos que los cortan por la mitad limitan un
dodecaedro rómbico, de doce caras iguales.

La cara de $\vec G = (1,1,0)$ está en el plano $k_x+k_y = 1$, con centro en
$(\frac12,\frac12,0)$. La limitan los planos de los vectores vecinos,
$(1,0,\pm1)$ y $(0,1,\pm1)$:

$$
k_x\pm k_z = 1, \qquad k_y\pm k_z = 1.
$$

Los vértices son los puntos donde se cortan:

- $(1,0,0)$ y $(0,1,0)$, separados $\sqrt2$.
- $(\frac12,\frac12,\frac12)$ y $(\frac12,\frac12,-\frac12)$, separados 1.

Las diagonales son perpendiculares y su razón es $\sqrt2$.

**(b)** La recíproca de una FCC es una BCC, con una celda convencional de lado 2
en estas unidades, es decir, $4\pi/a$. La zona es un octaedro truncado. Dos
vértices vecinos son $(\frac12,1,0)$ y $(0,1,\frac12)$, en el borde del cuadrado
del plano $k_y = 1$. La arista mide

$$
\sqrt{\left(\tfrac12\right)^2+\left(\tfrac12\right)^2} = \frac{\sqrt2}{2},
$$

y la razón es

$$
\frac{\sqrt2/2}{2} = \frac{\sqrt2}{4} = 0{,}354.
$$

Todas las aristas miden lo mismo, también las que separan dos hexágonos.

{{< /details >}}

## Problema 5

Un metal monovalente monoatómico tiene una estructura FCC con constante de red
$a$. El metal consiste de $N$ celdas primitivas ($N$ es muy grande). Considere
libres e independientes a los electrones de conducción del metal.

- (a) Encuentre la densidad de niveles para los electrones.
- (b) Encuentre el número de valores permitidos de $\vec k$ en la primera zona
  de Brillouin.
- (c) Encuentre la razón entre el volumen de la esfera de Fermi y el volumen de
  la primera zona de Brillouin.

{{< details "Solución" >}}

**(a)** La celda primitiva tiene volumen $a^3/4$, así que el cristal ocupa $V =
Na^3/4$. En el espacio $k$ hay $V/(2\pi)^3$ valores por unidad de volumen, y
cada uno admite dos electrones. Hasta la energía $\varepsilon = \hbar^2k^2/2m$
caben

$$
2\,\frac{V}{(2\pi)^3}\,\frac{4\pi k^3}{3} = \frac{V}{3\pi^2}\left(\frac{2m\varepsilon}{\hbar^2}\right)^{3/2}
$$

electrones. Al derivar se obtiene la densidad de niveles,

$$
D(\varepsilon) = \frac{V}{2\pi^2}\left(\frac{2m}{\hbar^2}\right)^{3/2}\sqrt\varepsilon = \frac{Na^3}{8\pi^2}\left(\frac{2m}{\hbar^2}\right)^{3/2}\sqrt\varepsilon.
$$

En el nivel de Fermi vale $3N/(2\varepsilon_F)$, porque hay un electrón por
celda.

**(b)** El volumen de la zona es $(2\pi)^3$ dividido entre el de la celda
primitiva. El número de valores es

$$
\frac{V}{(2\pi)^3}\,\frac{(2\pi)^3}{a^3/4} = \frac{4V}{a^3} = N.
$$

Hay tantos valores de $\vec k$ como celdas primitivas.

**(c)** Hay $N$ electrones y cada $\vec k$ admite dos, así que solo se ocupan
$N/2$ de los $N$ valores de la zona. La razón es $1/2$.

El cálculo directo lo confirma. Con $n = 4/a^3$, $k_F^3 = 3\pi^2n = 12\pi^2/a^3$
y

$$
\frac{\frac43\pi k_F^3}{32\pi^3/a^3} = \frac{16\pi^3/a^3}{32\pi^3/a^3} = \frac12.
$$

La razón no depende de la estructura: vale $1/2$ en cualquier metal con un
electrón por celda primitiva.

{{< /details >}}
