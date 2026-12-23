---
title: "Física del Estado Sólido I: práctica calificada 1, 2019-II (Vento)"
layout: "exam"
exam: "Práctica calificada 1 (Vento)"
semester: "2019-II"
author: "jaime-francisco-vento-flores"
original: "https://drive.google.com/file/d/1d8yWALCANg-hv2P0CRQBkPIn80-knxYp/view"
date: 2026-12-22
draft: false
math: true
---

El documento original incluye también la solución de otro ejercicio, sobre el
teorema de Bloch, que no pertenece a esta práctica.

## Problema 1

Demuestre las ecuaciones de la energía potencial, en la aproximación armónica,
dadas por las ecuaciones 22.9 y 22.10 (Ashcroft-Mermin).

{{< details "Solución" >}}

Partimos de un cristal cuyos iones interactúan por pares con un potencial
$\phi$. El ion del sitio $\vec{R}$ está en $\vec{r}(\vec{R}) = \vec{R} +
\vec{u}(\vec{R})$. La energía potencial es

$$
U = \frac{1}{2}\sum_{\vec{R}\vec{R}'}\phi\big(\vec{R}-\vec{R}'+\vec{u}(\vec{R})-\vec{u}(\vec{R}')\big).
$$

**Desarrollo de Taylor.** Los desplazamientos son pequeños. Para un vector
pequeño $\vec{a}$,

$$
\phi(\vec{r}+\vec{a}) = \phi(\vec{r}) + \vec{a}\cdot\nabla\phi(\vec{r}) + \frac{1}{2}(\vec{a}\cdot\nabla)^2\phi(\vec{r}) + \cdots
$$

Usamos $\vec{r} = \vec{R}-\vec{R}'$ y $\vec{a} =
\vec{u}(\vec{R})-\vec{u}(\vec{R}')$.

- El término de orden cero es la energía de equilibrio, $U^{\text{eq}} =
  \frac{1}{2}\sum_{\vec{R}\vec{R}'}\phi(\vec{R}-\vec{R}')$.
- El término lineal es cero. El coeficiente de $\vec{u}(\vec{R})$ es
  $\sum_{\vec{R}'}\nabla\phi(\vec{R}-\vec{R}')$, que es, salvo el signo, la
  fuerza sobre el ion en equilibrio.
- El término cuadrático es el potencial armónico.

**Forma con diferencias de desplazamientos.** Con $\phi_{\mu\nu}(\vec{r}) =
\dfrac{\partial^2\phi(\vec{r})}{\partial r_\mu\,\partial r_\nu}$, el término
cuadrático es

$$
U^{\text{arm}} = \frac{1}{4}\sum_{\vec{R}\vec{R}'}\sum_{\mu\nu}\big[u_\mu(\vec{R})-u_\mu(\vec{R}')\big]\,\phi_{\mu\nu}(\vec{R}-\vec{R}')\,\big[u_\nu(\vec{R})-u_\nu(\vec{R}')\big].
$$

**Forma con la matriz $D$.** Al multiplicar los corchetes salen cuatro
productos. Como $\phi_{\mu\nu}(\vec{r}) = \phi_{\mu\nu}(-\vec{r})$, los dos
productos con el mismo sitio son iguales entre sí, y también los dos productos
cruzados:

$$
U^{\text{arm}} = \frac{1}{2}\sum_{\vec{R}\vec{R}''}\sum_{\mu\nu}u_\mu(\vec{R})\,\phi_{\mu\nu}(\vec{R}-\vec{R}'')\,u_\nu(\vec{R}) - \frac{1}{2}\sum_{\vec{R}\vec{R}'}\sum_{\mu\nu}u_\mu(\vec{R})\,\phi_{\mu\nu}(\vec{R}-\vec{R}')\,u_\nu(\vec{R}').
$$

Los dos términos se juntan en

$$
U^{\text{arm}} = \frac{1}{2}\sum_{\vec{R}\vec{R}'}\sum_{\mu\nu}u_\mu(\vec{R})\,D_{\mu\nu}(\vec{R}-\vec{R}')\,u_\nu(\vec{R}'),
$$

con

$$
D_{\mu\nu}(\vec{R}-\vec{R}') = \delta_{\vec{R},\vec{R}'}\sum_{\vec{R}''}\phi_{\mu\nu}(\vec{R}-\vec{R}'') - \phi_{\mu\nu}(\vec{R}-\vec{R}').
$$

{{< /details >}}

## Problema 2

Calcule, usando el potencial armónico, la ecuación de autovalores dada por la
ecuación 22.53 (Ashcroft-Mermin).

{{< details "Solución" >}}

Deducimos la ecuación de autovalores de los modos normales de una red de Bravais
monoatómica.

**Ecuación de movimiento.** Con el potencial armónico del
[problema 1](#problema-1) y la simetría $D_{\mu\nu}(\vec{R}) =
D_{\nu\mu}(-\vec{R})$,

$$
M\,\ddot{u}_\mu(\vec{R}) = -\frac{\partial U^{\text{arm}}}{\partial u_\mu(\vec{R})} = -\sum_{\vec{R}'\nu}D_{\mu\nu}(\vec{R}-\vec{R}')\,u_\nu(\vec{R}').
$$

**Onda plana.** Probamos $\vec{u}(\vec{R},t) =
\vec{\epsilon}\,e^{i(\vec{k}\cdot\vec{R}-\omega t)}$. Al sustituir,

$$
-M\omega^2\,\vec{\epsilon}\,e^{i\vec{k}\cdot\vec{R}} = -\sum_{\vec{R}'}D(\vec{R}-\vec{R}')\,\vec{\epsilon}\,e^{i\vec{k}\cdot\vec{R}'}.
$$

Dividimos entre $e^{i\vec{k}\cdot\vec{R}}$ y llamamos $\vec{R}$ a la diferencia
de sitios:

$$
M\omega^2\,\vec{\epsilon} = D(\vec{k})\,\vec{\epsilon}, \qquad D(\vec{k}) = \sum_{\vec{R}}D(\vec{R})\,e^{-i\vec{k}\cdot\vec{R}}.
$$

Es una ecuación de autovalores de una matriz $3\times3$, llamada matriz
dinámica.

**Propiedades de la matriz.** Si todos los iones se desplazan lo mismo, la
energía no cambia, así que $\sum_{\vec{R}}D(\vec{R}) = 0$. Además $D(\vec{R}) =
D(-\vec{R})$. Con ambas,

$$
D(\vec{k}) = \frac{1}{2}\sum_{\vec{R}}D(\vec{R})\big[e^{-i\vec{k}\cdot\vec{R}}+e^{i\vec{k}\cdot\vec{R}}-2\big] = -2\sum_{\vec{R}}D(\vec{R})\operatorname{sen}^2\!\left(\frac{\vec{k}\cdot\vec{R}}{2}\right).
$$

$D(\vec{k})$ es real y simétrica. Por eso tiene tres autovectores ortogonales,
que son las polarizaciones $\vec{\epsilon}_s(\vec{k})$. Si sus autovalores son
$\lambda_s(\vec{k})$, las frecuencias son

$$
\omega_s(\vec{k}) = \sqrt{\frac{\lambda_s(\vec{k})}{M}}, \qquad s = 1,2,3.
$$

{{< /details >}}

## Problema 3

Considere una cadena lineal en la que los iones que se alternan tienen masas
$m_1$ y $m_2$ y solo los vecinos más cercanos interactúan a través de un resorte
de constante de fuerza $K$. Encuentre las relaciones de dispersión para los
modos normales. Discuta los casos límites para $m_1\gg m_2$ y $m_1 = m_2$.

{{< details "Solución" >}}

Sea $a$ el tamaño de la celda, que contiene un ion de cada tipo. Los iones
vecinos están a la distancia $a/2$. Llamamos $u_n$ y $v_n$ a los desplazamientos
de las masas $m_1$ y $m_2$ de la celda $n$.

$$
m_1\ddot{u}_n = K(v_n+v_{n-1}-2u_n), \qquad m_2\ddot{v}_n = K(u_{n+1}+u_n-2v_n).
$$

Con $u_n = A\,e^{i(kna-\omega t)}$ y $v_n = B\,e^{i(kna-\omega t)}$,

$$
\begin{pmatrix}2K-m_1\omega^2 & -K(1+e^{-ika})\\ -K(1+e^{ika}) & 2K-m_2\omega^2\end{pmatrix}\begin{pmatrix}A\\ B\end{pmatrix} = 0.
$$

El determinante debe ser cero. Como $|1+e^{ika}|^2 = 4\cos^2(ka/2)$,

$$
m_1m_2\,\omega^4 - 2K(m_1+m_2)\,\omega^2 + 4K^2\operatorname{sen}^2\frac{ka}{2} = 0.
$$

Las relaciones de dispersión son

$$
\omega_\pm^2 = K\left(\frac{1}{m_1}+\frac{1}{m_2}\right) \pm K\sqrt{\left(\frac{1}{m_1}+\frac{1}{m_2}\right)^2-\frac{4}{m_1m_2}\operatorname{sen}^2\frac{ka}{2}}.
$$

La rama $\omega_-$ es la acústica y la rama $\omega_+$ es la óptica. En $k =
\pi/a$ sus frecuencias son $\sqrt{2K/m_1}$ y $\sqrt{2K/m_2}$, y entre ellas hay
una brecha.

{{< svg src="dispersion.typ" alt="Dos gráficas de la frecuencia contra k entre menos pi sobre a y pi sobre a. Con masas distintas hay una brecha en los bordes entre la rama acústica y la óptica; con masas iguales las ramas se tocan en los bordes." >}}

**Caso $m_1\gg m_2$.** Desarrollamos la raíz en potencias de $m_2/m_1$:

$$
\omega_-\approx\sqrt{\frac{2K}{m_1}}\left|\operatorname{sen}\frac{ka}{2}\right|, \qquad \omega_+\approx\sqrt{\frac{2K}{m_2}}\left(1+\frac{m_2}{2m_1}\cos^2\frac{ka}{2}\right).
$$

En la rama acústica se mueven los iones pesados, unidos por dos resortes en
serie de constante equivalente $K/2$. La rama óptica es casi plana: cada ion
ligero vibra entre dos iones pesados casi quietos, con constante $2K$.

**Caso $m_1 = m_2 = m$.** Queda

$$
\omega_\pm^2 = \frac{2K}{m}\left(1\pm\left|\cos\frac{ka}{2}\right|\right),
$$

es decir, para $|k|\le\pi/a$,

$$
\omega_- = 2\sqrt{\frac{K}{m}}\left|\operatorname{sen}\frac{ka}{4}\right|, \qquad \omega_+ = 2\sqrt{\frac{K}{m}}\cos\frac{ka}{4}.
$$

Las dos ramas se tocan en $k = \pm\pi/a$ y la brecha desaparece. En realidad es
una sola rama, la de la cadena monoatómica de periodo $a/2$, doblada dentro de
la zona de Brillouin de la celda de tamaño $a$.

{{< /details >}}

## Problema 4

Un ejemplo comúnmente visto de un cristal unidimensional simple es una cadena de
masas puntuales, cada una de las cuales tiene dos vecinos más cercanos: uno está
a una distancia $d$ y la otra a una distancia $a-d$ ($d\ll a$) desde la
distancia en el equilibrio. Las dos masas puntuales vecinas están conectadas por
resortes, con constantes de fuerza de los resortes entre las masas puntuales más
próximas $K$ y entre las masas puntuales más distantes $G$ ($K\gt G$).

- (1) Escriba la energía potencial del cristal armónico en términos de los
  desplazamientos de masas puntuales desde los sitios de equilibrio.
- (2) Escriba las ecuaciones de movimiento clásicas para las masas puntuales.
- (3) Resuelva las ecuaciones de movimiento y calcule las relaciones de
  dispersión y los vectores de polarización de los modos normales de las
  vibraciones de la red.

{{< details "Solución" >}}

Todas las masas valen $M$. La celda $n$ tiene dos masas, con posiciones de
equilibrio $na$ y $na+d$. Sus desplazamientos son $u_1(na)$ y $u_2(na)$.

**(1)** Dentro de la celda actúa el resorte $K$. Entre la masa 2 de una celda y
la masa 1 de la siguiente actúa el resorte $G$:

$$
U^{\text{arm}} = \frac{K}{2}\sum_n\big[u_1(na)-u_2(na)\big]^2+\frac{G}{2}\sum_n\big[u_2(na)-u_1([n+1]a)\big]^2.
$$

**(2)** Con $M\ddot{u} = -\partial U^{\text{arm}}/\partial u$,

$$
M\ddot{u}_1(na) = -K\big[u_1(na)-u_2(na)\big]-G\big[u_1(na)-u_2([n-1]a)\big],
$$

$$
M\ddot{u}_2(na) = -K\big[u_2(na)-u_1(na)\big]-G\big[u_2(na)-u_1([n+1]a)\big].
$$

**(3)** Buscamos $u_1(na) = \epsilon_1e^{i(kna-\omega t)}$ y $u_2(na) =
\epsilon_2e^{i(kna-\omega t)}$:

$$
\big[M\omega^2-(K+G)\big]\epsilon_1+(K+Ge^{-ika})\,\epsilon_2 = 0,
$$

$$
(K+Ge^{ika})\,\epsilon_1+\big[M\omega^2-(K+G)\big]\epsilon_2 = 0.
$$

Hay solución distinta de cero si el determinante se anula:

$$
\big[M\omega^2-(K+G)\big]^2 = |K+Ge^{ika}|^2 = K^2+G^2+2KG\cos ka.
$$

Las relaciones de dispersión son

$$
\omega_\pm^2 = \frac{K+G}{M}\pm\frac{1}{M}\sqrt{K^2+G^2+2KG\cos ka}.
$$

Los vectores de polarización cumplen

$$
\frac{\epsilon_2}{\epsilon_1} = \mp\frac{K+Ge^{ika}}{|K+Ge^{ika}|}.
$$

Normalizados, son

$$
\begin{pmatrix}\epsilon_1\\ \epsilon_2\end{pmatrix}_{\!\pm} = \frac{1}{\sqrt{2}}\begin{pmatrix}1\\ \mp e^{i\varphi_k}\end{pmatrix}, \qquad e^{i\varphi_k} = \frac{K+Ge^{ika}}{|K+Ge^{ika}|}.
$$

- Rama acústica ($\omega_-$). Si $ka\ll1$,
  $\omega_-\approx|k|a\sqrt{\dfrac{KG}{2M(K+G)}}$ y $\epsilon_2 = \epsilon_1$:
  las dos masas se mueven juntas.
- Rama óptica ($\omega_+$). En $k = 0$, $\omega_+ = \sqrt{2(K+G)/M}$ y
  $\epsilon_2 = -\epsilon_1$: las dos masas se mueven en sentidos opuestos.
- En $k = \pi/a$ las frecuencias son $\sqrt{2G/M}$ y $\sqrt{2K/M}$. Hay una
  brecha porque $K\gt G$.

{{< /details >}}

## Problema 5

Un cristal tridimensional tiene una base de dos átomos. Las masas de los dos
átomos en la base son $m_1$ y $m_2$, respectivamente. Sean $\vec{v}_1$ y
$\vec{v}_2$ sus velocidades. Demuestre que, para un modo normal óptico en el
centro de la primera zona de Brillouin ($\vec{k} = 0$),
$m_1\vec{v}_1+m_2\vec{v}_2 = 0$.

{{< details "Solución" >}}

En un modo con $\vec{k} = 0$, todas las celdas hacen el mismo movimiento. Basta
con los desplazamientos $\vec{u}_1(t)$ y $\vec{u}_2(t)$ de una celda.

**La fuerza sobre una celda es cero.** La fuerza sobre un átomo depende solo de
los desplazamientos relativos. Entre átomos del mismo tipo el desplazamiento
relativo es cero y no aparece fuerza. Queda la fuerza entre los dos tipos. Con
una matriz de constantes de fuerza $C$,

$$
m_1\ddot{\vec{u}}_1 = -C(\vec{u}_1-\vec{u}_2), \qquad m_2\ddot{\vec{u}}_2 = -C(\vec{u}_2-\vec{u}_1).
$$

La matriz es la misma en las dos ecuaciones por la tercera ley de Newton. Al
sumarlas,

$$
m_1\ddot{\vec{u}}_1+m_2\ddot{\vec{u}}_2 = 0.
$$

**Modo normal.** En un modo de frecuencia $\omega$, $\ddot{\vec{u}}_j =
-\omega^2\vec{u}_j$. Entonces

$$
\omega^2(m_1\vec{u}_1+m_2\vec{u}_2) = 0.
$$

Un modo óptico tiene $\omega\neq0$ en $\vec{k} = 0$, así que
$m_1\vec{u}_1+m_2\vec{u}_2 = 0$ en todo instante. Al derivar respecto del
tiempo,

$$
m_1\vec{v}_1+m_2\vec{v}_2 = 0.
$$

El centro de masa de cada celda queda en reposo. Los modos acústicos no cumplen
esto, porque en $\vec{k} = 0$ tienen $\omega = 0$: son traslaciones de todo el
cristal.

{{< /details >}}
