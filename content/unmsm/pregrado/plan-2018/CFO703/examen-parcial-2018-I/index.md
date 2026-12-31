---
title: "Mecánica Cuántica II: examen parcial 2018-I"
layout: "exam"
exam: "Examen parcial"
semester: "2018-I"
author: "pablo-rivera"
date: 2026-12-31
draft: false
math: true
---

Examen del 3 de mayo de 2018. El examen incluye un formulario, que no se
reproduce aquí. Las soluciones del original contenían errores de cálculo en el
positronio del problema 2 y en la perturbación del problema 4; aquí se presentan
corregidas.

## Problema 1

Para la determinación de las autofunciones de momento angular de los orbitales
$s$, $p$, $d$, etc. se usan los armónicos esféricos

$$
Y_{l,m}(\theta,\phi)=\sqrt{\frac{(2l+1)}{4\pi}\frac{(l-m)!}{(l+m)!}}\;e^{im\phi}P_l^m(\cos\theta)
$$

donde $P_l^m$ son los polinomios asociados de Legendre

$$
P_l^m(x)=(-1)^m\sqrt{(1-x^2)^m}\,\frac{\mathrm d^m}{\mathrm dx^m}P_l(x)
$$

y $P_l$ son los polinomios de Legendre

$$
P_l(x)=\frac{1}{2^ll!}\frac{\mathrm d^l}{\mathrm dx^l}(x^2-1)^l
$$

Se observan dos partículas cuánticas con los autovalores de posición $\mathbf
r_1=(r_1,\theta_1,\phi_1)$ y $\mathbf r_2=(r_2,\theta_2,\phi_2)$,
respectivamente. El ángulo existente entre los vectores de posición es $\gamma$
y el teorema de adición de armónicos esféricos expresa que

$$
P_l(\cos\gamma)=\frac{4\pi}{2l+1}\sum_{m=-l}^{l}Y_{l,m}^*(\theta_2,\phi_2)Y_{l,m}(\theta_1,\phi_1)
$$

Exprese el polinomio de Legendre en función de $\gamma$ para $l=1$, considerando
que
$\cos\gamma=\cos\theta_1\cos\theta_2+\operatorname{sen}\theta_1\operatorname{sen}\theta_2\cos(\phi_1-\phi_2)$
y $Y_{l,-m}(\theta,\phi)=(-1)^mY_{l,m}^*(\theta,\phi)$.

{{< details "Solución" >}}

Para el orbital $p$, $l=1$ y el polinomio de Legendre es

$$
P_1(x)=\frac{1}{2}\frac{\mathrm d}{\mathrm dx}(x^2-1)=x
$$

Los armónicos esféricos de $l=1$ son

$$
Y_{1,0}=\sqrt{\frac{3}{4\pi}}\cos\theta,\qquad
Y_{1,1}=-\sqrt{\frac{3}{8\pi}}e^{i\phi}\operatorname{sen}\theta,\qquad
Y_{1,-1}=+\sqrt{\frac{3}{8\pi}}e^{-i\phi}\operatorname{sen}\theta
$$

donde el último sigue de $Y_{1,-1}=(-1)^1Y_{1,1}^*$. En la suma del teorema de
adición los productos de cada par son

$$
\begin{aligned}
Y_{1,-1}^*(\theta_2,\phi_2)Y_{1,-1}(\theta_1,\phi_1)&=\frac{3}{8\pi}e^{-i(\phi_1-\phi_2)}\operatorname{sen}\theta_1\operatorname{sen}\theta_2\\
Y_{1,0}^*(\theta_2,\phi_2)Y_{1,0}(\theta_1,\phi_1)&=\frac{3}{4\pi}\cos\theta_1\cos\theta_2\\
Y_{1,1}^*(\theta_2,\phi_2)Y_{1,1}(\theta_1,\phi_1)&=\frac{3}{8\pi}e^{i(\phi_1-\phi_2)}\operatorname{sen}\theta_1\operatorname{sen}\theta_2
\end{aligned}
$$

