---
title: "Mecánica Cuántica II: examen parcial 2018-II"
layout: "exam"
exam: "Examen parcial"
semester: "2018-II"
author: "pablo-rivera"
date: 2026-12-31
draft: false
math: true
---

Examen del 27 de setiembre de 2018. El examen incluye un formulario, que no se
reproduce aquí.

## Problema 1

Un rotador rígido está inmerso dentro de un campo magnético $\mathbf
B=(0,0,B_0)$ de modo que el hamiltoniano está dado por

$$
\hat H=\frac{\hat L^2}{2I}+\omega_0\hat L_z
\qquad\text{con}\qquad
\omega_0=\frac{eB_0}{2m}
$$

Si un posible autoestado está dado por

$$
\langle\theta,\phi|\alpha(0)\rangle=\langle\theta,\phi|l,m\rangle\langle l,m|\alpha(0)\rangle=\sqrt{\frac{3}{4\pi}}\operatorname{sen}\theta\operatorname{sen}\phi
$$

donde $\langle l,m|\alpha(0)\rangle=1$, determine el vector de estado
$|\alpha(t)\rangle$ y el valor esperado de $\langle\hat L_z\rangle$.

$$
Y_{0,0}=\sqrt{\frac{1}{4\pi}},\qquad
Y_{1,\pm1}=\mp\sqrt{\frac{3}{8\pi}}e^{\pm i\phi}\operatorname{sen}\theta,\qquad
Y_{1,0}=\sqrt{\frac{3}{4\pi}}\cos\theta
$$

{{< details "Solución" >}}

La condición $\langle l,m|\alpha(0)\rangle=1$ dice que el sistema está con
certeza en el estado cuya función de onda es
$\sqrt{3/4\pi}\operatorname{sen}\theta\operatorname{sen}\phi$. Sumando los
armónicos esféricos de $l=1$:

$$
Y_{1,+1}+Y_{1,-1}=-\sqrt{\frac{3}{8\pi}}\operatorname{sen}\theta\left(e^{i\phi}-e^{-i\phi}\right)
=-i\sqrt2\sqrt{\frac{3}{4\pi}}\operatorname{sen}\theta\operatorname{sen}\phi
$$

de donde

$$
\langle\theta,\phi|\alpha(0)\rangle=\frac{i}{\sqrt2}\left(Y_{1,+1}+Y_{1,-1}\right)
\qquad\Longrightarrow\qquad
|\alpha(0)\rangle=\frac{i}{\sqrt2}|1,+1\rangle+\frac{i}{\sqrt2}|1,-1\rangle
$$

Como $\hat L^2$ y $\hat L_z$ conmutan, cada componente $|1,m\rangle$ es
autoestado del hamiltoniano con energía $E_{1,m}=\hbar^2/I+\omega_0\hbar m$, y
la evolución solo añade fases:

$$
|\alpha(t)\rangle=\frac{i}{\sqrt2}e^{-i\left(\frac{\hbar}{I}+\omega_0\right)t}|1,+1\rangle
+\frac{i}{\sqrt2}e^{-i\left(\frac{\hbar}{I}-\omega_0\right)t}|1,-1\rangle
$$

El valor esperado de $\hat L_z$ no depende del tiempo, porque las fases se
cancelan en cada producto:

$$
\langle\hat L_z\rangle=\frac12(+\hbar)+\frac12(-\hbar)=0
$$

{{< /details >}}

## Problema 2

Los autovalores de energía y el radio medio de las autofunciones de energía para
un sistema hidrogenoide están determinados por

$$
E_n=-\frac{Z^2}{4}\left(\frac{e^2}{4\pi\varepsilon_0}\right)^2\frac{2\mu}{\hbar^2}\frac{1}{n^2}
\qquad\text{y}\qquad
a_n=\frac{2}{Z}\left(\frac{\hbar^2}{2\mu}\right)\left(\frac{4\pi\varepsilon_0}{e^2}\right)n^2,
\qquad
\mu=\frac{m_1m_2}{m_1+m_2}
$$

donde $\mu$ es la masa reducida del sistema y $n$ es el número cuántico
principal. Determine las autoenergías y los radios medios para los primeros
cuatro autoestados de

a) el deuterio $^2$H, $m_1=m_e$ y $m_2=m_p+m_n$;

b) el He$^+$, $m_1=m_e$ y $m_2=2m_p+2m_n$;

