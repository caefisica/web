---
title: "Mecánica Cuántica II: examen final 2015-II"
layout: "exam"
exam: "Examen final"
semester: "2015-II"
author: "pablo-rivera"
date: 2026-12-22
draft: false
math: true
---

Examen del 2 de diciembre de 2015, titulado «Segundo Examen».

## Problema 1

Para describir un sistema de tres fermiones en tres autoestados de energía $b$,
$k$ y $m$ se usa el determinante de Slater

$$
|\alpha_{3;k,b,m}\rangle=\frac{1}{\sqrt{3!}}\begin{vmatrix}|1,b\rangle&|2,b\rangle&|3,b\rangle\\ |1,k\rangle&|2,k\rangle&|3,k\rangle\\ |1,m\rangle&|2,m\rangle&|3,m\rangle\end{vmatrix}
$$

- (a) Desarrolle explícitamente el vector de estado, considerando que
  $|1,b;2,k;3,m\rangle=|1,b\rangle\otimes|2,k\rangle\otimes|3,m\rangle$.
- (b) Verifique que $\langle\alpha_{3;k,b,m}|\alpha_{3;k,b,m}\rangle=1$.

{{< details "Solución" >}}

**(a) Desarrollo.** El determinante tiene seis términos, uno por permutación,
con el signo de la permutación:

$$
\begin{aligned}|\alpha_{3;k,b,m}\rangle=\frac{1}{\sqrt6}\big(&|1,b;2,k;3,m\rangle-|1,b;2,m;3,k\rangle\\ &-|1,k;2,b;3,m\rangle+|1,m;2,b;3,k\rangle\\ &+|1,k;2,m;3,b\rangle-|1,m;2,k;3,b\rangle\big)\end{aligned}
$$

**(b) Norma.** Los autoestados de una partícula son ortonormales. El producto
interno de dos términos es

$$
\langle1,b';2,k';3,m'|1,b;2,k;3,m\rangle=\delta_{b'b}\,\delta_{k'k}\,\delta_{m'm}
$$

Dos permutaciones distintas difieren por lo menos en el estado de dos
partículas, y su producto es cero. Cada término consigo mismo da $1$, sin
importar su signo. Quedan seis contribuciones iguales:

$$
\langle\alpha_{3;k,b,m}|\alpha_{3;k,b,m}\rangle=\frac16\,(1+1+1+1+1+1)=1
$$

{{< /details >}}

## Problema 2

Si los operadores fermiónicos cumplen $\{b_i,b_j^\dagger\}=\delta_{ij}$ y
$b_i|0\rangle=0$, demuestre que

$$
\begin{aligned}\langle0|b_mb_kb_a^\dagger b_b^\dagger b_db_cb_k^\dagger b_m^\dagger|0\rangle=\;&\delta_{ak}\delta_{bm}\delta_{ck}\delta_{dm}+\delta_{am}\delta_{bk}\delta_{cm}\delta_{dk}\\ &-\delta_{am}\delta_{bk}\delta_{ck}\delta_{dm}-\delta_{ak}\delta_{bm}\delta_{cm}\delta_{dk}\end{aligned}
$$

{{< details "Solución" >}}

**Lado derecho del producto.** Se mueve $b_c$ hacia la derecha hasta que actúe
sobre el vacío:

$$
b_cb_k^\dagger b_m^\dagger|0\rangle=(\delta_{ck}-b_k^\dagger b_c)b_m^\dagger|0\rangle=\delta_{ck}\,b_m^\dagger|0\rangle-\delta_{cm}\,b_k^\dagger|0\rangle
$$

Al aplicar $b_d$,

$$
b_db_cb_k^\dagger b_m^\dagger|0\rangle=(\delta_{ck}\delta_{dm}-\delta_{cm}\delta_{dk})\,|0\rangle
$$

**Lado izquierdo.** El mismo cálculo con los otros operadores da

$$
b_mb_kb_a^\dagger b_b^\dagger|0\rangle=(\delta_{ak}\delta_{bm}-\delta_{bk}\delta_{am})\,|0\rangle
$$

**Producto.** El primer resultado es un número por el vacío, así que los dos
factores se multiplican:

$$
\langle0|b_mb_kb_a^\dagger b_b^\dagger b_db_cb_k^\dagger b_m^\dagger|0\rangle=(\delta_{ak}\delta_{bm}-\delta_{am}\delta_{bk})(\delta_{ck}\delta_{dm}-\delta_{cm}\delta_{dk})
$$

Al desarrollar el producto se obtienen los cuatro términos del enunciado.

{{< /details >}}

## Problema 3

En la interacción de la radiación con la materia, con la aproximación dipolar y
la regla de oro de Fermi, la razón de transición está dada por