Sumando y multiplicando por $4\pi/3$:

$$
\begin{aligned}
P_1(\cos\gamma)&=\frac{4\pi}{3}\left[\frac{3}{8\pi}\operatorname{sen}\theta_1\operatorname{sen}\theta_2\left(e^{i(\phi_1-\phi_2)}+e^{-i(\phi_1-\phi_2)}\right)+\frac{3}{4\pi}\cos\theta_1\cos\theta_2\right]\\
&=\operatorname{sen}\theta_1\operatorname{sen}\theta_2\cos(\phi_1-\phi_2)+\cos\theta_1\cos\theta_2=\cos\gamma
\end{aligned}
$$

como debía ser, pues $P_1(x)=x$.

{{< /details >}}

## Problema 2

Los autovalores de energía y el radio medio de las autofunciones de energía para
un sistema hidrogenoide están determinados por

$$
E_n=-\frac14\left(\frac{e^2}{4\pi\varepsilon_0}\right)^2\frac{2\mu}{\hbar^2}\frac{1}{n^2}
\qquad\text{y}\qquad
a_n=2\left(\frac{\hbar^2}{2\mu}\right)\left(\frac{4\pi\varepsilon_0}{e^2}\right)n^2,
\qquad
\mu=\frac{m_1m_2}{m_1+m_2}
$$

donde $\mu$ es la masa reducida del sistema y $n$ es el número cuántico
principal. La carga del electrón, la constante de Planck y la constante
eléctrica son $e$, $\hbar$ y $\varepsilon_0$, respectivamente. Determine las
autoenergías y los radios medios para los primeros cuatro autoestados de

a) el átomo de hidrógeno, $m_1=m_e$ y $m_2=m_p$;

b) el positronio, $m_1=m_e$ y $m_2=m_e$;

c) el muonio, $m_1=m_e$ y $m_2=200m_e$.

{{< details "Solución" >}}

Las escalas del problema son

$$
\frac{\hbar^2}{2m_e}=3.81\ \text{eV·Å}^2,\qquad \frac{e^2}{4\pi\varepsilon_0}=14.4\ \text{eV·Å}
$$

de modo que, escribiendo $\mu=\xi m_e$,

$$
E_n=-\frac14\frac{(14.4)^2}{3.81}\,\xi\,\frac{1}{n^2}\ \text{eV}=-13.6\,\xi\,\frac{1}{n^2}\ \text{eV},
\qquad
a_n=\frac{3.81}{7.2}\frac{n^2}{\xi}\ \text{Å}=0.529\,\frac{n^2}{\xi}\ \text{Å}
$$

Tanto la energía como el inverso del radio son proporcionales a la masa
reducida.

**a) Hidrógeno.** Con $m_p/m_e=1835$:

$$
\mu=\frac{m_e\,1835m_e}{m_e+1835m_e}=\frac{1835}{1836}m_e=0.9995\,m_e\approx m_e
$$

$$
E_n=-\frac{13.6}{n^2}\ \text{eV},\qquad a_n=0.529\,n^2\ \text{Å}
$$

**b) Positronio.** La masa reducida es la mitad de la del electrón:

$$
\mu=\frac{m_em_e}{m_e+m_e}=\frac{m_e}{2},\qquad \xi=\frac12
$$

$$
E_n=-\frac{6.8}{n^2}\ \text{eV},\qquad a_n=1.058\,n^2\ \text{Å}
$$

Al ser las dos masas iguales, el sistema es más ligero de excitar y más
extendido que el hidrógeno: las energías son la mitad y los radios el doble.

**c) Muonio.** Con $m_2=200m_e$:

$$
\mu=\frac{200}{201}m_e=0.995\,m_e,\qquad \xi=0.995
$$

$$
E_n=-\frac{13.53}{n^2}\ \text{eV},\qquad a_n=0.532\,n^2\ \text{Å}
$$

