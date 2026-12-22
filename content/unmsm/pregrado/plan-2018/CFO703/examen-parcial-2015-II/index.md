---
title: "Mecánica Cuántica II: examen parcial 2015-II"
layout: "exam"
exam: "Examen parcial"
semester: "2015-II"
author: "pablo-rivera"
date: 2026-12-22
draft: false
math: true
---

Examen del 30 de setiembre de 2015. El examen incluye un formulario, que no se
reproduce aquí.

## Problema 1

Para la determinación de las autofunciones de momento angular de los orbitales
$s$, $p$, $d$, etc. se usan los armónicos esféricos

$$
Y_{l,m}(\theta,\phi)=\sqrt{\frac{(2l+1)}{4\pi}\frac{(l-m)!}{(l+m)!}}\;e^{im\phi}P_l^m(\cos\theta)
$$

donde $P_l^m$ son los polinomios asociados de Legendre

$$
P_l^m(x)=(-1)^m\sqrt{(1-x^2)^m}\,\frac{d^m}{dx^m}P_l(x)
$$

y $P_l$ son los polinomios de Legendre

$$
P_l(x)=\frac{1}{2^ll!}\frac{d^l}{dx^l}(x^2-1)^l
$$

Determine todos los términos que corresponden al orbital $d$.

{{< details "Solución" >}}

El orbital $d$ tiene $l=2$ y $m=-2,-1,0,1,2$. El polinomio de Legendre es

$$
P_2(x)=\frac18\frac{d^2}{dx^2}(x^2-1)^2=\frac12(3x^2-1)
$$

Los polinomios asociados con $m\ge0$ son

$$
P_2^0=\frac12(3x^2-1),\qquad P_2^1=-3x\sqrt{1-x^2},\qquad P_2^2=3(1-x^2)
$$

Con $x=\cos\theta$ y los factores de normalización $\sqrt{\frac{5}{4\pi}}$,
$\sqrt{\frac{5}{24\pi}}$ y $\sqrt{\frac{5}{96\pi}}$ resulta

$$
\begin{aligned}Y_{2,0}&=\frac14\sqrt{\frac5\pi}\,(3\cos^2\theta-1)\\ Y_{2,1}&=-\frac12\sqrt{\frac{15}{2\pi}}\,\operatorname{sen}\theta\cos\theta\,e^{i\phi}\\ Y_{2,2}&=\frac14\sqrt{\frac{15}{2\pi}}\,\operatorname{sen}^2\theta\,e^{2i\phi}\end{aligned}
$$

Para $m$ negativo se usa $Y_{l,-m}=(-1)^mY^\ast_{l,m}$:

$$
\begin{aligned}Y_{2,-1}&=\frac12\sqrt{\frac{15}{2\pi}}\,\operatorname{sen}\theta\cos\theta\,e^{-i\phi}\\ Y_{2,-2}&=\frac14\sqrt{\frac{15}{2\pi}}\,\operatorname{sen}^2\theta\,e^{-2i\phi}\end{aligned}
$$

{{< /details >}}

## Problema 2

El hamiltoniano de un oscilador armónico cuántico está dado por

$$
\hat H_0=\frac{\hat p^2}{2m}+\frac12m\omega^2\hat x^2
$$

Determine la corrección a los autovalores de energía en segundo orden para un
hamiltoniano perturbante dado por

$$
\hat H_1=\gamma\hat x^3
$$

{{< details "Solución" >}}

Con $\hat x=s(\hat a+\hat a^\dagger)$ y $s=\sqrt{\hbar/2m\omega}$, los elementos
de matriz no nulos son

$$
\begin{aligned}\langle n+1|\hat x^3|n\rangle&=3s^3(n+1)^{3/2}\\ \langle n-1|\hat x^3|n\rangle&=3s^3n^{3/2}\\ \langle n+3|\hat x^3|n\rangle&=s^3\sqrt{(n+1)(n+2)(n+3)}\\ \langle n-3|\hat x^3|n\rangle&=s^3\sqrt{n(n-1)(n-2)}\end{aligned}
$$

Los denominadores $E_n^{(0)}-E_k^{(0)}$ valen $\mp\hbar\omega$ para $k=n\pm1$ y
$\mp3\hbar\omega$ para $k=n\pm3$. Entonces

$$
E_n^{(2)}=\frac{\gamma^2s^6}{\hbar\omega}\left[9n^3-9(n+1)^3+\frac{n(n-1)(n-2)-(n+1)(n+2)(n+3)}{3}\right]
$$

El corchete es $-(27n^2+27n+9)-(3n^2+3n+2)$, de modo que

$$
E_n^{(2)}=-\frac{\gamma^2\hbar^2}{8m^3\omega^4}\,(30n^2+30n+11)
$$