c) el estado ligado entre un protón y un muón, $m_1=200m_e$ y $m_2=m_p$.

Considere

$$
\frac{e^2}{4\pi\varepsilon_0}=14.4\ \text{eV·Å},
\qquad
\frac{\hbar^2}{2m_e}=3.81\ \text{eV·Å}^2
$$

{{< details "Solución" >}}

Con $\mu=\xi m_e$, las fórmulas de escala son

$$
E_n=-13.6\,Z^2\xi\,\frac{1}{n^2}\ \text{eV},
\qquad
a_n=\frac{0.529}{Z\xi}\,n^2\ \text{Å}
$$

Tomando $m_p\approx m_n$ y $m_p/m_e=1835$:

**a) Deuterio.** El núcleo tiene masa $2m_p$:

$$
\mu=\frac{m_e\cdot 2m_p}{m_e+2m_p}=\frac{3670}{3671}m_e=0.9997\,m_e
$$

$$
E_n=-\frac{13.602}{n^2}\ \text{eV},
\qquad
a_n=0.529\,n^2\ \text{Å}
$$

**b) He$^+$.** Aquí $Z=2$ y el núcleo tiene masa $4m_p$:

$$
\mu=\frac{m_e\cdot4m_p}{m_e+4m_p}=\frac{7340}{7341}m_e=0.99986\,m_e
$$

$$
E_n=-4\times\frac{13.6\times0.99986}{n^2}\ \text{eV}=-\frac{54.417}{n^2}\ \text{eV},
\qquad
a_n=\frac{0.529}{2\times0.99986}n^2\ \text{Å}=0.2646\,n^2\ \text{Å}
$$

**c) Protón–muón.** Ahora el muón reemplaza al electrón y la masa reducida es
grande:

$$
\mu=\frac{200m_e\cdot m_p}{200m_e+m_p}=\frac{200\times1835}{200+1835}m_e
=\frac{367000}{2035}m_e\approx180\,m_e
$$

$$
E_n=-13.6\times180\,\frac{1}{n^2}\ \text{eV}=-\frac{2.449}{n^2}\ \text{keV},
\qquad
a_n=\frac{0.529}{180}n^2\ \text{Å}=2.94\,n^2\ \text{mÅ}
$$

El átomo muónico es unas doscientas veces más compacto y más ligado que el
hidrógeno ordinario, porque la masa reducida casi alcanza la masa del muón.

| $n$ | $E_n$ $^2$H (eV) | $a_n$ (Å) | $E_n$ He$^+$ (eV) | $a_n$ (Å) | $E_n$ p–µ (keV) | $a_n$ (mÅ) |
| --- | ---------------- | --------- | ----------------- | --------- | --------------- | ---------- |
| 1   | $-13.602$        | $0.529$   | $-54.417$         | $0.2646$  | $-2.449$        | $2.94$     |
| 2   | $-3.4005$        | $2.116$   | $-13.604$         | $1.0584$  | $-0.612$        | $11.76$    |
| 3   | $-1.5113$        | $4.761$   | $-6.046$          | $2.3814$  | $-0.272$        | $26.46$    |
| 4   | $-0.8501$        | $8.464$   | $-3.401$          | $4.2336$  | $-0.153$        | $47.04$    |

{{< /details >}}

## Problema 3

Un grupo de electrones que se encuentran confinados en pozos de potenciales
infinitos y simétricos de longitud $L$ distribuidos en el eje $x$ están inmersos
en un campo eléctrico dado por $\mathbf E=(E_0,0,0)$. Determine la amplitud de
probabilidad de transición entre los autoestados $n=1$ y $n=2$ cuando la energía
de acoplamiento está dada por

$$
\hat H_1=-e\hat xE_0\exp\left[-\frac{t}{\tau}\right]
$$

{{< details "Solución" >}}

Para el pozo simétrico en $[-L/2,L/2]$ los autoestados y autoenergías son

$$
\phi_n(x)=\begin{cases}\sqrt{\dfrac2L}\cos\dfrac{n\pi x}{L}, & n=1,3,5,\dots\\[8pt] \sqrt{\dfrac2L}\operatorname{sen}\dfrac{n\pi x}{L}, & n=2,4,6,\dots\end{cases}
\qquad
E_n=\frac{\hbar^2}{2m_e}\left(\frac{\pi}{L}\right)^2n^2
$$

La amplitud de transición del estado $n=1$ al estado $n=2$ en primer orden es