$$
R=\frac{2\omega^3\alpha}{c^2}\left|\int d\vec r\sum_{\vec k,\lambda}\varphi^\ast_{n_f,l_f,m_f}(\vec r)\,\hat\varepsilon(\vec k,\lambda)\cdot\hat{\vec r}\,\varphi_{n_i,l_i,m_i}(\vec r)\right|^2
$$

donde $\alpha=\dfrac{e^2}{4\pi\epsilon_0}\dfrac{1}{\hbar
c}\approx\dfrac{1}{137}$, $\omega$, $c$, $\hat\varepsilon$ y $\hat{\vec r}$ son
la constante de estructura fina, la frecuencia, la velocidad de la luz, la
dirección de polarización y el operador del vector de posición. Determine la
vida media del estado excitado $2p$ en la transición $2p\to1s$, considerando

$$
x=r\operatorname{sen}\theta\cos\phi,\qquad y=r\operatorname{sen}\theta\operatorname{sen}\phi
$$

$$
z=r\cos\theta=\sqrt{\frac{4\pi}{3}}\,rY_{1,0}
$$

$$
\;-\frac{x+iy}{\sqrt2}=\sqrt{\frac{4\pi}{3}}\,rY_{1,1},\qquad\frac{x-iy}{\sqrt2}=\sqrt{\frac{4\pi}{3}}\,rY_{1,-1}
$$

$$
\int_0^\infty dr\,r^2R^\ast_{10}\,r\,R_{21}=\sqrt{\frac32}\,\frac{2^8}{3^5}\,a_0
$$

{{< details "Solución" >}}

**Parte angular.** Se toma el estado inicial $m=0$. Los otros dos valores de $m$
dan el mismo resultado. Como $Y_{0,0}=1/\sqrt{4\pi}$, sólo $z$ aporta:

$$
\langle1s|\hat z|2p,0\rangle=\sqrt{\frac{4\pi}{3}}\,\frac{1}{\sqrt{4\pi}}\int_0^\infty r^3R^\ast_{10}R_{21}\,dr=\frac{1}{\sqrt3}\sqrt{\frac32}\,\frac{2^8}{3^5}\,a_0
$$

$$
|\langle1s|\hat{\vec r}|2p\rangle|^2=\frac{2^{15}}{3^{10}}\,a_0^2\approx0{,}555\,a_0^2
$$

**Polarización.** El fotón puede salir en cualquier dirección. Si $\theta$ es el
ángulo entre $\vec k$ y el dipolo, la suma sobre las dos polarizaciones es
$|\hat\varepsilon\cdot\vec r|^2\to|\vec r|^2\operatorname{sen}^2\theta$. Su
promedio sobre todas las direcciones es $\frac23|\vec r|^2$. La suma sobre $\vec
k$ y $\lambda$ del enunciado se interpreta de esta manera, y

$$
R=\frac{2\omega^3\alpha}{c^2}\cdot\frac23\,|\langle1s|\hat{\vec r}|2p\rangle|^2=\frac{4\alpha\omega^3}{3c^2}\,|\langle1s|\hat{\vec r}|2p\rangle|^2
$$

**Frecuencia.** Con $E_n=-\alpha^2m_ec^2/2n^2$,

$$
\hbar\omega=E_2-E_1=\frac38\alpha^2m_ec^2=10{,}2\ \text{eV}
$$

**Resultado.** Con $a_0=\hbar/\alpha m_ec$,

$$
R=\left(\frac23\right)^8\alpha^5\,\frac{m_ec^2}{\hbar}\approx6{,}27\times10^8\ \text{s}^{-1}
$$

$$
\tau=\frac1R\approx1{,}6\times10^{-9}\ \text{s}
$$

El nivel $2p$ del hidrógeno vive unos $1{,}6\ \text{ns}$.

{{< /details >}}

## Problema 4

En la dispersión en resonancia, $E=E_r$, la amplitud

$$
f_l(k)=\frac{a}{k\cot\delta_l-ik}
$$

se transforma en una función lorentziana, de modo que la sección eficaz es

$$
\sigma_l=\frac{4\pi}{k^2}(2l+1)\frac{(\Gamma/2)^2}{(E-E_r)^2+\Gamma^2/4}
$$

Demuestre esta fórmula, llamada de Breit-Wigner.

