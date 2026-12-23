---
title: "Mecánica Cuántica I: examen parcial 2015-I"
layout: "exam"
exam: "Examen parcial"
semester: "2015-I"
date: 2026-12-22
draft: false
math: true
---

Examen parcial del profesor Mateo Márquez, titulado «Primer examen».

## Problema 1

(6 puntos) Un haz de neutrones de velocidad constante, masa $M$ y energía $E$
incide sobre una cadena de núcleos atómicos arreglados regularmente, como
muestra la figura. El diámetro de un núcleo es $d\ll\ell$ y el detector de
neutrones está situado como muestra la figura.

{{< svg src="neutrones.typ" alt="Un haz horizontal de neutrones llega a una columna vertical de cinco núcleos separados una distancia l. El detector está en una dirección que forma un ángulo theta con la del haz" >}}

- (a) El número de cuentas por segundo, como función de $E$, presenta una
  resonancia (conteo máximo) en $E=E_1$. Sabiendo que no hay otras resonancias
  para $E\lt E_1$, calcule $\ell$ para $\theta=30^\circ$ y
  $E_1=1{,}3\times10^{-20}\ \text{J}$.
- (b) ¿Alrededor de qué valor de $E$ debe comenzarse a tomar en cuenta el tamaño
  del núcleo?

{{< details "Solución" >}}

**(a) Separación de los núcleos.** Cada neutrón tiene una onda asociada de
longitud

$$
\lambda=\frac hp=\frac{h}{\sqrt{2ME}}
$$

El haz llega perpendicular a la cadena. La diferencia de camino entre las ondas
de dos núcleos vecinos es $\ell\operatorname{sen}\theta$, y hay un máximo cuando

$$
\ell\operatorname{sen}\theta=n\lambda,\qquad n=1,2,3,\ldots
$$

La energía crece con $n$, pues $E=n^2h^2/2M\ell^2\operatorname{sen}^2\theta$. El
primer máximo, $E_1$, corresponde a $n=1$. Con
$M=1{,}67\times10^{-27}\ \text{kg}$,

$$
\lambda_1=\frac{6{,}63\times10^{-34}}{\sqrt{2(1{,}67\times10^{-27})(1{,}3\times10^{-20})}}\ \text{m}\approx1{,}0\times10^{-10}\ \text{m}
$$

$$
\ell=\frac{\lambda_1}{\operatorname{sen}30^\circ}\approx2{,}0\times10^{-10}\ \text{m}=2\ \text{Å}
$$

**(b) Tamaño del núcleo.** El núcleo se comporta como un punto mientras
$\lambda\gg d$. Su tamaño importa cuando $\lambda$ es comparable con $d$:

$$
E\approx\frac{h^2}{2Md^2}=E_1\left(\frac{\ell\operatorname{sen}\theta}{d}\right)^2
$$

El enunciado no da $d$. Con un valor típico, $d\approx10^{-14}\ \text{m}$,

$$
E\approx1{,}3\times10^{-20}\left(\frac{10^{-10}}{10^{-14}}\right)^2\ \text{J}=1{,}3\times10^{-12}\ \text{J}\approx8\ \text{MeV}
$$

{{< /details >}}

## Problema 2

(6 puntos) Una partícula de masa $m$ se encuentra en el estado

$$
\psi(x,t)=Ae^{-a[(mx^2/\hbar)+it]}
$$

donde $A$ y $a$ son constantes reales positivas.

- (a) Halle $A$.
- (b) Calcule los valores esperados $\langle x\rangle$ y $\langle p\rangle$.

{{< details "Solución" >}}

**(a) Normalización.** El factor $e^{-iat}$ tiene módulo $1$. Con $b=2am/\hbar$,

$$
1=|A|^2\int_{-\infty}^{\infty}e^{-bx^2}dx=|A|^2\sqrt{\frac{\pi}{b}}=|A|^2\sqrt{\frac{\pi\hbar}{2am}}
$$

$$
A=\left(\frac{2am}{\pi\hbar}\right)^{1/4}
$$

