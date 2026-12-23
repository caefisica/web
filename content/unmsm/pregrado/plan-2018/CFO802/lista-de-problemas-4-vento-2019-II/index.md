---
title: "Física del Estado Sólido I: lista de problemas 4, 2019-II (Vento)"
layout: "exam"
exam: "Lista de problemas 4 (Vento)"
semester: "2019-II"
author: "jaime-francisco-vento-flores"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Las posiciones de los átomos de carbono en el diamante toman la forma

$$
\vec R = (n_1+x)\,a\hat\imath+(n_2+y)\,a\hat\jmath+(n_3+z)\,a\hat k, \qquad (1)
$$

donde $a = 3{,}56683\times10^{-10}\ \text{m}$ es la constante de red, los $n_i$
($i = 1, 2, 3$) son enteros arbitrarios, y $(x, y, z)$ toma uno de los
siguientes ocho valores:

$$
\begin{aligned}
&(0,0,0),\ (\tfrac14,\tfrac14,\tfrac14),\ (0,\tfrac12,\tfrac12),\ (\tfrac12,0,\tfrac12),\\
&(\tfrac12,\tfrac12,0),\ (\tfrac14,\tfrac34,\tfrac34),\ (\tfrac34,\tfrac14,\tfrac34),\ (\tfrac34,\tfrac34,\tfrac14).
\end{aligned}
$$

- (a) Considere $\vec t = \xi a\hat\imath+\zeta a\hat\jmath+\eta a\hat k$, donde
  $0\le\xi,\zeta,\eta\lt1$. Encuentre los valores de $\xi$, $\zeta$ y $\eta$
  tales que $\vec t$ es un vector de traslación. Es decir, si hay un carbono en
  $\vec R$, siempre habrá otro átomo de carbono en $\vec R+\vec t$.
- (b) Encuentre los vectores primitivos $\vec a_1$, $\vec a_2$ y $\vec a_3$
  tales que todos los vectores de traslación toman la forma $m_1\vec a_1+m_2\vec
  a_2+m_3\vec a_3$, con $m_1$, $m_2$ y $m_3$ enteros.
- (c) Encuentre las longitudes de los vectores $\vec a_1$, $\vec a_2$ y $\vec
  a_3$ y los ángulos entre ellos.

{{< details "Solución" >}}

El documento original pide $0\lt\xi,\zeta,\eta\lt1$. Con esa condición no habría
ninguna solución, porque cada traslación tiene una componente nula.

**(a)** Los ocho átomos se separan en dos grupos de cuatro:

- Grupo A: $(0,0,0)$, $(0,\frac12,\frac12)$, $(\frac12,0,\frac12)$ y
  $(\frac12,\frac12,0)$.
- Grupo B: los mismos cuatro puntos más $(\frac14,\frac14,\frac14)$.

Como hay un átomo en el origen, $\vec t$ tiene que terminar en un átomo. Solo
hay ocho candidatos.

Los cuatro vectores del grupo A sirven. La suma de dos de ellos es otro vector
del grupo A, salvo enteros, así que llevan A sobre A y B sobre B. Por ejemplo,
$(0,\frac12,\frac12)+(\frac12,0,\frac12) =
(\frac12,\frac12,1)\equiv(\frac12,\frac12,0)$.

Los del grupo B no sirven. Llevan A sobre B, pero al aplicarlos a un átomo de B
llegan a un lugar vacío. Por ejemplo, $(\frac14,\frac14,\frac14)$ lleva el átomo
de $(\frac14,\frac14,\frac14)$ a $(\frac12,\frac12,\frac12)$, donde no hay
carbono.

Las traslaciones que no son nulas son

$$
(\xi,\zeta,\eta) = (0,\tfrac12,\tfrac12),\quad(\tfrac12,0,\tfrac12),\quad(\tfrac12,\tfrac12,0).
$$

**(b)** Son las de una red cúbica centrada en las caras. Un conjunto de vectores
primitivos es

