---
title: "Mecánica Cuántica I: examen final 2015-I"
layout: "exam"
exam: "Examen final"
semester: "2015-I"
date: 2026-12-22
draft: false
math: true
---

Examen final del profesor Mateo Márquez. En la copia hay dos preguntas con el
número 1. Aquí la segunda es el problema 2, y las siguientes se corren un
número.

## Problema 1

(5 puntos) Para el átomo de hidrógeno en su estado fundamental, calcule:

- (a) el valor esperado de la energía cinética;
- (b) el valor esperado de su energía potencial;
- (c) el valor más probable de la distancia radial del electrón;
- (d) la probabilidad de encontrar al electrón dentro de una esfera de radio
  $r=a_0$;
- (e) la probabilidad de encontrar al electrón fuera de la esfera de radio
  $r=a_0$.

La función de onda del estado fundamental es

$$
\psi_{100}=\frac{1}{\sqrt{\pi a_0^3}}\,e^{-r/a_0}
$$

donde $a_0$ es el radio de Bohr.

{{< details "Solución" >}}

La densidad de probabilidad radial es

$$
P(r)=4\pi r^2|\psi_{100}|^2=\frac{4r^2}{a_0^3}\,e^{-2r/a_0}
$$

**(b) Energía potencial.** Conviene calcularla primero:

$$
\langle V\rangle=-\frac{e^2}{4\pi\epsilon_0}\int_0^\infty\frac{P(r)}{r}\,dr=-\frac{e^2}{4\pi\epsilon_0}\,\frac{4}{a_0^3}\,\frac{a_0^2}{4}=-\frac{e^2}{4\pi\epsilon_0a_0}\approx-27{,}2\ \text{eV}
$$

**(a) Energía cinética.** La energía total es
$E_1=-\dfrac{e^2}{8\pi\epsilon_0a_0}\approx-13{,}6\ \text{eV}$. Entonces

$$
\langle T\rangle=E_1-\langle V\rangle=\frac{e^2}{8\pi\epsilon_0a_0}\approx13{,}6\ \text{eV}
$$

Se cumple el teorema del virial, $2\langle T\rangle=-\langle V\rangle$.

**(c) Distancia más probable.** Es el máximo de $P(r)$:

$$
\frac{dP}{dr}=\frac{8r}{a_0^3}\left(1-\frac{r}{a_0}\right)e^{-2r/a_0}=0\quad\Longrightarrow\quad r=a_0
$$

**(d) Dentro de la esfera.** Con $u=2r/a_0$,

$$
P_{\text{dentro}}=\frac12\int_0^2u^2e^{-u}du=\left[1-e^{-u}\left(1+u+\frac{u^2}{2}\right)\right]_{u=2}=1-5e^{-2}\approx0{,}323
$$

**(e) Fuera de la esfera.** Es el complemento:

$$
P_{\text{fuera}}=5e^{-2}\approx0{,}677
$$

{{< /details >}}

## Problema 2

(4 puntos) Demuestre:

- (a) $[A,BC]=[A,B]C+B[A,C]$
- (b) $[A,[B,C]]+[B,[C,A]]+[C,[A,B]]=0$

{{< details "Solución" >}}

**(a) Producto.** Se desarrolla el lado derecho:

$$
[A,B]C+B[A,C]=ABC-BAC+BAC-BCA=ABC-BCA=[A,BC]
$$

**(b) Identidad de Jacobi.** Se desarrolla cada doble conmutador:

$$
\begin{aligned}{}[A,[B,C]]&=ABC-ACB-BCA+CBA\\{} [B,[C,A]]&=BCA-BAC-CAB+ACB\\{} [C,[A,B]]&=CAB-CBA-ABC+BAC\end{aligned}
$$

En la suma, cada uno de los seis productos aparece una vez con signo positivo y
otra con signo negativo. El resultado es cero.

{{< /details >}}

## Problema 3

(6 puntos) El estado de un átomo de hidrógeno en el instante $t=0$ viene dado
por la siguiente superposición de eigenfunciones de energía:

$$
\psi(\vec r,t=0)=\frac{2}{\sqrt{14}}\psi_{100}+\frac{3}{\sqrt{14}}\psi_{200}+\frac{1}{\sqrt{14}}\psi_{322}
$$

- (a) Halle la probabilidad de encontrar el sistema en el estado $(100)$,
  $(200)$, $(322)$ y en otro estado.
- (b) Halle el valor esperado de la energía.
- (c) Halle el valor esperado de los operadores $L^2$ y $L_z$.

**Nota:** en la copia no se distingue el signo del segundo término. Las
respuestas no dependen de él.

{{< details "Solución" >}}

**(a) Probabilidades.** Son los cuadrados de los coeficientes:

$$
P_{100}=\frac{4}{14}=\frac27,\qquad P_{200}=\frac{9}{14},\qquad P_{322}=\frac{1}{14}
$$

Suman $1$, así que la probabilidad de encontrarlo en otro estado es cero.

**(b) Energía.** Con $E_n=E_1/n^2$ y $E_1=-13{,}6\ \text{eV}$,

$$
\langle E\rangle=\frac{E_1}{14}\left(4+\frac94+\frac19\right)=\frac{229}{504}E_1\approx-6{,}18\ \text{eV}
$$

**(c) Momento angular.** Sólo aporta el estado $(322)$, con $l=2$ y $m=2$:

$$
\langle L^2\rangle=\frac{1}{14}\cdot6\hbar^2=\frac37\hbar^2,\qquad\langle L_z\rangle=\frac{1}{14}\cdot2\hbar=\frac{\hbar}{7}
$$

Las probabilidades y los valores esperados no cambian con el tiempo, porque los
tres operadores conmutan con el hamiltoniano.

{{< /details >}}

## Problema 4

(5 puntos) Halle los eigenvalores y los eigenvectores de los operadores cuyas
matrices son:

$$
\sigma_y=\begin{pmatrix}0&-i\\i&0\end{pmatrix},\qquad M=\begin{pmatrix}2&i\sqrt2\\-i\sqrt2&3\end{pmatrix}
$$

{{< details "Solución" >}}

**Matriz de Pauli.** La ecuación secular es $\lambda^2-1=0$, con $\lambda=\pm1$.
De la primera fila, $-iy=\lambda x$, o sea $y=i\lambda x$:

$$
|\lambda=1\rangle=\frac{1}{\sqrt2}\begin{pmatrix}1\\i\end{pmatrix},\qquad|\lambda=-1\rangle=\frac{1}{\sqrt2}\begin{pmatrix}1\\-i\end{pmatrix}
$$

**Matriz M.** La ecuación secular es

$$
(2-\lambda)(3-\lambda)-2=\lambda^2-5\lambda+4=0\quad\Longrightarrow\quad\lambda=1,\ 4
$$

Para $\lambda=1$, la primera fila da $x=-i\sqrt2\,y$. Para $\lambda=4$ da
$-2x+i\sqrt2\,y=0$, es decir, $y=-i\sqrt2\,x$. Al normalizar,

$$
|\lambda=1\rangle=\frac{1}{\sqrt3}\begin{pmatrix}-i\sqrt2\\1\end{pmatrix},\qquad|\lambda=4\rangle=\frac{1}{\sqrt3}\begin{pmatrix}1\\-i\sqrt2\end{pmatrix}
$$

Las dos matrices son hermitianas. Sus eigenvalores son reales y sus
eigenvectores son ortogonales.

{{< /details >}}
