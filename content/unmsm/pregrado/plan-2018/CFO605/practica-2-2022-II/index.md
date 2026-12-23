---
title: "Física Moderna II: práctica calificada 2 2022-II"
layout: "exam"
exam: "Práctica calificada 2"
semester: "2022-II"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1GcIaLSdmWN5tse8akZKQ2k7wUqqzk5Ff/view"
date: 2026-12-22
draft: false
math: true
---

Práctica del 20 de diciembre de 2022. Duró 2 horas y cada pregunta valía 4
puntos.

## Problema 1

La intersección de determinado plano en el eje $X$ es $\frac{2}{3}a$, en el eje
$Y$ es $2b$ y en el eje $Z$ es $\frac{1}{3}c$. Bosqueje el plano. ¿Cuáles son
los índices de Miller de dicho plano?

{{< details "Solución" >}}

El plano corta a los tres ejes en los puntos dados:

{{< svg src="plano.typ" alt="Plano que corta al eje X en 2a/3, al eje Y en 2b y al eje Z en c/3" >}}

Las intersecciones, en unidades de $a$, $b$ y $c$, son $\frac{2}{3}$, $2$ y
$\frac{1}{3}$. Sus inversos son

$$
\frac{3}{2}, \quad \frac{1}{2}, \quad 3
$$

Multiplicamos por 2 para obtener los menores enteros. Los índices de Miller son
$(3\,1\,6)$.

{{< /details >}}

## Problema 2

Los vectores primitivos de traslación de una red espacial hexagonal pueden
tomarse como

$$
\vec{a} = \frac{\sqrt{3}\,a}{2}\,\hat{x} + \frac{a}{2}\,\hat{y}, \qquad \vec{b} = -\frac{\sqrt{3}\,a}{2}\,\hat{x} + \frac{a}{2}\,\hat{y}, \qquad \vec{c} = c\,\hat{z}
$$

1. Demostrar, a partir de $V = \det(\vec{a} \cdot \vec{b} \times \vec{c})$, que
   el volumen de la celda primitiva es $\frac{\sqrt{3}}{2}a^2 c$.
2. Demostrar que las traslaciones primitivas de la red recíproca son

   $$
   \vec{A} = \frac{2\pi}{\sqrt{3}\,a}\,\hat{x} + \frac{2\pi}{a}\,\hat{y}, \qquad \vec{B} = -\frac{2\pi}{\sqrt{3}\,a}\,\hat{x} + \frac{2\pi}{a}\,\hat{y}, \qquad \vec{C} = \frac{2\pi}{c}\,\hat{z}
   $$

   es decir, que la red es su propia recíproca, pero con los ejes girados.

{{< details "Solución" >}}

**1.** El producto mixto es el determinante de las componentes:

$$
V = \begin{vmatrix} \frac{\sqrt{3}a}{2} & \frac{a}{2} & 0 \\ -\frac{\sqrt{3}a}{2} & \frac{a}{2} & 0 \\ 0 & 0 & c \end{vmatrix} = c\left(\frac{\sqrt{3}a^2}{4} + \frac{\sqrt{3}a^2}{4}\right) = \frac{\sqrt{3}}{2}\,a^2 c
$$

**2.** Los vectores de la red recíproca se definen por

$$
\vec{A} = \frac{2\pi}{V}\,\vec{b} \times \vec{c}, \qquad \vec{B} = \frac{2\pi}{V}\,\vec{c} \times \vec{a}, \qquad \vec{C} = \frac{2\pi}{V}\,\vec{a} \times \vec{b}
$$

Los productos vectoriales son

$$
\begin{aligned}
\vec{b} \times \vec{c} &= \frac{ac}{2}\,\hat{x} + \frac{\sqrt{3}\,ac}{2}\,\hat{y} \\
\vec{c} \times \vec{a} &= -\frac{ac}{2}\,\hat{x} + \frac{\sqrt{3}\,ac}{2}\,\hat{y} \\
\vec{a} \times \vec{b} &= \frac{\sqrt{3}\,a^2}{2}\,\hat{z}
\end{aligned}
$$

Al multiplicar por $2\pi/V = 4\pi/(\sqrt{3}\,a^2 c)$ se obtienen los tres
vectores del enunciado.

Falta ver que la red es también hexagonal. Los dos vectores del plano miden lo
mismo:

$$
|\vec{A}| = |\vec{B}| = 2\pi\sqrt{\frac{1}{3a^2} + \frac{1}{a^2}} = \frac{4\pi}{\sqrt{3}\,a}
$$