En resumen, para $n=1,2,3,4$:

| Sistema    | $E_1$ (eV) | $E_2$   | $E_3$   | $E_4$   | $a_1$ (Å) | $a_2$   | $a_3$   | $a_4$   |
| ---------- | ---------- | ------- | ------- | ------- | --------- | ------- | ------- | ------- |
| Hidrógeno  | $-13.60$   | $-3.40$ | $-1.51$ | $-0.85$ | $0.529$   | $2.116$ | $4.761$ | $8.464$ |
| Positronio | $-6.80$    | $-1.70$ | $-0.76$ | $-0.43$ | $1.058$   | $4.232$ | $9.522$ | $16.93$ |
| Muonio     | $-13.53$   | $-3.38$ | $-1.50$ | $-0.85$ | $0.532$   | $2.127$ | $4.786$ | $8.510$ |

La solución impresa del examen daba para el positronio las energías del
hidrógeno multiplicadas por dos y los radios divididos entre dos; el error fue
reemplazar la masa reducida $m_e/2$ por $2m_e$ en lugar de $\mu=m_e/2$.

{{< /details >}}

## Problema 3

El hamiltoniano de un oscilador armónico cuántico con carga $q$ inmerso en un
campo eléctrico está dado por

$$
\hat H_0=\frac{\hat p^2}{2m}+\frac12m\omega^2\hat x^2
$$

Determine la amplitud de probabilidad de transición entre los autoestados del
oscilador cuando la energía de acoplamiento está dada por

$$
\hat H_1=q\hat xE_0\exp\left[-\frac{t}{\tau}\right]
$$

{{< details "Solución" >}}

En primer orden de la teoría de perturbaciones dependiente del tiempo, la
amplitud para pasar de $|n_i\rangle$ a $|n_f\rangle$ es

$$
c_f^{(1)}(t)=-\frac{i}{\hbar}\int_0^t\mathrm dt'\,e^{i(n_f-n_i)\omega t'}\langle n_f|\hat H_1(t')|n_i\rangle
$$

Como el campo no depende de las variables del oscilador,

$$
c_f^{(1)}(t)=-\frac{iqE_0}{\hbar}\langle n_f|\hat x|n_i\rangle\int_0^t\mathrm dt'\,e^{\left(i(n_f-n_i)\omega-\frac1\tau\right)t'}
$$

Transcurrido un tiempo largo frente a $\tau$ la perturbación se apaga y la
integral tiende a

