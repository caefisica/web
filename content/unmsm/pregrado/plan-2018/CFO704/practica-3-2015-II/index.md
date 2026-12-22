---
title: "Física Estadística: práctica calificada 3, 2015-II"
layout: "exam"
exam: "Práctica calificada 3"
semester: "2015-II"
author: "jaime-francisco-vento-flores"
date: 2026-12-22
draft: false
math: true
---

Práctica del 2 de diciembre de 2015.

## Problema 1

El hamiltoniano para un gas ideal clásico de $N$ átomos está dado por

$$
H=p_1^2+p_2^2+\cdots+p_{3N}^2
$$

donde se han elegido unidades tales que $2m=1$.

- (a) Demuestre que el volumen del espacio de fase es
  $\Gamma(E,V)=K_0V^N\Sigma_n(\sqrt E)$, donde $K_0$ es una constante, y $n=3N$.
- (b) Calcule $\Sigma_n$, y obtenga la entropía $S(E,V)$. Verifique que
  concuerda con los resultados de la termodinámica.

{{< details "Solución" >}}

**(a) Volumen del espacio de fase.** Se cuentan los estados con $H\le E$. El
hamiltoniano no depende de las posiciones:

$$
\Gamma(E,V)=K_0\int d^{3N}q\int_{H\le E}d^{3N}p=K_0V^N\int_{p_1^2+\cdots+p_{3N}^2\le E}d^{3N}p
$$

La última integral es el volumen $\Sigma_n(R)$ de una esfera de radio $R=\sqrt
E$ en $n=3N$ dimensiones. La constante $K_0$ fija el volumen de una celda del
espacio de fase. Para partículas idénticas, $K_0=1/(N!\,h^{3N})$.

**(b) Volumen de la esfera.** Por dimensiones, $\Sigma_n(R)=C_nR^n$. Para hallar
$C_n$ se integra una gaussiana de dos maneras. En coordenadas cartesianas,

$$
\int e^{-(x_1^2+\cdots+x_n^2)}d^nx=\pi^{n/2}
$$

En capas esféricas, con $d\Sigma_n=nC_nR^{n-1}dR$,

$$
nC_n\int_0^\infty R^{n-1}e^{-R^2}dR=C_n\left(\frac n2\right)!
$$

Al igualar,

$$
\Sigma_n(R)=\frac{\pi^{n/2}}{(n/2)!}R^n,\qquad\Gamma(E,V)=K_0V^N\frac{(\pi E)^{3N/2}}{(3N/2)!}
$$

**Entropía.** Con $S=k_B\ln\Gamma$ y la fórmula de Stirling,
$\ln(3N/2)!\approx\frac{3N}{2}\ln\frac{3N}{2}-\frac{3N}{2}$,

$$
S(E,V)=Nk_B\ln\left[V\left(\frac{2\pi E}{3N}\right)^{3/2}\right]+\frac32Nk_B+k_B\ln K_0
$$

Con $K_0=1/(N!\,h^{3N})$ resulta la ecuación de Sackur y Tetrode, que es
extensiva:

$$
S=Nk_B\left\{\ln\left[\frac VN\left(\frac{2\pi E}{3Nh^2}\right)^{3/2}\right]+\frac52\right\}
$$

**Comparación con la termodinámica.** Las derivadas de $S$ dan los resultados
del gas ideal monoatómico:

$$
\frac1T=\left(\frac{\partial S}{\partial E}\right)_V=\frac{3Nk_B}{2E}\quad\Longrightarrow\quad E=\frac32Nk_BT
$$

$$
\frac pT=\left(\frac{\partial S}{\partial V}\right)_E=\frac{Nk_B}{V}\quad\Longrightarrow\quad pV=Nk_BT
$$

{{< /details >}}

## Problema 2

Si ponemos el gas ideal en un potencial externo tipo oscilador armónico, el
hamiltoniano es

$$
H=q_1^2+q_2^2+\cdots+q_{3N}^2+p_1^2+p_2^2+\cdots+p_{3N}^2
$$

en unidades especiales $2m=1$ y $\frac12k=1$.

- (a) Demuestre que el volumen del espacio de fase es
  $\Gamma(E,V)=K_1\Sigma_n(\sqrt E)$, donde $K_1$ es una constante, y $n=6N$.
- (b) Calcule $\Sigma_n$, y obtenga la entropía $S(E,V)$.

