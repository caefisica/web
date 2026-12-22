---
title: "Mecánica Cuántica II: examen parcial 2023-II"
layout: "exam"
exam: "Examen parcial"
semester: "2023-II"
author: "pablo-rivera"
date: 2026-12-22
draft: false
math: true
---

Examen del 4 de octubre de 2023, de 16:00 a 19:00.

## Problema 1

Demuestre que

$$
\hat L^2=\hat{\vec r}\times\hat{\vec p}\cdot\hat{\vec r}\times\hat{\vec p}=\hat r^2\hat p^2-(\hat{\vec r}\cdot\hat{\vec p})^2+i\hbar(\hat{\vec r}\cdot\hat{\vec p})
$$

{{< details "Solución" >}}

Se usa el conmutador $[\hat x_j,\hat p_k]=i\hbar\delta_{jk}$ y se suma sobre
índices repetidos. Con $\hat L_i=\epsilon_{ijk}\hat x_j\hat p_k$ y la identidad
$\epsilon_{ijk}\epsilon_{ilm}=\delta_{jl}\delta_{km}-\delta_{jm}\delta_{kl}$,

$$
\hat L^2=\hat x_j\hat p_k\hat x_j\hat p_k-\hat x_j\hat p_k\hat x_k\hat p_j
$$

En el primer término se pasa $\hat p_k$ a la derecha de $\hat x_j$:

$$
\hat x_j\hat p_k\hat x_j\hat p_k=\hat x_j(\hat x_j\hat p_k-i\hbar\delta_{jk})\hat p_k=\hat r^2\hat p^2-i\hbar\,\hat{\vec r}\cdot\hat{\vec p}
$$

En el segundo, como $\delta_{kk}=3$, se tiene $\hat p_k\hat x_k=\hat x_k\hat
p_k-3i\hbar$. Luego

$$
\hat x_j\hat p_k\hat x_k\hat p_j=\hat x_k\hat x_j\hat p_k\hat p_j-3i\hbar\,\hat{\vec r}\cdot\hat{\vec p}
$$

Con $\hat x_j\hat p_k=\hat p_k\hat x_j+i\hbar\delta_{jk}$ resulta

$$
\hat x_k\hat x_j\hat p_k\hat p_j=\hat x_k\hat p_k\hat x_j\hat p_j+i\hbar\,\hat x_k\hat p_k=(\hat{\vec r}\cdot\hat{\vec p})^2+i\hbar\,\hat{\vec r}\cdot\hat{\vec p}
$$

El segundo término vale entonces $(\hat{\vec r}\cdot\hat{\vec
p})^2-2i\hbar\,\hat{\vec r}\cdot\hat{\vec p}$. Al restar,

$$
\hat L^2=\hat r^2\hat p^2-i\hbar\,\hat{\vec r}\cdot\hat{\vec p}-(\hat{\vec r}\cdot\hat{\vec p})^2+2i\hbar\,\hat{\vec r}\cdot\hat{\vec p}=\hat r^2\hat p^2-(\hat{\vec r}\cdot\hat{\vec p})^2+i\hbar\,\hat{\vec r}\cdot\hat{\vec p}
$$

{{< /details >}}

## Problema 2

Una autofunción de energía del átomo hidrogenoide es

$$
\varphi_{3,0,0}(r,\theta,\phi)=2\sqrt{\frac{1}{4\pi}}\left(\frac{Z}{3a_0}\right)^{3/2}\left[1-\frac23\frac{Zr}{a_0}+\frac{2}{27}\left(\frac{Zr}{a_0}\right)^2\right]\exp\left[-\frac{Zr}{3a_0}\right]
$$

Determine la autofunción en el espacio de momento, dada por

$$
\varphi(p,\theta_p,\phi_p)=\frac{1}{(2\pi\hbar)^{3/2}}\int d\vec r\,e^{-i\vec p\cdot\vec r}\varphi(r,\theta,\phi)
$$

**Nota:** el exponente debe ser $-i\vec p\cdot\vec r/\hbar$. La solución usa esa
forma.

{{< details "Solución" >}}

La función sólo depende de $r$. La integral angular da

$$
\varphi(p)=\frac{1}{(2\pi\hbar)^{3/2}}\,\frac{4\pi\hbar}{p}\int_0^\infty r\operatorname{sen}\left(\frac{pr}{\hbar}\right)\varphi_{3,0,0}(r)\,dr
$$

Se definen $p_0=\dfrac{Z\hbar}{3a_0}$, $\rho=\dfrac{Zr}{3a_0}$ y
$q=\dfrac{p}{p_0}$. Entonces $pr/\hbar=q\rho$ y

$$
\varphi_{3,0,0}=\frac{1}{\sqrt\pi}\left(\frac{p_0}{\hbar}\right)^{3/2}\left(1-2\rho+\frac23\rho^2\right)e^{-\rho}
$$

Las integrales salen de $\int_0^\infty\rho^n e^{-\rho}\operatorname{sen}
q\rho\,d\rho=\dfrac{n!\,\operatorname{Im}(1+iq)^{n+1}}{(1+q^2)^{n+1}}$:

$$
\int_0^\infty\rho\,e^{-\rho}\operatorname{sen} q\rho\,d\rho=\frac{2q}{(1+q^2)^2}
$$

$$
\int_0^\infty\rho^2e^{-\rho}\operatorname{sen} q\rho\,d\rho=\frac{2q(3-q^2)}{(1+q^2)^3}
$$

$$
\int_0^\infty\rho^3e^{-\rho}\operatorname{sen} q\rho\,d\rho=\frac{24q(1-q^2)}{(1+q^2)^4}
$$

