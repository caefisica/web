---
title: "Mecánica Cuántica II: examen parcial 2016-II"
layout: "exam"
exam: "Examen parcial"
semester: "2016-II"
author: "pablo-rivera"
date: 2026-12-31
draft: false
math: true
---

Examen del semestre 2016-II. La copia conservada repite en su encabezado la
fecha del examen de 2015-II, una plantilla que no se actualizó; el contenido es
distinto al de ese examen. El examen incluye un formulario, que no se reproduce
aquí. Las soluciones del original contenían errores en la evolución temporal del
problema 2, en el signo de la corrección de segundo orden del problema 3 y en la
conversión de unidades del problema 4; aquí se presentan corregidas.

## Problema 1

Un electrón moviéndose en el campo de Coulomb de un protón está en el vector de
estado dado por

$$
|\alpha\rangle=\frac45|1,0,0\rangle+\frac{3i}{5}|2,1,1\rangle
$$

donde $|n,l,m\rangle$ son los autoestados de energía del átomo de hidrógeno.

a) Calcule los valores esperados $\langle E\rangle$, $\langle L^2\rangle$ y
$\langle L_z\rangle$ para este vector de estado.

b) Calcule $|\alpha(t)\rangle$.

{{< details "Solución" >}}

**a)** Los términos cruzados se anulan por ortogonalidad. Para la energía, con
$E_n=-13.6\ \text{eV}/n^2$:

$$
\langle E\rangle=\frac{16}{25}(-13.6\ \text{eV})+\frac{9}{25}\left(-\frac{13.6}{4}\ \text{eV}\right)
=-\frac{13.6\times16+3.4\times9}{25}\ \text{eV}=-\frac{248.2}{25}\ \text{eV}=-9.928\ \text{eV}
$$

Para el momento angular, el estado $|1,0,0\rangle$ tiene $l=0$ y el estado
$|2,1,1\rangle$ tiene $l=1$, $m=1$:

$$
\langle L^2\rangle=\frac{9}{25}\times1(1+1)\hbar^2=\frac{18}{25}\hbar^2=0.72\hbar^2
$$

$$
\langle L_z\rangle=\frac{9}{25}\times\hbar=\frac{9}{25}\hbar=0.36\hbar
$$

**b)** Cada autoestado de energía evoluciona con su propia fase:

$$
|\alpha(t)\rangle=\frac45\exp\left[\frac{i\,13.6\ \text{eV}\,t}{\hbar}\right]|1,0,0\rangle
+\frac{3i}{5}\exp\left[\frac{i\,3.4\ \text{eV}\,t}{\hbar}\right]|2,1,1\rangle
$$

{{< /details >}}

## Problema 2

Un rotor rígido está inmerso en un campo magnético $\mathbf B=(0,0,B_0)$ de modo
que el hamiltoniano que describe el movimiento de precesión del rotor está dado
por

$$
\hat H=\frac{\hat L^2}{2I}+\omega_0\hat L_z
$$

donde $I$ es el momento de inercia del rotor y $\omega_0$ es la frecuencia de
precesión y es constante. Si la función de onda del rotor es

$$
\langle\theta,\phi|\alpha(0)\rangle=\sqrt{\frac{3}{4\pi}}\operatorname{sen}\theta\operatorname{sen}\phi
$$

calcule $\langle\theta,\phi|\alpha(t)\rangle$, considerando que

$$
Y_{1,\pm1}(\theta,\phi)=\mp\sqrt{\frac{3}{8\pi}}e^{\pm i\phi}\operatorname{sen}\theta
$$

{{< details "Solución" >}}

La función inicial se escribe como combinación de los armónicos de $l=1$:

$$
\sqrt{\frac{3}{4\pi}}\operatorname{sen}\theta\operatorname{sen}\phi
=\sqrt{\frac{3}{4\pi}}\operatorname{sen}\theta\,\frac{i}{2}\left(e^{-i\phi}-e^{i\phi}\right)
=\frac{i}{\sqrt2}\left[Y_{1,-1}(\theta,\phi)+Y_{1,1}(\theta,\phi)\right]
$$

es decir,

