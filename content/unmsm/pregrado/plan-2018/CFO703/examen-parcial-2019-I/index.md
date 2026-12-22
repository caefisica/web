---
title: "Mecánica Cuántica II: examen parcial 2019-I"
layout: "exam"
exam: "Examen parcial"
semester: "2019-I"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1FnfrGT2NK_iNUqckdOkXWDGfjgdXX9DO/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 15 de mayo de 2019. El examen incluye un formulario, que no se
reproduce aquí.

## Problema 1

Un grupo de electrones está confinado en pozos de potencial infinitos y
simétricos de longitud $L$, distribuidos en el eje $x$. Los pozos están inmersos
en un campo eléctrico $\vec E=(\mathcal E_0,0,0)$. Determine la amplitud de
probabilidad de transición entre los autoestados $n=1$ y $n=2$ cuando la energía
de acoplamiento está dada por

$$
\hat H_1=-e\hat x\,\mathcal E_0\exp\left[-\frac t\tau\right]
$$

{{< details "Solución" >}}

Se supone que la perturbación empieza en $t=0$ con el electrón en $n=1$. A
primer orden,

$$
c_2^{(1)}(t)=-\frac i\hbar\int_0^te^{i\omega_{21}t'}\langle2|\hat H_1|1\rangle\,dt'
$$

**Elemento de matriz.** En el pozo simétrico, $-L/2\lt x\lt L/2$,

$$
\varphi_1=\sqrt{\frac2L}\cos\frac{\pi x}{L},\qquad\varphi_2=\sqrt{\frac2L}\operatorname{sen}\frac{2\pi x}{L}
$$

$$
\langle2|\hat x|1\rangle=\frac2L\int_{-L/2}^{L/2}x\operatorname{sen}\frac{2\pi x}{L}\cos\frac{\pi x}{L}\,dx=\frac{16L}{9\pi^2}
$$

**Frecuencia.** De $E_n=n^2\pi^2\hbar^2/2mL^2$,

$$
\omega_{21}=\frac{E_2-E_1}{\hbar}=\frac{3\pi^2\hbar}{2mL^2}
$$

**Amplitud.** La integral en el tiempo es la de una exponencial:

$$
c_2^{(1)}(t)=\frac{ie\mathcal E_0}{\hbar}\,\frac{16L}{9\pi^2}\,\frac{1-e^{i\omega_{21}t-t/\tau}}{\dfrac1\tau-i\omega_{21}}
$$

Para $t\gg\tau$ la exponencial desaparece, y la probabilidad de transición
tiende a

$$
P_{1\to2}=\left|c_2^{(1)}(\infty)\right|^2=\frac{256\,e^2\mathcal E_0^2L^2}{81\pi^4\hbar^2}\,\frac{\tau^2}{1+\omega_{21}^2\tau^2}
$$

{{< /details >}}

## Problema 2

La molécula de amoniaco $\text{NH}_3$ se puede describir como dos pozos
acoplados con una energía $-A$, donde cada pozo tiene un autoestado de energía
$E_0$. Los autoestados y autoenergías del sistema acoplado son

$$
|I^{(0)}\rangle=\frac{1}{\sqrt2}(|1\rangle+|2\rangle),\qquad E_I^{(0)}=E_0-A
$$

$$
|II^{(0)}\rangle=\frac{1}{\sqrt2}(|1\rangle-|2\rangle),\qquad E_{II}^{(0)}=E_0+A
$$

En presencia de un campo eléctrico, la perturbación es

$$
\hat H_1=\begin{pmatrix}0&e\hat z|\vec E|\\ e\hat z|\vec E|&0\end{pmatrix}
$$

Determine las autoenergías y los autoestados de primer y segundo orden si,
aproximadamente,

$$
\langle z|I^{(0)}\rangle=\frac{1}{\sqrt L}\left|\cos\left(\frac{\pi z}{L}+\frac\pi2\right)\right|,\qquad\langle z|II^{(0)}\rangle=\frac{1}{\sqrt L}\operatorname{sen}\left(\frac{\pi z}{L}\right)
$$

Los dos pozos van de $-L$ a $+L$, con una barrera muy delgada de ancho $w$,
despreciable en primera aproximación.

{{< details "Solución" >}}

**Elemento de matriz.** Como $|\cos(\pi z/L+\pi/2)|=|\operatorname{sen}(\pi
z/L)|$, el integrando es par:

$$
\langle I^{(0)}|\hat z|II^{(0)}\rangle=\frac2L\int_0^Lz\operatorname{sen}^2\left(\frac{\pi z}{L}\right)dz=\frac L2
$$

Los elementos diagonales $\langle I^{(0)}|\hat z|I^{(0)}\rangle$ y $\langle
II^{(0)}|\hat z|II^{(0)}\rangle$ son nulos por paridad. Se define $W=e|\vec
E|L/2$.

**Primer orden.** Las autoenergías no cambian: $E_I^{(1)}=E_{II}^{(1)}=0$. Con
$E_I^{(0)}-E_{II}^{(0)}=-2A$, los autoestados se corrigen en

$$
|I^{(1)}\rangle=-\frac{W}{2A}|II^{(0)}\rangle,\qquad|II^{(1)}\rangle=\frac{W}{2A}|I^{(0)}\rangle
$$

**Segundo orden.** Las autoenergías son

$$
E_I^{(2)}=-\frac{W^2}{2A}=-\frac{e^2|\vec E|^2L^2}{8A},\qquad E_{II}^{(2)}=\frac{e^2|\vec E|^2L^2}{8A}
$$

En los autoestados, la corrección de segundo orden sobre el otro estado se anula
porque los elementos diagonales son nulos. Sólo queda la corrección que conserva
la norma:

$$
|I^{(2)}\rangle=-\frac{W^2}{8A^2}|I^{(0)}\rangle,\qquad|II^{(2)}\rangle=-\frac{W^2}{8A^2}|II^{(0)}\rangle
$$

**Comprobación.** El problema de dos niveles tiene solución exacta,
$E=E_0\mp\sqrt{A^2+W^2}$. Al desarrollar la raíz para $W\ll A$ se obtiene
$E_0\mp(A+W^2/2A)$, que coincide con lo anterior.

{{< /details >}}

## Problema 3

Un muón se encuentra en el campo eléctrico de un protón en el estado

$$
|\alpha\rangle=\frac35|3,0,0\rangle+\frac{4i}{5}|2,1,1\rangle
$$

Determine $\langle\hat H\rangle$, $\langle\hat L^2\rangle$ y $\langle\hat
L_z\rangle$.

{{< details "Solución" >}}

Las probabilidades son $P(3,0,0)=\frac{9}{25}$ y $P(2,1,1)=\frac{16}{25}$.

**Energía.** El sistema es hidrogenoide, con la masa reducida del muón y el
protón. Con $m_\mu=105{,}66\ \text{MeV}/c^2$ y $m_p=938{,}27\ \text{MeV}/c^2$,
la masa reducida es $\mu=185{,}8\,m_e$. Luego

$$
E_n=-\frac{13{,}606\ \text{eV}}{n^2}\,\frac{\mu}{m_e}=-\frac{2528\ \text{eV}}{n^2}
$$

$$
\langle\hat H\rangle=\frac{9}{25}\,\frac{E_1}{9}+\frac{16}{25}\,\frac{E_1}{4}=\frac{E_1}{5}\approx-506\ \text{eV}
$$

**Momento angular.** El estado $|3,0,0\rangle$ no aporta:

$$
\langle\hat L^2\rangle=\frac{16}{25}\cdot2\hbar^2=\frac{32}{25}\hbar^2,\qquad\langle\hat L_z\rangle=\frac{16}{25}\hbar
$$

{{< /details >}}

## Problema 4

Las partículas de dos niveles de energía, en un pozo de barreras finitas, se
pueden describir con las autofunciones de un pozo simétrico infinito

$$
\langle z|E_1\rangle=\sqrt{\frac2L}\cos\left(\frac{\pi z}{L}\right),\qquad\langle z|E_2\rangle=\sqrt{\frac2L}\operatorname{sen}\left(\frac{2\pi z}{L}\right)
$$

Las partículas tienen carga $e$ y adquieren un momento dipolar al acoplarse los
estados $n=1$ y $n=2$ mediante el campo sinusoidal de la radiación. La razón de
transición de esta interacción dipolar es

$$
R=\frac{2\pi}{\hbar}e^2\mathcal E_0^2|\langle E_2|\hat z|E_1\rangle|^2g(\hbar\omega)
$$

donde $g$ es la densidad de fotones. Determine $R$.

{{< details "Solución" >}}

El pozo va de $-L/2$ a $L/2$. Con $2\operatorname{sen} a\cos
b=\operatorname{sen}(a+b)+\operatorname{sen}(a-b)$,

$$
\langle E_2|\hat z|E_1\rangle=\frac1L\int_{-L/2}^{L/2}z\left[\operatorname{sen}\frac{3\pi z}{L}+\operatorname{sen}\frac{\pi z}{L}\right]dz
$$

Las integrales son

$$
\int_{-L/2}^{L/2}z\operatorname{sen}\frac{\pi z}{L}\,dz=\frac{2L^2}{\pi^2},\qquad\int_{-L/2}^{L/2}z\operatorname{sen}\frac{3\pi z}{L}\,dz=-\frac{2L^2}{9\pi^2}
$$

Entonces

$$
\langle E_2|\hat z|E_1\rangle=\frac{2L}{\pi^2}\left(1-\frac19\right)=\frac{16L}{9\pi^2}\approx0{,}18L
$$

$$
R=\frac{2\pi}{\hbar}\,\frac{256\,e^2\mathcal E_0^2L^2}{81\pi^4}\,g(\hbar\omega)=\frac{512\,e^2\mathcal E_0^2L^2}{81\pi^3\hbar}\,g(\hbar\omega)
$$

La transición se produce cuando $\hbar\omega=E_2-E_1$.

{{< /details >}}
