---
title: "Mecánica Cuántica II: examen final 2019-I"
layout: "exam"
exam: "Examen final"
semester: "2019-I"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1m6Mmo0WvuS7FGCQvuK7cNNTtKaKytqm2/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 26 de junio de 2019, titulado «Segundo Examen».

## Problema 1

El hamiltoniano de la radiación electromagnética está dado por

$$
H=\int d\vec r\left[\frac{1}{2\mu_0}(\nabla\times\vec A)^2+\frac{\epsilon_0}{2}\left(\frac{\partial\vec A}{\partial t}\right)^2\right]
$$

y el potencial vectorial está dado por

$$
\vec A(\vec r,t)=\sum_{\vec k,\lambda}\left(c_{\vec k,\lambda}\hat\varepsilon(\vec k,\lambda)\frac{e^{i(\vec k\cdot\vec r-\omega t)}}{\sqrt V}+c^\ast_{\vec k,\lambda}\hat\varepsilon(\vec k,\lambda)\frac{e^{-i(\vec k\cdot\vec r-\omega t)}}{\sqrt V}\right)
$$

Determine el término $\frac{1}{2\mu_0}(\nabla\times\vec A)^2$.

{{< details "Solución" >}}

Se define la amplitud de cada modo

$$
u_{\vec k,\lambda}=\frac{c_{\vec k,\lambda}}{\sqrt V}\,e^{i(\vec k\cdot\vec r-\omega t)}
$$

El rotacional de una onda plana es $\nabla\times(\hat\varepsilon e^{i\vec
k\cdot\vec r})=i(\vec k\times\hat\varepsilon)e^{i\vec k\cdot\vec r}$. Por tanto,

$$
\nabla\times\vec A=i\sum_{\vec k,\lambda}\left[\vec k\times\hat\varepsilon(\vec k,\lambda)\right]\left(u_{\vec k,\lambda}-u^\ast_{\vec k,\lambda}\right)
$$

El término pedido es el producto de dos de estas sumas:

$$
\frac{1}{2\mu_0}(\nabla\times\vec A)^2=-\frac{1}{2\mu_0}\sum_{\vec k,\lambda}\sum_{\vec k',\lambda'}\left[\vec k\times\hat\varepsilon\right]\cdot\left[\vec k'\times\hat\varepsilon'\right]\left(u-u^\ast\right)\left(u'-u'^\ast\right)
$$

**Integral sobre el volumen.** En $H$ este término aparece integrado. Por la
ortogonalidad de las ondas planas en $V$ sólo quedan $\vec k'=\vec k$ y $\vec
k'=-\vec k$. Para $\vec k'=\vec k$ se usa

$$
\left[\vec k\times\hat\varepsilon(\vec k,\lambda)\right]\cdot\left[\vec k\times\hat\varepsilon(\vec k,\lambda')\right]=k^2\delta_{\lambda\lambda'}
$$

porque $\vec k\cdot\hat\varepsilon=0$. Con
$\hat\varepsilon'=\hat\varepsilon(-\vec k,\lambda')$ resulta