$$
|\alpha(0)\rangle=\frac{i}{\sqrt2}|1,-1\rangle+\frac{i}{\sqrt2}|1,1\rangle
$$

Cada componente es autoestado del hamiltoniano con energía
$E_{1,m}=\hbar^2/I+m\hbar\omega_0$, de modo que cada una acumula **su propia
fase completa**:

$$
|\alpha(t)\rangle=\frac{i}{\sqrt2}e^{-i\left(\frac{\hbar}{I}-\omega_0\right)t}|1,-1\rangle
+\frac{i}{\sqrt2}e^{-i\left(\frac{\hbar}{I}+\omega_0\right)t}|1,1\rangle
$$

Volviendo a los armónicos esféricos:

$$
\begin{aligned}
\langle\theta,\phi|\alpha(t)\rangle
&=\frac{i}{\sqrt2}\sqrt{\frac{3}{8\pi}}\operatorname{sen}\theta\,e^{-i\frac{\hbar}{I}t}
\left[e^{i\omega_0t}e^{-i\phi}-e^{-i\omega_0t}e^{i\phi}\right]\\
&=\frac{i}{\sqrt2}\sqrt{\frac{3}{8\pi}}\operatorname{sen}\theta\,e^{-i\frac{\hbar}{I}t}\,
2i\operatorname{sen}(\omega_0t-\phi)
\end{aligned}
$$

$$
\boxed{\;\langle\theta,\phi|\alpha(t)\rangle=\sqrt{\frac{3}{4\pi}}\,e^{-i\frac{\hbar}{I}t}\operatorname{sen}\theta\operatorname{sen}(\phi-\omega_0t)\;}
$$

El patrón de la función de onda rota rigidamente alrededor del eje $z$ con la
frecuencia de precesión $\omega_0$: el máximo que en $t=0$ apuntaba a
$\phi=\pi/2$ se mueve a $\phi=\pi/2+\omega_0t$. La solución impresa del examen
separaba la fase $\hbar t/I$ de la fase $\omega_0t$ en términos independientes y
obtenía una superposición de $\operatorname{sen}\phi$ y $\cos\phi$ que no
reproduce esta rotación.

{{< /details >}}

## Problema 3

Se tienen electrones en un pozo de potencial de longitud $L$ y de barreras
infinitas de la forma

$$
V(x)=\begin{cases}+\infty, & x<0\\ 0, & 0<x<L\\ +\infty, & x>L\end{cases}
$$

Sobre el sistema actúa un potencial perturbante dado por

$$
H_1(x)=\begin{cases}0, & x<0\\ \gamma\delta\left(x-\dfrac{L}{3}\right), & 0<x<L\\ 0, & x>L\end{cases}
$$

Calcule la corrección a los autovalores de energía en segundo orden, del primer
estado excitado, $n=2$.

{{< details "Solución" >}}

Los autovalores y autofunciones del pozo son

$$
E_n^{(0)}=\frac{\hbar^2\pi^2}{2mL^2}n^2,
\qquad
\phi_n(x)=\sqrt{\frac2L}\operatorname{sen}\frac{n\pi x}{L}
$$

El elemento de matriz de la perturbación delta es

$$
\langle\phi_k|\hat H_1|\phi_n\rangle=\gamma\int_0^L\phi_k^*(x)\,\delta\left(x-\frac L3\right)\phi_n(x)\,\mathrm dx
=\frac{2\gamma}{L}\operatorname{sen}\frac{k\pi}{3}\operatorname{sen}\frac{n\pi}{3}
$$

La corrección de segundo orden tiene en el denominador $E_n^{(0)}-E_k^{(0)}$ —
el nivel perturbado menos el intermedio — de modo que los niveles por debajo
empujan la energía hacia arriba y los de arriba hacia abajo:

$$
E_2^{(2)}=\sum_{k\neq2}\frac{|\langle\phi_k|\hat H_1|\phi_2\rangle|^2}{E_2^{(0)}-E_k^{(0)}}
=\frac{2mL^2}{\hbar^2\pi^2}\frac{4\gamma^2}{L^2}\operatorname{sen}^2\frac{2\pi}{3}
\sum_{k\neq2}\frac{\operatorname{sen}^2(k\pi/3)}{4-k^2}
$$