$$
c_2^{(1)}(t)=-\frac{i}{\hbar}\int_0^t\mathrm dt'\,e^{\frac{i}{\hbar}(E_2-E_1)t'}\langle\phi_2|\hat H_1(t')|\phi_1\rangle
=\frac{ieE_0}{\hbar}\langle\phi_2|\hat x|\phi_1\rangle\int_0^t\mathrm dt'\,e^{\left(\frac{3iE_1}{\hbar}-\frac1\tau\right)t'}
$$

pues $E_2-E_1=4E_1-E_1=3E_1$. La integral es inmediata:

$$
c_2^{(1)}(t)=\frac{ieE_0}{\hbar}\langle\phi_2|\hat x|\phi_1\rangle
\left(\frac{3iE_1}{\hbar}-\frac1\tau\right)^{-1}
\left[e^{\left(\frac{3iE_1}{\hbar}-\frac1\tau\right)t}-1\right]
$$

El elemento de matriz de posición se calcula con $\operatorname{sen}\frac{2\pi
x}{L}\cos\frac{\pi x}{L}=\frac12\left[\operatorname{sen}\frac{3\pi
x}{L}+\operatorname{sen}\frac{\pi x}{L}\right]$:

$$
\langle\phi_2|\hat x|\phi_1\rangle=\frac1L\int_{-L/2}^{L/2}x\left[\operatorname{sen}\frac{3\pi x}{L}+\operatorname{sen}\frac{\pi x}{L}\right]\mathrm dx
$$

Con $\int_{-L/2}^{L/2}x\operatorname{sen}(ax)\,\mathrm dx=2\left[-\frac{x\cos
ax}{a}+\frac{\operatorname{sen}ax}{a^2}\right]_0^{L/2}$, los cosenos se anulan
en los extremos y quedan los senos, $\operatorname{sen}(\pi/2)=1$ y
$\operatorname{sen}(3\pi/2)=-1$:

$$
\langle\phi_2|\hat x|\phi_1\rangle=\frac1L\left[-\frac{2L^2}{9\pi^2}+\frac{2L^2}{\pi^2}\right]
=\frac{2L}{\pi^2}\left(1-\frac19\right)=\frac{16L}{9\pi^2}
$$

La amplitud final es entonces

$$
c_2^{(1)}(t)=\frac{ieE_0}{\hbar}\frac{16L}{9\pi^2}
\left(\frac{3iE_1}{\hbar}-\frac1\tau\right)^{-1}
\left[e^{\left(\frac{3iE_1}{\hbar}-\frac1\tau\right)t}-1\right]
$$

{{< /details >}}

## Problema 4

Un muón se encuentra en el campo eléctrico de un protón y su estado está
descrito por

$$
|\alpha\rangle=\frac35|3,0,0\rangle+\frac{4i}{5}|2,1,1\rangle
$$

Determine $\langle\alpha|\hat H|\alpha\rangle$, $\langle\alpha|\hat
L^2|\alpha\rangle$ y $\langle\alpha|\hat L_z|\alpha\rangle$.

{{< details "Solución" >}}

Los estados $|n,l,m\rangle$ son autoestados simultáneos de los tres operadores y
el estado está normalizado porque $(3/5)^2+(4/5)^2=1$. Los términos cruzados se
anulan por ortogonalidad en los tres casos.

**Energía.** Con $\hat H|n,l,m\rangle=E_n|n,l,m\rangle$:

$$
\langle\hat H\rangle=\left(\frac35\right)^2E_3+\left|\frac{4i}{5}\right|^2E_2=\frac{9}{25}E_3+\frac{16}{25}E_2
$$

**Momento angular cuadrado.** Con $\hat
L^2|n,l,m\rangle=\hbar^2l(l+1)|n,l,m\rangle$, el estado $|3,0,0\rangle$ tiene
$l=0$ y el estado $|2,1,1\rangle$ tiene $l=1$:

$$
\langle\hat L^2\rangle=\frac{9}{25}\times0+\frac{16}{25}\times2\hbar^2=\frac{32}{25}\hbar^2
$$

**Componente $z$.** Con $\hat L_z|n,l,m\rangle=\hbar m|n,l,m\rangle$:

$$
\langle\hat L_z\rangle=\frac{9}{25}\times0+\frac{16}{25}\times\hbar=\frac{16}{25}\hbar
$$

{{< /details >}}