El
[problema 3 del examen parcial 2023-II](../examen-parcial-2023-ii/#problema-3)
añade un término lineal a esta perturbación.

{{< /details >}}

## Problema 3

Se tienen electrones en un pozo de potencial de longitud $L$ y de barreras
infinitas de la forma

$$
V(x)=\begin{cases}+\infty,&x\lt0\\ 0,&0\lt x\lt L\\ +\infty,&x\gt L\end{cases}
$$

Sobre el sistema actúa un potencial perturbante dado por

$$
H_1(x)=\begin{cases}0,&x\lt0\\ \sqrt{\dfrac{1}{3L}}\,\operatorname{sen}(\pi x/L),&0\lt x\lt L\\ 0,&x\gt L\end{cases}
$$

Calcule la corrección a los autovalores de energía en segundo orden del segundo
estado excitado, $n=3$.

{{< details "Solución" >}}

Se escribe $H_1=A_0\operatorname{sen}(\pi x/L)$ con $A_0=\sqrt{1/3L}$. Las
autofunciones son $\varphi_n=\sqrt{2/L}\operatorname{sen}(n\pi x/L)$ y
$E_n^{(0)}=n^2\varepsilon$, con $\varepsilon=\pi^2\hbar^2/2mL^2$.

**Elementos de matriz.** La integral del producto de tres senos es cero si $k-n$
es impar. Si $k-n$ es par,

$$
\langle k|H_1|n\rangle=-\frac{8A_0}{\pi}\,\frac{kn}{\left[(k-n)^2-1\right]\left[(k+n)^2-1\right]}
$$

Para $n=3$ sólo aportan los $k$ impares:

$$
\langle1|H_1|3\rangle=-\frac{8A_0}{15\pi},\qquad\langle5|H_1|3\rangle=-\frac{40A_0}{63\pi},\qquad\langle7|H_1|3\rangle=-\frac{56A_0}{495\pi}
$$

**Suma.** Con los denominadores $9-k^2$,

$$
E_3^{(2)}=\frac{A_0^2}{\varepsilon}\left[\frac18\left(\frac{8}{15\pi}\right)^2-\frac{1}{16}\left(\frac{40}{63\pi}\right)^2-\frac{1}{40}\left(\frac{56}{495\pi}\right)^2-\cdots\right]
$$

$$
E_3^{(2)}=\frac{A_0^2}{\varepsilon}\left(0{,}003603-0{,}002553-0{,}000032-\cdots\right)\approx1{,}014\times10^{-3}\,\frac{A_0^2}{\varepsilon}
$$

Con $A_0^2=1/3L$ y el valor de $\varepsilon$,

$$
E_3^{(2)}\approx3{,}38\times10^{-4}\,\frac{1}{L\varepsilon}\approx6{,}85\times10^{-5}\,\frac{mL}{\hbar^2}
$$

La corrección es positiva porque el estado $n=1$, que está por debajo, empuja al
nivel hacia arriba más de lo que lo bajan los estados superiores.

{{< /details >}}

## Problema 4

En la interacción espín-órbita, el valor esperado del hamiltoniano de
interacción está dado por

$$
E_{S-O}^{(1)}=\frac{Z^4\alpha^4m_ec^2}{2n^3l(l+\frac12)(l+1)}\begin{cases}l\ ;&j=l+\frac12\\[2ex] -(l+1)\ ;&j=l-\frac12\end{cases}
$$

donde $\alpha$ es la constante de estructura fina, $Z$ el número atómico, $m_e$
la masa del electrón y $c$ la velocidad de la luz. $n$, $l$ y $j$ son los
números cuánticos principal, de momento angular orbital y total,
respectivamente. Determine los autovalores de energía para los orbitales $d$ y
$f$ del hidrógeno.

{{< details "Solución" >}}

En el hidrógeno $Z=1$ y $\alpha^4m_ec^2=1{,}449\times10^{-3}\ \text{eV}$. La
energía sin perturbar es $E_n=-13{,}6\ \text{eV}/n^2$.

**Orbital $d$.** Tiene $l=2$, $l(l+\frac12)(l+1)=15$ y $n\ge3$:

$$
E_{S-O}^{(1)}=\frac{\alpha^4m_ec^2}{n^3}\begin{cases}\dfrac{1}{15}\ ;&j=\frac52\\[2ex] -\dfrac{1}{10}\ ;&j=\frac32\end{cases}
$$

**Orbital $f$.** Tiene $l=3$, $l(l+\frac12)(l+1)=42$ y $n\ge4$:

$$
E_{S-O}^{(1)}=\frac{\alpha^4m_ec^2}{n^3}\begin{cases}\dfrac{1}{28}\ ;&j=\frac72\\[2ex] -\dfrac{1}{21}\ ;&j=\frac52\end{cases}
$$

Los autovalores son $E=E_n+E_{S-O}^{(1)}$. Para los niveles más bajos:

| Nivel      | $E_n$ (eV) | $E_{S-O}^{(1)}$ (eV)   |
| ---------- | ---------- | ---------------------- |
| $3d_{5/2}$ | $-1{,}512$ | $3{,}58\times10^{-6}$  |
| $3d_{3/2}$ | $-1{,}512$ | $-5{,}37\times10^{-6}$ |
| $4f_{7/2}$ | $-0{,}850$ | $8{,}09\times10^{-7}$  |
| $4f_{5/2}$ | $-0{,}850$ | $-1{,}08\times10^{-6}$ |

En cada orbital, la suma de las correcciones multiplicadas por $2j+1$ es cero:
la interacción separa el nivel sin mover su promedio.

{{< /details >}}