$$
\vec a_1 = \frac a2(\hat\jmath+\hat k), \qquad \vec a_2 = \frac a2(\hat\imath+\hat k), \qquad \vec a_3 = \frac a2(\hat\imath+\hat\jmath).
$$

Con ellos se obtienen las aristas del cubo, por ejemplo $\vec a_2+\vec a_3-\vec
a_1 = a\hat\imath$, y por tanto todas las traslaciones. El volumen de su celda
es

$$
|\vec a_1\cdot(\vec a_2\times\vec a_3)| = \frac{a^3}{4}.
$$

El cubo contiene cuatro puntos de red y ocho átomos, así que la base tiene dos
átomos: $(0,0,0)$ y $(\frac14,\frac14,\frac14)$.

**(c)** Los tres miden lo mismo,

$$
|\vec a_i| = \frac a2\sqrt{1+1} = \frac{a}{\sqrt2} = 2{,}522\ \text{Å}.
$$

El producto de dos cualesquiera es $\vec a_1\cdot\vec a_2 = a^2/4$. Entonces

$$
\cos\theta = \frac{a^2/4}{a^2/2} = \frac12 \quad\Rightarrow\quad \theta = 60^\circ.
$$

{{< /details >}}

## Problema 2

Considere una red monoclínica con ángulo $\gamma$ no ortogonal. Los vectores
base convencionales son

$$
\vec a_1 = a\hat e_x, \qquad \vec a_2 = b(\cos\gamma\,\hat e_x+\operatorname{sen}\gamma\,\hat e_y), \qquad \vec a_3 = c\hat e_z.
$$

Dentro de la celda convencional, los átomos están en $(0,0,0)$ y $(\vec a_1+\vec
a_3)/2$.

- (a) Demuestre que la misma red puede ser generada usando los vectores
  primitivos

  $$
  \vec c_1 = \frac12(\vec a_1+\vec a_3), \qquad \vec c_2 = \vec a_2, \qquad \vec c_3 = \frac12(\vec a_1-\vec a_3).
  $$

- (b) Encuentre los volúmenes de las celdas convencional y primitiva.

{{< details "Solución" >}}

**(a)** Hay que mostrar dos cosas: que cada átomo es una combinación entera de
los $\vec c_i$ y que cada combinación entera es un átomo.

_De los átomos a los $\vec c_i$._ De la definición, $\vec a_1 = \vec c_1+\vec
c_3$ y $\vec a_3 = \vec c_1-\vec c_3$. Los átomos están en

$$
\vec R = n_1\vec a_1+n_2\vec a_2+n_3\vec a_3+p\,\frac{\vec a_1+\vec a_3}{2}, \qquad p = 0, 1,
$$

y al reemplazar

$$
\vec R = (n_1+n_3+p)\,\vec c_1+n_2\vec c_2+(n_1-n_3)\,\vec c_3.
$$

Los tres coeficientes son enteros.

_De los $\vec c_i$ a los átomos._ Una combinación entera es

$$
m_1\vec c_1+m_2\vec c_2+m_3\vec c_3 = \frac{m_1+m_3}{2}\,\vec a_1+m_2\vec a_2+\frac{m_1-m_3}{2}\,\vec a_3.
$$

Los números $m_1+m_3$ y $m_1-m_3$ difieren en $2m_3$, así que son los dos pares
o los dos impares. Si son pares, el punto es un vértice de una celda
convencional. Si son impares, es un vértice más $(\vec a_1+\vec a_3)/2$. En los
dos casos hay un átomo.

**(b)** La celda convencional tiene volumen

$$
V = |\vec a_1\cdot(\vec a_2\times\vec a_3)| = abc\operatorname{sen}\gamma.
$$

Para la primitiva,

$$
\vec c_1\cdot(\vec c_2\times\vec c_3) = \frac14(\vec a_1+\vec a_3)\cdot\left[\vec a_2\times(\vec a_1-\vec a_3)\right] = \frac14\left(-V-V\right) = -\frac V2,
$$

y su volumen es $\frac12abc\operatorname{sen}\gamma$. Es la mitad, porque la
celda convencional contiene dos puntos de la red.

{{< /details >}}