$$
\int_0^\infty e^{\left(i\Delta n\omega-\frac1\tau\right)t'}\mathrm dt'=\frac{\tau}{1-i\Delta n\omega\tau}
=\tau\,\frac{1+i\Delta n\omega\tau}{1+(\Delta n\omega\tau)^2},
\qquad \Delta n=n_f-n_i
$$

El elemento de matriz de posición solo une estados vecinos:

$$
\langle n_f|\hat x|n_i\rangle=\sqrt{\frac{\hbar}{2m\omega}}\left(\sqrt{n_i}\,\delta_{n_f,n_i-1}+\sqrt{n_i+1}\,\delta_{n_f,n_i+1}\right)
$$

Por tanto, mucho después del pulso,

$$
c_f^{(1)}=-\frac{iqE_0\tau}{\hbar}\sqrt{\frac{\hbar}{2m\omega}}\times
\begin{cases}
\sqrt{n_i}\;\dfrac{1-i\omega\tau}{1+\omega^2\tau^2}, & n_f=n_i-1\quad\text{(emisión)}\\[10pt]
\sqrt{n_i+1}\;\dfrac{1+i\omega\tau}{1+\omega^2\tau^2}, & n_f=n_i+1\quad\text{(absorción)}
\end{cases}
$$

y la probabilidad de transición es

$$
|c_f^{(1)}|^2=\frac{q^2E_0^2\tau^2}{2m\hbar\omega}\,\frac{1}{1+\omega^2\tau^2}\times
\begin{cases}
n_i, & \text{emisión}\\
n_i+1, & \text{absorción}
\end{cases}
$$

El campo solo induce transiciones entre niveles adyacentes, y la probabilidad se
apaga como $(\omega\tau)^{-2}$ cuando el pulso es lento frente al periodo del
oscilador.

{{< /details >}}

## Problema 4

El hamiltoniano de un ión de espín 1 en un cristal está dado por

$$
\hat H=\frac{a}{\hbar^2}\hat S_z^2+\frac{b}{\hbar^2}\left(\hat S_x^2-\hat S_y^2\right)
$$

Asumiendo que $b\ll a$ y tratando $\frac{b}{\hbar^2}\left(\hat S_x^2-\hat
S_y^2\right)$ como una perturbación, calcular la corrección a los autovalores de
energía en primer y segundo orden.

{{< details "Solución" >}}

En la base de $\hat S_z$ los operadores de espín 1 son

$$
\hat S_x=\frac{\hbar}{\sqrt2}\begin{pmatrix}0&1&0\\1&0&1\\0&1&0\end{pmatrix},
\qquad
\hat S_y=\frac{\hbar}{\sqrt2}\begin{pmatrix}0&-i&0\\i&0&-i\\0&i&0\end{pmatrix}
$$

de modo que

$$
\hat S_x^2=\frac{\hbar^2}{2}\begin{pmatrix}1&0&1\\0&2&0\\1&0&1\end{pmatrix},
\qquad
\hat S_y^2=\frac{\hbar^2}{2}\begin{pmatrix}1&0&-1\\0&2&0\\-1&0&1\end{pmatrix}
$$

y la perturbación queda

$$
\hat H_1=\frac{b}{\hbar^2}\left(\hat S_x^2-\hat S_y^2\right)
=b\begin{pmatrix}0&0&1\\0&0&0\\1&0&0\end{pmatrix}
$$

El hamiltoniano no perturbado $\hat H_0=(a/\hbar^2)\hat S_z^2$ tiene el estado
$|1,0\rangle$ con energía $0$ y los estados $|1,+1\rangle$ y $|1,-1\rangle$
**degenerados** con energía $a$. La degeneración obliga a diagonalizar $\hat
H_1$ primero en el subespacio degenerado: allí

$$
\hat H_1\big|_{\text{deg}}=b\begin{pmatrix}0&1\\1&0\end{pmatrix}
$$

cuyos autovectores y correcciones de primer orden son

$$
|\pm\rangle=\frac{|1,+1\rangle\pm|1,-1\rangle}{\sqrt2},\qquad E_\pm^{(1)}=\pm b
$$

El estado $|1,0\rangle$ no recibe corrección de primer orden porque los
elementos diagonales de $\hat H_1$ son nulos:

$$
E_0^{(1)}=0
$$

En segundo orden, la perturbación mezcla cada combinación $|\pm\rangle$ con el
estado $|1,0\rangle$; pero

$$
\langle 1,0|\hat H_1|1,+1\rangle=\langle 1,0|\hat H_1|1,-1\rangle=0
$$

así que todas las correcciones de segundo orden se anulan:

$$
E_\pm^{(2)}=\frac{|\langle1,0|\hat H_1|\pm\rangle|^2}{a-0}=0,\qquad E_0^{(2)}=0
$$

El resultado es exacto: el hamiltoniano completo es diagonal por bloques en la
base $\{|+\rangle,|-\rangle,|1,0\rangle\}$ con autovalores $a+b$, $a-b$ y $0$,
de modo que la serie de perturbaciones termina en primer orden. La solución
impresa del examen trataba los estados degenerados como no degenerados y usaba
matrices de espín sin el factor $1/\sqrt2$; por eso obtenía correcciones de
primer orden nulas y un segundo orden $2b^2/a$ que no corresponde al sistema.

{{< /details >}}