{{< details "Solución" >}}

**(a) Volumen del espacio de fase.** Las $3N$ coordenadas y los $3N$ momentos
entran del mismo modo en $H$. La condición $H\le E$ describe una esfera de radio
$\sqrt E$ en $n=6N$ dimensiones:

$$
\Gamma=K_1\int_{H\le E}d^{3N}q\,d^{3N}p=K_1\Sigma_{6N}(\sqrt E)
$$

El potencial confina a los átomos. Si el recipiente es mucho mayor que la región
que ocupan, el resultado no depende de $V$.

**(b) Entropía.** Con la fórmula del problema 1,
$\Sigma_n(R)=\pi^{n/2}R^n/(n/2)!$, y $n=6N$,

$$
\Sigma_{6N}(\sqrt E)=\frac{(\pi E)^{3N}}{(3N)!}
$$

Con la fórmula de Stirling,

$$
S=k_B\ln\Gamma=3Nk_B\left[\ln\frac{\pi E}{3N}+1\right]+k_B\ln K_1
$$

**Comprobación.** De $1/T=\partial S/\partial E=3Nk_B/E$ se obtiene $E=3Nk_BT$.
Es el valor del teorema de equipartición: $6N$ términos cuadráticos, cada uno
con energía media $\frac12k_BT$.

{{< /details >}}

## Problema 3

La distribución de Maxwell-Boltzmann se define como

$$
f(q)=Ce^{-\beta p^2/2m}
$$

De la condición de normalización igual a $n=N/V$, demuestre que la constante $C$
viene dada por

$$
C=\frac NV\left(\frac{\beta}{2\pi m}\right)^{3/2}
$$

donde $\beta=1/k_BT$.

**Nota:** la copia escribe $f(q)$, pero la función depende del momento $p$.

{{< details "Solución" >}}

La integral de $f$ sobre todos los momentos debe dar la densidad de partículas:

$$
\frac NV=\int f\,d^3p=C\left(\int_{-\infty}^{\infty}e^{-\beta p_x^2/2m}dp_x\right)^3
$$

Las tres componentes dan la misma integral gaussiana, $\sqrt{2\pi m/\beta}$.
Entonces

$$
\frac NV=C\left(\frac{2\pi m}{\beta}\right)^{3/2}\quad\Longrightarrow\quad C=\frac NV\left(\frac{\beta}{2\pi m}\right)^{3/2}
$$

{{< /details >}}

## Problema 4

La energía de los átomos individuales en un gas fluctúa alrededor de un valor
promedio $\frac32k_BT$ a causa de sus colisiones.

- (a) Verifique esto calculando $\langle\varepsilon\rangle$, el valor promedio
  de $\varepsilon=p^2/2m$, con respecto a la distribución de Maxwell-Boltzmann,
  $f(q)=Ce^{-\beta p^2/2m}$.
- (b) Demuestre que
  $\langle\varepsilon^2\rangle-\langle\varepsilon\rangle^2=\frac32(k_BT)^2$.

{{< details "Solución" >}}

Se define la integral

$$
Z(\beta)=\int e^{-\beta p^2/2m}d^3p=\left(\frac{2\pi m}{\beta}\right)^{3/2}
$$

La constante $C$ se cancela en los promedios, y cada factor $\varepsilon$ sale
de una derivada respecto de $\beta$.

**(a) Valor promedio.**

$$
\langle\varepsilon\rangle=\frac{\int\varepsilon f\,d^3p}{\int f\,d^3p}=-\frac1Z\frac{dZ}{d\beta}=\frac{3}{2\beta}=\frac32k_BT
$$

**(b) Fluctuación.** La segunda derivada da

$$
\langle\varepsilon^2\rangle=\frac1Z\frac{d^2Z}{d\beta^2}=\frac32\cdot\frac52\cdot\frac{1}{\beta^2}=\frac{15}{4}(k_BT)^2
$$

$$
\langle\varepsilon^2\rangle-\langle\varepsilon\rangle^2=\left(\frac{15}{4}-\frac94\right)(k_BT)^2=\frac32(k_BT)^2
$$

La fluctuación relativa de un solo átomo es grande, $\sqrt{2/3}\approx0{,}82$.
Para la energía total de $N$ átomos independientes baja como $1/\sqrt N$.

{{< /details >}}