La combinación con los coeficientes $1$, $-2$ y $\frac23$ es

$$
\frac{2q\left[(1+q^2)^2-2(3-q^2)(1+q^2)+8(1-q^2)\right]}{(1+q^2)^4}=\frac{2q\,(3-10q^2+3q^4)}{(1+q^2)^4}
$$

Al reunir los factores,

$$
\varphi_{3,0,0}(p)=\frac{2\sqrt2}{\pi}\,p_0^{5/2}\,\frac{3p_0^4-10p_0^2p^2+3p^4}{(p^2+p_0^2)^4},\qquad p_0=\frac{Z\hbar}{3a_0}
$$

La función no depende de $\theta_p$ ni de $\phi_p$, como corresponde a $l=0$, y
está normalizada: $\int_0^\infty4\pi p^2|\varphi(p)|^2dp=1$. Tiene dos nodos, en
$p=p_0/\sqrt3$ y en $p=\sqrt3\,p_0$.

{{< /details >}}

## Problema 3

El hamiltoniano de un oscilador armónico cuántico está dado por

$$
\hat H_0=\frac{\hat p^2}{2m}+\frac12m\omega^2\hat x^2
$$

Determine la corrección a los autovalores de energía de segundo orden para un
hamiltoniano perturbante dado por

$$
\hat H_1=\beta\hat x+\gamma\hat x^3
$$

{{< details "Solución" >}}

Se escribe $\hat x=s(\hat a+\hat a^\dagger)$ con $s=\sqrt{\hbar/2m\omega}$. Los
elementos de matriz no nulos de $\hat x$ y $\hat x^3$ son

$$
\begin{aligned}\langle n+1|\hat x|n\rangle&=s\sqrt{n+1}\\ \langle n-1|\hat x|n\rangle&=s\sqrt n\\ \langle n+1|\hat x^3|n\rangle&=3s^3(n+1)^{3/2}\\ \langle n-1|\hat x^3|n\rangle&=3s^3n^{3/2}\\ \langle n+3|\hat x^3|n\rangle&=s^3\sqrt{(n+1)(n+2)(n+3)}\\ \langle n-3|\hat x^3|n\rangle&=s^3\sqrt{n(n-1)(n-2)}\end{aligned}
$$

La corrección de primer orden es nula. La de segundo orden es

$$
E_n^{(2)}=\sum_{k\neq n}\frac{|\langle k|\hat H_1|n\rangle|^2}{(n-k)\hbar\omega}
$$

Los estados $k=n\pm1$ aportan

$$
\frac{1}{\hbar\omega}\left\{n\left[\beta s+3\gamma s^3n\right]^2-(n+1)\left[\beta s+3\gamma s^3(n+1)\right]^2\right\}
$$

Los estados $k=n\pm3$ aportan

$$
\frac{\gamma^2s^6}{3\hbar\omega}\left[n(n-1)(n-2)-(n+1)(n+2)(n+3)\right]=-\frac{\gamma^2s^6}{\hbar\omega}(3n^2+3n+2)
$$

La suma es

$$
E_n^{(2)}=-\frac{1}{\hbar\omega}\left[\beta^2s^2+6\beta\gamma s^4(2n+1)+\gamma^2s^6(30n^2+30n+11)\right]
$$

En términos de los datos,

$$
E_n^{(2)}=-\frac{\beta^2}{2m\omega^2}-\frac{3\beta\gamma\hbar}{2m^2\omega^3}(2n+1)-\frac{\gamma^2\hbar^2}{8m^3\omega^4}(30n^2+30n+11)
$$

El primer término es exacto: con $\gamma=0$ la perturbación sólo desplaza el
centro del oscilador.

{{< /details >}}

## Problema 4

Una partícula de masa $m$ se mueve en tres dimensiones bajo la acción de un
potencial central $V(r)=C/r$, donde $C$ es una constante real. Sus autovalores
de energía $E_n$ dependen sólo de $n=1,2,\ldots$ y sus autofunciones son
$\varphi_{nlm}=R_{nl}Y_{lm}$. En $t=0$ el estado de la partícula es

$$
\langle r,\theta,\phi|\alpha(0)\rangle=\Psi=\frac{1}{\sqrt2}R_{21}Y_{1,-1}+\frac12R_{21}Y_{1,0}+\frac12R_{21}Y_{1,1}
$$

Analice las siguientes afirmaciones y determine cuáles son correctas:

- I. La probabilidad $P_2$ de encontrar el valor $E_2$ de la energía en $t=0$ es
  $1/2$.
- II. La probabilidad $P_{-1}$ de encontrar el valor $-\hbar$ en una medición de
  $L_z$ es $1/2$.
- III. Si en $t=0$ se encontró el valor $2\hbar^2$ en una medición de $L^2$, el
  estado inmediatamente después de la medición sería $\Psi(\vec
  r)=\frac{1}{\sqrt2}R_{21}Y_{1,-1}+\frac{1}{\sqrt2}R_{21}Y_{1,1}$.

{{< details "Solución" >}}

El estado está normalizado: $\frac12+\frac14+\frac14=1$.

- **I es falsa.** Los tres términos tienen $n=2$. Una medición de la energía da
  $E_2$ con certeza, así que $P_2=1$.
- **II es verdadera.** El único término con $m=-1$ tiene coeficiente $1/\sqrt2$,
  y $P_{-1}=\frac12$.
- **III es falsa.** Los tres términos tienen $l=1$, con $L^2=2\hbar^2$. La
  medición proyecta sobre el subespacio $l=1$, que ya contiene a todo el estado,
  y $\Psi$ no cambia. El término $Y_{1,0}$ no desaparece.

Sólo la afirmación II es correcta.

{{< /details >}}
