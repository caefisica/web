---
title: "Física Estadística: problemas propuestos 4, 2019-I"
layout: "exam"
exam: "Problemas propuestos 4"
semester: "2019-I"
author: "robert-marino-espinoza-bernardo"
original: "https://drive.google.com/file/d/1baYuq1U33lcSsLD_8lRmzo4XGppL3Ql4/view"
date: 2027-01-01
draft: false
math: true
---

La geometría de los espacios de muchas dimensiones y la termodinámica del gas
ideal deducida de la entropía —los dos pilares matemáticos del curso en una sola
hoja.

## Problema 1

Demostrar que el volumen de una esfera $n$-dimensional está dado por la
siguiente relación $V_n(r_0)=C_nr_0^n$ con

$$
C_n=\frac{\pi^{n/2}}{(n/2)!}
$$

donde $(1/2)!=\sqrt{\pi}/2$ y $(x+1)!=x!\,(x+1)$.

{{< details "Solución" >}}

El truco clásico es comparar la gaussiana en $n$ dimensiones calculada por
coordenadas cartesianas y por la radial. En cartesianas la integral se factoriza
en $n$ copias unidimensionales:

$$
\int e^{-r^2}d^nx=\left(\int_{-\infty}^{\infty}e^{-x^2}dx\right)^n=\pi^{n/2}
$$

y en la radial el volumen se expresa por capas esféricas con la superficie
$O_n(1)r^{n-1}dr$:

$$
\int e^{-r^2}d^nx=O_n(1)\int_0^\infty e^{-r^2}r^{n-1}dr=\frac{O_n(1)}{2}\Gamma\!\left(\frac n2\right)
$$

Igualando sale $O_n(1)=2\pi^{n/2}/\Gamma(n/2)$ y el volumen es su integral
radial, $V_n=O_n(1)r_0^n/n=\pi^{n/2}r_0^n/(n/2)!$. El aparente absurdo de una
esfera de dimensión fraccionaria queda definido por la continuación del
factorial —y el resultado numérico famoso: la esfera unitaria crece hasta
dimensión cinco y después se desvanece, con su volumen máximo en $n\approx5.26$.

{{< /details >}}

## Problema 2

Sabiendo que $V_n(r_0)$ es el volumen de la esfera $n$-dimensional y $O_n(r_0)$
su correspondiente superficie, calcule $m_n(r_0)=O_n(r_0)/V_n(r_0)$ y determine
los valores de $m_n$ para $r_0=1$ en 3, 6 y 20 dimensiones.

{{< details "Solución" >}}

Como el volumen crece con la potencia $n$ del radio y la superficie con $n-1$,
la razón es exactamente

$$
m_n=\frac{n}{r_0}
$$

independiente de las constantes. Para la esfera unitaria: $m_3=3$, $m_6=6$,
$m_{20}=20$. La superficie domina cada vez más —la primera señal geométrica de
la concentración que el problema siguiente convierte en el corazón de la
mecánica estadística.

{{< /details >}}

## Problema 3

Demuestre que el volumen de una esfera $n$-dimensional, donde $n$ es muy grande,
está concentrado inmediatamente debajo de la superficie. Es decir, el volumen de
la esfera $n$-dimensional ($n$ muy grande) es prácticamente igual al volumen de
su correspondiente cascarón esférico sin importar qué tan delgado es el
cascarón.

{{< details "Solución" >}}

La fracción del volumen que vive entre $r_0(1-\varepsilon)$ y $r_0$ es

$$
\frac{V_n(r_0)-V_n(r_0(1-\varepsilon))}{V_n(r_0)}=1-(1-\varepsilon)^n
$$

y para $n$ grande el término sustracto muere exponencialmente:
$(1-\varepsilon)^n\approx e^{-n\varepsilon}$. A $n=10^{23}$ —el número de
dimensiones del espacio de fases de un mol— incluso un cascarón de espesor una
milmillonésima del radio contiene la totalidad del volumen para todo efecto. Es
el teorema silencioso sobre el que descansa toda la mecánica estadística: la
suma sobre estados del gas vive en la superficie de energía constante, y la
geometría misma garantiza que el cascarón y la esfera completa dan la misma
entropía.

{{< /details >}}

## Problema 4

Empleando la ecuación de Sackur-Tetrode

$$
S=Nk_B\left[\frac52-\ln(n\lambda^3)\right],
\qquad
\lambda=\sqrt{\frac{2\pi\hbar^2}{mk_BT}}
$$