**(b) Valores esperados.** La densidad $|\psi|^2$ es par, y el integrando de
$\langle x\rangle$ es impar:

$$
\langle x\rangle=\int_{-\infty}^{\infty}x|\psi|^2dx=0
$$

Para el momento, $\dfrac{\partial\psi}{\partial x}=-\dfrac{2amx}{\hbar}\psi$, y
de nuevo el integrando es impar:

$$
\langle p\rangle=\int_{-\infty}^{\infty}\psi^\ast\left(-i\hbar\frac{\partial\psi}{\partial x}\right)dx=2iam\int_{-\infty}^{\infty}x|\psi|^2dx=0
$$

El resultado concuerda con $\langle p\rangle=m\,d\langle x\rangle/dt$. El estado
es el fundamental de un oscilador armónico de frecuencia $\omega=2a$.

{{< /details >}}

## Problema 3

(8 puntos) Una partícula de masa $m$ se mueve dentro de un potencial cuadrado
infinito centrado en $x=0$. Si el estado inicial es

$$
\Psi(x,t=0)=A(a^2-x^2)
$$

donde $A$ es la constante de normalización,

- (a) calcule la probabilidad $P_n$ de obtener, en una medición, la energía
  $E_n$ en un instante $t$, para estados impares;
- (b) calcule $\langle E\rangle$.

{{< details "Solución" >}}

La función inicial se anula en $x=\pm a$, así que el pozo va de $-a$ a $a$.

**Normalización.**

$$
1=A^2\int_{-a}^{a}(a^2-x^2)^2dx=\frac{16a^5}{15}A^2\quad\Longrightarrow\quad A=\sqrt{\frac{15}{16a^5}}
$$

**Autofunciones.** El ancho del pozo es $2a$. Para $n$ impar,

$$
\varphi_n(x)=\frac{1}{\sqrt a}\cos\frac{n\pi x}{2a},\qquad E_n=\frac{n^2\pi^2\hbar^2}{8ma^2}
$$

Para $n$ par las autofunciones son senos. Su producto con $\Psi$ es impar y la
probabilidad es cero.

**(a) Probabilidades.** Con $k=n\pi/2a$ se tiene $\cos ka=0$ y
$\operatorname{sen} ka=\pm1$. Al integrar por partes,

$$
\int_{-a}^{a}(a^2-x^2)\cos kx\,dx=\frac{4\operatorname{sen} ka}{k^3}-\frac{4a\cos ka}{k^2}=\pm\frac{4}{k^3}
$$

$$
P_n=\left|\int_{-a}^{a}\varphi_n\Psi\,dx\right|^2=\frac{A^2}{a}\,\frac{16}{k^6}=\frac{960}{n^6\pi^6},\qquad n=1,3,5,\ldots
$$

En el instante $t$ cada coeficiente sólo adquiere la fase $e^{-iE_nt/\hbar}$, y
$P_n$ no cambia. El valor $P_1\approx0{,}9986$ muestra que el estado casi
coincide con el fundamental.

**(b) Energía media.** La función $\Psi$ se anula en los bordes, y

$$
\langle E\rangle=\frac{\hbar^2}{2m}\int_{-a}^{a}\left(\frac{d\Psi}{dx}\right)^2dx=\frac{\hbar^2}{2m}\,4A^2\int_{-a}^{a}x^2dx=\frac{5\hbar^2}{4ma^2}
$$

La suma de las probabilidades da lo mismo, porque
$\sum_{n\,\text{impar}}n^{-4}=\pi^4/96$:

$$
\langle E\rangle=\sum_{n\,\text{impar}}\frac{960}{n^6\pi^6}\,\frac{n^2\pi^2\hbar^2}{8ma^2}=\frac{120\hbar^2}{\pi^4ma^2}\cdot\frac{\pi^4}{96}=\frac{5\hbar^2}{4ma^2}
$$

Este valor supera en $1{,}3\,\%$ a $E_1=\pi^2\hbar^2/8ma^2$.

{{< /details >}}