Como $\operatorname{sen}^2(2\pi/3)=3/4$ y $\operatorname{sen}^2(k\pi/3)$ vale
$3/4$ para $k$ no divisible entre 3 y $0$ cuando lo es, la serie es

$$
\sum_{k\neq2}\frac{\operatorname{sen}^2(k\pi/3)}{4-k^2}
=\frac34\left(\frac13-\frac1{12}-\frac1{21}-\frac1{45}-\frac1{60}-\frac1{96}-\cdots\right)\approx 0.0677
$$

donde el primer término, el del estado fundamental $k=1$ con denominador
$4-1=3$, domina y es positivo. La corrección final es

$$
E_2^{(2)}\approx\frac{8m\gamma^2}{\hbar^2\pi^2}\times\frac34\times0.0677
=\frac{8m\gamma^2}{\hbar^2\pi^2}\times0.0508\approx\frac{0.41\,m\gamma^2}{\hbar^2\pi^2}
$$

positiva, porque el empuje del nivel fundamental, el más cercano, supera al de
todos los niveles superiores juntos. La solución impresa del examen usaba el
denominador con el signo invertido, $E_k^{(0)}-E_n^{(0)}$, y obtenía el signo
opuesto.

{{< /details >}}

## Problema 4

En la interacción espín-órbita, de un protón y un muón, el valor esperado del
hamiltoniano de interacción está dado por

$$
E_{S\text{-}O}^{(1)}=\frac{\alpha^4m_\mu c^2}{2n^3l\left(l+\frac12\right)(l+1)}
\begin{cases}
l, & j=l+\dfrac12\\[6pt]
-(l+1), & j=l-\dfrac12
\end{cases}
$$

donde $\alpha$ es la constante de estructura fina, $m_\mu=200m_e$ la masa del
muón, $m_e$ la masa del electrón y $c$ la velocidad de la luz. $n$, $l$ y $j$
son los números cuánticos principal, de momento angular orbital y total,
respectivamente.

Determine los autovalores de energía para los orbitales $d$ y $f$ del muonio.

{{< details "Solución" >}}

La escala común es

$$
\alpha^4m_\mu c^2=\frac{200\times0.51\ \text{MeV}}{137^4}
=\frac{1.02\times10^8\ \text{eV}}{3.524\times10^8}=0.2895\ \text{eV}
$$

**Orbital $d$:** $l=2$ en el nivel más bajo posible, $n=3$. El denominador es

$$
2n^3l\left(l+\tfrac12\right)(l+1)=2\times27\times2\times\frac52\times3=810
$$

y la base de la corrección es $0.2895/810=3.574\times10^{-4}$ eV. Por tanto

$$
E_{S\text{-}O}^{(1)}=\begin{cases}
+2\times3.574\times10^{-4}=+715\ \text{µeV}, & j=\dfrac52\\[6pt]
-3\times3.574\times10^{-4}=-1.07\ \text{meV}, & j=\dfrac32
\end{cases}
$$

**Orbital $f$:** $l=3$ en el nivel más bajo posible, $n=4$. El denominador es

$$
2n^3l\left(l+\tfrac12\right)(l+1)=2\times64\times3\times\frac72\times4=5376
$$

y la base es $0.2895/5376=5.385\times10^{-5}$ eV. Por tanto

$$
E_{S\text{-}O}^{(1)}=\begin{cases}
+3\times5.385\times10^{-5}=+161.6\ \text{µeV}, & j=\dfrac72\\[6pt]
-4\times5.385\times10^{-5}=-215.4\ \text{µeV}, & j=\dfrac52
\end{cases}
$$

El desdoblamiento espín-órbita del muonio es unas doscientas veces mayor que el
del hidrógeno ordinario, por la masa del muón. La solución impresa del examen
convertía $102$ MeV como $1.02\times10^4$ eV en lugar de $1.02\times10^8$ eV, y
sus valores numéricos quedaron diez mil veces más pequeños.

{{< /details >}}