donde $n=N/V$ es la densidad de partículas, verifique que se cumplen las
ecuaciones **(a)** $E=3Nk_BT/2$, **(b)** $pV=Nk_BT$ y **(c)** $c_V=3Nk_B/2$.

{{< details "Solución" >}}

Toda la termodinámica sale de leer la entropía como función de $E$, $V$ y $N$.
Sustituyendo la longitud térmica, la dependencia en la temperatura es
$S=\frac32Nk_B\ln T+Nk_B\ln V+\text{constantes}$, y las tres ecuaciones son tres
derivadas:

**(a)** La temperatura se define por $1/T=\partial S/\partial E$. Como
$\ln\lambda=-\frac12\ln T+\text{const}$ y en el gas ideal $E$ solo entra por
$T$, invertir la relación $S(E)$ da exactamente $E=\frac32Nk_BT$.

**(b)** La presión es $p/T=\partial S/\partial V=Nk_B/V$, que es la ecuación de
estado $pV=Nk_BT$.

**(c)** El calor específico es la derivada de la energía: $c_V=\partial
E/\partial T=\frac32Nk_B$.

La lección del ejercicio es el programa entero de la mecánica estadística en
miniatura: la entropía no es una ecuación más, es **la** función de la que todo
lo demás es derivada.

{{< /details >}}

## Problema 5

Determine la entalpía $H(p,S,N)$ y el potencial químico $\mu$ a partir de la
ecuación de Sackur-Tetrode:

$$
S(E,V,N)=Nk_B\left(\frac52-\ln\left[\frac{3\pi\hbar^2}{m}\frac{N^{5/2}}{VE^{3/2}}\right]\right)
$$

{{< details "Solución" >}}

El potencial químico es la derivada de la energía respecto a $N$ a entropía y
volumen fijos. Invirtiendo $S(E,V,N)$ para escribir $E$ en sus variables
naturales y derivando:

Derivando la forma impresa, $\partial S/\partial
N=-k_B\ln[3\pi\hbar^2N^{5/2}/(mVE^{3/2})]$ porque el $5/2$ del corchete se
cancela exactamente con la derivada del logaritmo, y la identidad termodinámica
da

$$
\mu=-T\left(\frac{\partial S}{\partial N}\right)_{E,V}=k_BT\ln\frac{3\pi\hbar^2N^{5/2}}{mVE^{3/2}}
$$

esencialmente la forma compacta famosa $\mu=k_BT\ln(n\lambda^3)$ —salvo
constantes del orden de uno dentro del logaritmo, según la convención— : el
potencial químico del gas ideal es la temperatura por el logaritmo del número de
partículas por volumen de Broglie, negativo en el gas diluido clásico y
tendiendo a cero cuando la densidad se acerca a una partícula por cubo de
longitud térmica, el umbral de la degeneración.

La entalpía del gas ideal es la energía más el trabajo de expansión disponible,
$H=E+pV=\frac32Nk_BT+Nk_BT=\frac52Nk_BT$ —cinco medios por partícula, el número
que gobierna el calor de cualquier proceso a presión constante.

{{< /details >}}

## Problema 6

A partir de las ecuaciones de estado de un gas ideal $E=\frac32Nk_BT$ y
$pV=Nk_BT$, y considerando que el número de partículas permanece constante
($dN=0$), demostrar que el cambio de entropía es

$$
\Delta S=Nk_B\ln\left[\left(\frac{T}{T_0}\right)^{5/2}\frac{p_0}{p}\right]
$$

donde el estado inicial está caracterizado por $(V_0,p_0,T_0,S_0)$.

{{< details "Solución" >}}

Integrando la identidad termodinámica $TdS=dE+pdV$ con las dos ecuaciones de
estado:

$$
dS=\frac32Nk_B\frac{dT}{T}+Nk_B\frac{dV}{V}
\quad\Rightarrow\quad
\Delta S=Nk_B\left(\frac32\ln\frac{T}{T_0}+\ln\frac{V}{V_0}\right)
$$

y la ley del gas reescribe el volumen en función de presión y temperatura,
$V/V_0=(T/T_0)(p_0/p)$, con lo que los logaritmos se suman en el exponente
$5/2$:

$$
\Delta S=Nk_B\ln\left[\left(\frac{T}{T_0}\right)^{5/2}\frac{p_0}{p}\right]
$$

La forma cuenta la física de un vistazo: calentar aumenta la entropía con el
exponente del calor específico a presión constante $c_p=\frac52Nk_B$ —no podía
ser otro, porque a presión fija el gas además se expande— y comprimir la
disminuye exactamente en el logaritmo de la compresión.

{{< /details >}}