$\vec{A}$ forma 60° con el eje $x$ y $\vec{B}$ forma 120°. Entre ellos hay 60°,
y dos vectores iguales a 60° generan una red hexagonal. En la red directa
$\vec{a}$ forma 30° con el eje $x$. La red recíproca es entonces una red
hexagonal girada 30° alrededor de $\hat{z}$, con lados $4\pi/(\sqrt{3}\,a)$ y
$2\pi/c$.

{{< /details >}}

## Problema 3

Calcule el número de vecinos más próximos de un átomo en las siguientes redes:

1. Cúbica simple (SC).
2. Cúbica centrada en el cuerpo (BCC).
3. Cúbica centrada en las caras (FCC).

{{< details "Solución" >}}

Ponemos el átomo en el origen y llamamos $a$ al lado del cubo.

**1.** En la SC los más cercanos están en $(\pm a, 0, 0)$, $(0, \pm a, 0)$ y
$(0, 0, \pm a)$. Son **6** vecinos a la distancia $a$.

**2.** En la BCC son los centros de los cubos que comparten ese vértice,
$\frac{a}{2}(\pm 1, \pm 1, \pm 1)$. Las combinaciones de signos dan $2^3 = 8$.
Son **8** vecinos a la distancia $\sqrt{3}\,a/2$.

**3.** En la FCC son los centros de las caras, $\frac{a}{2}(\pm 1, \pm 1, 0)$,
$\frac{a}{2}(\pm 1, 0, \pm 1)$ y $\frac{a}{2}(0, \pm 1, \pm 1)$. Cada grupo
da 4. Son **12** vecinos a la distancia $a/\sqrt{2}$.

{{< /details >}}

## Problema 4

Calcule la proporción de moléculas de I₂ que están en sus estados vibratorios
fundamental, primero excitado y segundo excitado a 25 °C. El número de onda
vibracional es $214.6\ \text{cm}^{-1}$.

{{< details "Solución" >}}

Los niveles de un oscilador armónico son $E_v = (v + \frac{1}{2})hc\tilde{\nu}$
y no están degenerados. Definimos

$$
x = \frac{hc\tilde{\nu}}{k_B T} = \frac{214.6\ \text{cm}^{-1}}{207.2\ \text{cm}^{-1}} = 1.036
$$

donde $k_B T/hc = 207.2\ \text{cm}^{-1}$ a 298.15 K. La fracción de moléculas en
el nivel $v$ es

$$
P_v = \frac{e^{-vx}}{\sum_{n=0}^{\infty} e^{-nx}} = (1 - e^{-x})\,e^{-vx}
$$

Con $e^{-x} = 0.355$ resulta

$$
P_0 = 0.645, \qquad P_1 = 0.229, \qquad P_2 = 0.081
$$

Cerca del 64.5 % está en el estado fundamental, el 22.9 % en el primero excitado
y el 8.1 % en el segundo. Queda un 4.5 % en niveles más altos.

{{< /details >}}

## Problema 5

Calcule la separación de los siguientes planos de una celda ortorrómbica con
$a = 0.82\ \text{nm}$, $b = 0.94\ \text{nm}$ y $c = 0.75\ \text{nm}$:

1. $(1\,2\,3)$
2. $(1\,3\,3)$
3. $(3\,9\,9)$
4. $(2\,4\,6)$

{{< details "Solución" >}}

En una celda ortorrómbica los ejes son perpendiculares y

$$
\frac{1}{d_{hkl}^2} = \frac{h^2}{a^2} + \frac{k^2}{b^2} + \frac{l^2}{c^2}
$$

**1.** Para $(1\,2\,3)$:

$$
\frac{1}{d^2} = \frac{1}{0.82^2} + \frac{4}{0.94^2} + \frac{9}{0.75^2} = 22.01\ \text{nm}^{-2} \quad\Rightarrow\quad d = 0.213\ \text{nm}
$$

**2.** Para $(1\,3\,3)$:

$$
\frac{1}{d^2} = \frac{1}{0.82^2} + \frac{9}{0.94^2} + \frac{9}{0.75^2} = 27.67\ \text{nm}^{-2} \quad\Rightarrow\quad d = 0.190\ \text{nm}
$$

**3.** Los índices de $(3\,9\,9)$ son el triple de los de $(1\,3\,3)$, y la
separación es la tercera parte: $d = 0.0634\ \text{nm}$.

**4.** Los índices de $(2\,4\,6)$ son el doble de los de $(1\,2\,3)$, y la
separación es la mitad: $d = 0.107\ \text{nm}$.

{{< /details >}}