**Nota:** en la copia, el numerador de $f_l$ se lee como $a$. El
[problema 5](#problema-5) muestra que debe ser $1$, y ese valor usa la solución.

{{< details "Solución" >}}

En la resonancia el desfase vale $\delta_l(E_r)=\pi/2$ y $\cot\delta_l(E_r)=0$.
Cerca de $E_r$ se desarrolla la cotangente a primer orden:

$$
\cot\delta_l(E)\approx(E-E_r)\left.\frac{d\cot\delta_l}{dE}\right|_{E_r}=-\frac2\Gamma(E-E_r)
$$

Esta igualdad define el ancho $\Gamma$. Como
$\frac{d}{dE}\cot\delta_l=-\delta_l'/\operatorname{sen}^2\delta_l$, equivale a
$\Gamma=2/\delta_l'(E_r)$. Al reemplazar en la amplitud,

$$
f_l=\frac1k\,\frac{1}{\cot\delta_l-i}=-\frac1k\,\frac{\Gamma/2}{(E-E_r)+i\Gamma/2}
$$

$$
|f_l|^2=\frac{1}{k^2}\,\frac{(\Gamma/2)^2}{(E-E_r)^2+\Gamma^2/4}
$$

La amplitud total es $f(\theta)=\sum_l(2l+1)f_lP_l(\cos\theta)$. Al integrar
$|f|^2$ sobre los ángulos, con $\int
P_lP_{l'}\,d\Omega=\frac{4\pi}{2l+1}\delta_{ll'}$, cada onda parcial aporta
$\sigma_l=4\pi(2l+1)|f_l|^2$. Por tanto,

$$
\sigma_l=\frac{4\pi}{k^2}(2l+1)\frac{(\Gamma/2)^2}{(E-E_r)^2+\Gamma^2/4}
$$

La sección eficaz es máxima en $E=E_r$ y cae a la mitad en $E=E_r\pm\Gamma/2$:
$\Gamma$ es el ancho a media altura.

{{< /details >}}

## Problema 5

Demuestre que

$$
f_l=\frac{e^{2i\delta_l}-1}{2ik}=\frac{e^{i\delta_l}\operatorname{sen}\delta_l}{k}=\frac{1}{k\cot\delta_l-ik}
$$

{{< details "Solución" >}}

**Primera igualdad.** Se saca $e^{i\delta_l}$ como factor común:

$$
\frac{e^{2i\delta_l}-1}{2ik}=\frac{e^{i\delta_l}}{k}\,\frac{e^{i\delta_l}-e^{-i\delta_l}}{2i}=\frac{e^{i\delta_l}\operatorname{sen}\delta_l}{k}
$$

**Segunda igualdad.** Se pasa la exponencial al denominador:

$$
\frac{e^{i\delta_l}\operatorname{sen}\delta_l}{k}=\frac{\operatorname{sen}\delta_l}{k\,e^{-i\delta_l}}=\frac{\operatorname{sen}\delta_l}{k(\cos\delta_l-i\operatorname{sen}\delta_l)}
$$

Al dividir el numerador y el denominador entre $\operatorname{sen}\delta_l$,

$$
f_l=\frac{1}{k\cot\delta_l-ik}
$$

{{< /details >}}

## Problema 6

La amplitud de dispersión en la aproximación de Born de primer orden es

$$
f^{(1)}(\theta)=-\frac{2m}{\hbar^2}\,\frac1q\int_0^\infty r'dr'\operatorname{sen}(qr')\,V(r')
$$

Considere el potencial de Yukawa

$$
V(r')=\frac{V_0e^{-\mu r'}}{\mu r'}
$$

donde $V_0$ es independiente de $r'$ y $\mu$, y $q=|\vec k-\vec
k'|=2k\operatorname{sen}(\theta/2)$. Determine la sección eficaz de Rutherford,
con las aproximaciones $\mu\to0$ y $V_0/\mu\to ZZ'e^2$.

{{< details "Solución" >}}

Con el potencial de Yukawa el factor $r'$ se cancela:

$$
f^{(1)}(\theta)=-\frac{2mV_0}{\hbar^2\mu q}\int_0^\infty e^{-\mu r'}\operatorname{sen}(qr')\,dr'=-\frac{2mV_0}{\hbar^2\mu}\,\frac{1}{q^2+\mu^2}
$$

La sección eficaz diferencial es

$$
\frac{d\sigma}{d\Omega}=\left(\frac{2mV_0}{\hbar^2\mu}\right)^2\frac{1}{\left[4k^2\operatorname{sen}^2(\theta/2)+\mu^2\right]^2}
$$

En el límite $\mu\to0$, con $V_0/\mu\to ZZ'e^2$,

$$
\frac{d\sigma}{d\Omega}=\frac{(2m)^2(ZZ'e^2)^2}{16\,\hbar^4k^4\operatorname{sen}^4(\theta/2)}
$$

Con $E=\hbar^2k^2/2m$ toma la forma de Rutherford:

$$
\frac{d\sigma}{d\Omega}=\left(\frac{ZZ'e^2}{4E}\right)^2\frac{1}{\operatorname{sen}^4(\theta/2)}
$$

El resultado ya no contiene $\hbar$ y coincide con el de la mecánica clásica.

{{< /details >}}