$$
\int d\vec r\,\frac{(\nabla\times\vec A)^2}{2\mu_0}=\sum_{\vec k,\lambda}\frac{k^2}{2\mu_0}\left(c_{\vec k,\lambda}c^\ast_{\vec k,\lambda}+c^\ast_{\vec k,\lambda}c_{\vec k,\lambda}\right)+\sum_{\vec k,\lambda,\lambda'}\frac{k^2}{2\mu_0}\,\hat\varepsilon\cdot\hat\varepsilon'\left(c_{\vec k,\lambda}c_{-\vec k,\lambda'}e^{-2i\omega t}+\text{c.c.}\right)
$$

La segunda suma oscila con $2\omega$. El término eléctrico produce la misma suma
con signo contrario, porque $\epsilon_0\omega^2=k^2/\mu_0$. En el hamiltoniano
total se cancelan, y queda

$$
H=\sum_{\vec k,\lambda}\epsilon_0\omega^2\left(c_{\vec k,\lambda}c^\ast_{\vec k,\lambda}+c^\ast_{\vec k,\lambda}c_{\vec k,\lambda}\right)
$$

{{< /details >}}

## Problema 2

Se tienen cuatro átomos de H que forman un cuadrado, de modo que la matriz de
interacción está dada por

$$
\hat H=\begin{pmatrix}E_1&t&0&t\\ t&E_1&t&0\\ 0&t&E_1&t\\ t&0&t&E_1\end{pmatrix}
$$

donde $E_1$ es la energía del estado fundamental y $t=-1{,}5\ \text{eV}$ es la
energía de acoplamiento.

- (a) Calcule los autovalores de energía de la molécula.
- (b) Calcule los autovectores de energía de la molécula.
- (c) Calcule las autofunciones de energía considerando que

$$
\langle r|E_1\rangle=2\sqrt{\frac{1}{4\pi}}\left(\frac{1}{a_0}\right)^{3/2}e^{-r/a_0}
$$

{{< details "Solución" >}}

**(a) Autovalores.** El cuadrado es una cadena cerrada de cuatro sitios. Los
autovectores son ondas $c_j\propto e^{ikj}$ con $k=0,\ \pm\pi/2,\ \pi$, y los
autovalores son $E=E_1+2t\cos k$. Con $E_1=-13{,}6\ \text{eV}$:

$$
\begin{aligned}E_a&=E_1+2t=-16{,}6\ \text{eV}\\ E_b&=E_c=E_1=-13{,}6\ \text{eV}\\ E_d&=E_1-2t=-10{,}6\ \text{eV}\end{aligned}
$$

**(b) Autovectores.** En el nivel doble se eligen combinaciones reales:

$$
|a\rangle=\frac12\begin{pmatrix}1\\1\\1\\1\end{pmatrix},\quad|b\rangle=\frac{1}{\sqrt2}\begin{pmatrix}1\\0\\-1\\0\end{pmatrix},\quad|c\rangle=\frac{1}{\sqrt2}\begin{pmatrix}0\\1\\0\\-1\end{pmatrix},\quad|d\rangle=\frac12\begin{pmatrix}1\\-1\\1\\-1\end{pmatrix}
$$

**(c) Autofunciones.** Sea $\vec R_j$ la posición del átomo $j$ y

$$
\phi_j(\vec r)=\frac{1}{\sqrt{\pi a_0^3}}\,e^{-|\vec r-\vec R_j|/a_0}
$$

el orbital $1s$ centrado en él. Entonces

$$
\begin{aligned}\psi_a&=\frac12(\phi_1+\phi_2+\phi_3+\phi_4)\\ \psi_b&=\frac{1}{\sqrt2}(\phi_1-\phi_3)\\ \psi_c&=\frac{1}{\sqrt2}(\phi_2-\phi_4)\\ \psi_d&=\frac12(\phi_1-\phi_2+\phi_3-\phi_4)\end{aligned}
$$

Las normas suponen que orbitales de átomos distintos son ortogonales, como en la
matriz dada. El estado de menor energía, $\psi_a$, no cambia de signo entre
átomos.

{{< /details >}}

## Problema 3

Use la aproximación de Born para determinar la sección eficaz diferencial para
un potencial

$$
V=\frac{C}{r^2},\qquad C=\text{constante}
$$

{{< details "Solución" >}}

La amplitud de Born de primer orden para un potencial central es

$$
f^{(1)}(\theta)=-\frac{2m}{\hbar^2q}\int_0^\infty r\,V(r)\operatorname{sen}(qr)\,dr,\qquad q=2k\operatorname{sen}\frac\theta2
$$

Con $V=C/r^2$ aparece una integral conocida,
$\int_0^\infty\frac{\operatorname{sen} x}{x}dx=\frac\pi2$:

$$
f^{(1)}(\theta)=-\frac{2mC}{\hbar^2q}\int_0^\infty\frac{\operatorname{sen}(qr)}{r}\,dr=-\frac{\pi mC}{\hbar^2q}
$$

La sección eficaz diferencial es

$$
\frac{d\sigma}{d\Omega}=|f^{(1)}|^2=\frac{\pi^2m^2C^2}{\hbar^4q^2}=\frac{\pi^2m^2C^2}{4\hbar^4k^2\operatorname{sen}^2(\theta/2)}
$$

{{< /details >}}

## Problema 4

Se observa un ensemble de bosones de espín 1, sobre el cual se aplica un equipo
Stern-Gerlach en la dirección $z$. Determine el valor esperado de $S_+$, $S_-$,
$S_x$ y $S_y$.

{{< details "Solución" >}}

El equipo Stern-Gerlach separa el ensemble en tres haces, cada uno en un
autoestado $|1,m\rangle$ de $\hat S_z$ con $m=1,0,-1$. Si $p_m$ es la fracción
de partículas en cada haz, la matriz de densidad es diagonal:

$$
\rho=\sum_mp_m|1,m\rangle\langle1,m|=\begin{pmatrix}p_1&0&0\\0&p_0&0\\0&0&p_{-1}\end{pmatrix}
$$

Los operadores escalera cambian $m$ en una unidad:

$$
\hat S_\pm|1,m\rangle=\hbar\sqrt{2-m(m\pm1)}\,|1,m\pm1\rangle
$$

Sus elementos diagonales son nulos, y por eso

$$
\langle\hat S_\pm\rangle=\operatorname{tr}(\rho\hat S_\pm)=\sum_mp_m\langle1,m|\hat S_\pm|1,m\rangle=0
$$

Las otras dos componentes son combinaciones de $\hat S_\pm$:

$$
\langle\hat S_x\rangle=\frac12\langle\hat S_++\hat S_-\rangle=0,\qquad\langle\hat S_y\rangle=\frac{1}{2i}\langle\hat S_+-\hat S_-\rangle=0
$$

Los cuatro valores esperados son cero, tanto en un solo haz como en el conjunto
de los tres. Sólo $\langle\hat S_z\rangle=\hbar(p_1-p_{-1})$ puede ser distinto
de cero.

{{< /details >}}
