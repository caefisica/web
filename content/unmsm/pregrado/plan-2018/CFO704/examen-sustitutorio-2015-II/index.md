---
title: "Física Estadística: examen sustitutorio 2015-II"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2015-II"
author: "jaime-francisco-vento-flores"
original: "https://drive.google.com/file/d/199WI9il-T2jOKSgsWaFJd9SbD6pjVlRj/view"
date: 2026-12-22
draft: false
math: true
---

Fecha: 16 de diciembre de 2015.

## Problema 1

Para una banda elástica se encuentra experimentalmente que

$$
\left(\frac{\partial f}{\partial L}\right)_T=\frac{aT}{L_0}\left[1+2\left(\frac{L_0}L\right)^3\right],
\qquad
\left(\frac{\partial f}{\partial T}\right)_L=\frac{aL}{L_0}\left[1-\left(\frac{L_0}L\right)^3\right],
$$

donde $f$ es la tensión, $a$ es una constante y $L_0$ es la longitud de la banda
sin tensión.

1. Calcule $(\partial L/\partial T)_f$ y discuta su significado físico.
2. Halle la ecuación de estado y demuestre que $df$ es una diferencial exacta.

{{< details "Solución" >}}

Es el mismo problema 1 del
[examen parcial 2015-II](../examen-parcial-2015-ii/#problema-1), con $f$ en
lugar de $J$. Allí está el desarrollo.

**1.** La relación cíclica da

$$
\left(\frac{\partial L}{\partial T}\right)_f
=-\frac LT\,\frac{1-(L_0/L)^3}{1+2(L_0/L)^3}.
$$

Es negativa si $L>L_0$: la banda estirada se acorta al calentarse a tensión
constante.

**2.** Las dos derivadas cruzadas valen $\dfrac
a{L_0}\left[1+2\left(\dfrac{L_0}L\right)^3\right]$, así que $df$ es exacta. Al
integrar con $f(T,L_0)=0$,

$$f(T,L)=aT\left[\frac L{L_0}-\left(\frac{L_0}L\right)^2\right].$$

{{< /details >}}

## Problema 2

Para la distribución de Poisson $P_a(n)=\dfrac{a^n}{n!}\,e^{-a}$:

1. demuestre que está normalizada;
2. calcule el valor medio $\langle n\rangle$ y la varianza $\langle(\Delta
   n)^2\rangle=\langle n^2\rangle-\langle n\rangle^2$.

Recuerde que $\displaystyle\sum_{n=0}^\infty\frac{a^n}{n!}=e^a$.

{{< details "Solución" >}}

**1.**

$$\sum_{n=0}^\infty P_a(n)=e^{-a}\sum_{n=0}^\infty\frac{a^n}{n!}=e^{-a}e^a=1.$$

**2.** El término $n=0$ no aporta al valor medio:

$$
\langle n\rangle=e^{-a}\sum_{n=1}^\infty\frac{a^n}{(n-1)!}
=a\,e^{-a}\sum_{m=0}^\infty\frac{a^m}{m!}=a.
$$

Del mismo modo,

$$\langle n(n-1)\rangle=e^{-a}\sum_{n=2}^\infty\frac{a^n}{(n-2)!}=a^2,$$

y entonces $\langle n^2\rangle=a^2+a$. La varianza es

$$\langle(\Delta n)^2\rangle=a^2+a-a^2=a.$$

La media y la varianza son iguales.

{{< /details >}}

## Problema 3

La variable aleatoria $X$ tiene la densidad de probabilidad $P_X(x)=e^{-x}$, con
$0<x<\infty$.

1. Calcule $\langle x\rangle$.
2. Se eligen dos valores $x_1$ y $x_2$ de forma independiente. Calcule $\langle
   x_1+x_2\rangle$ y $\langle x_1x_2\rangle$.

{{< details "Solución" >}}

**1.** Al integrar por partes,

$$\langle x\rangle=\int_0^\infty x\,e^{-x}\,dx=1.$$

**2.** El valor medio de una suma es la suma de los valores medios:

$$\langle x_1+x_2\rangle=\langle x_1\rangle+\langle x_2\rangle=2.$$

Como los valores son independientes, la densidad conjunta es $e^{-x_1}e^{-x_2}$
y la integral se separa:

$$\langle x_1x_2\rangle=\langle x_1\rangle\langle x_2\rangle=1.$$

{{< /details >}}

## Problema 4

Un sistema tiene $N$ partículas independientes y localizadas (distinguibles).
Cada una puede estar en dos estados, con energía 0 o $\varepsilon>0$. La energía
total es $E$. Con la colectividad microcanónica, calcule:

1. el número de maneras de distribuir las partículas;
2. la entropía;
3. la entropía máxima;
4. la temperatura del sistema si su energía es $E$.

{{< details "Solución" >}}

**1.** El número de partículas excitadas es $n=E/\varepsilon$. Se eligen cuáles
son:

$$\Omega=\frac{N!}{n!\,(N-n)!}.$$

**2.** Con la aproximación de Stirling,

$$S=k_B\ln\Omega\approx k_B\left[N\ln N-n\ln n-(N-n)\ln(N-n)\right].$$

**3.** La derivada es

$$\frac{\partial S}{\partial n}=k_B\ln\frac{N-n}n,$$

y se anula en $n=N/2$, es decir, $E=N\varepsilon/2$. La entropía máxima es

$$S_{\text{máx}}=Nk_B\ln2.$$

**4.**

$$
\frac1T=\frac{\partial S}{\partial E}=\frac1\varepsilon\frac{\partial S}{\partial n}
=\frac{k_B}\varepsilon\ln\left(\frac{N\varepsilon}E-1\right),
$$

de donde

$$T=\frac\varepsilon{k_B\ln\left(N\varepsilon/E-1\right)}.$$

La temperatura es positiva si $E<N\varepsilon/2$. Para energías mayores hay más
partículas excitadas que en el estado de energía 0 y $T$ es negativa.

{{< /details >}}

## Problema 5

Resuelva el problema 4 con la colectividad canónica. Recuerde que

$$
Q=\sum_\mu e^{-\beta E_\mu},\qquad
U=\langle E_\mu\rangle=\frac{\sum_\mu E_\mu\,e^{-\beta E_\mu}}Q
=-\frac{\partial\ln Q}{\partial\beta}.
$$

{{< details "Solución" >}}

Las partículas son independientes y distinguibles, así que la función de
partición es el producto de las de cada una:

$$Q=\left(1+e^{-\beta\varepsilon}\right)^N.$$

La energía media es

$$U=-\frac{\partial\ln Q}{\partial\beta}=\frac{N\varepsilon}{e^{\beta\varepsilon}+1}.$$

Al despejar $\beta$ se recupera la temperatura del problema 4, con $E=U$:

$$\frac1T=\frac{k_B}\varepsilon\ln\left(\frac{N\varepsilon}U-1\right).$$

La entropía es

$$
S=k_B\ln Q+\frac UT
=Nk_B\left[\ln\left(1+e^{-\beta\varepsilon}\right)+\frac{\beta\varepsilon}{e^{\beta\varepsilon}+1}\right].
$$

Con $p=n/N=1/(e^{\beta\varepsilon}+1)$, esta expresión es $S=-Nk_B\left[p\ln
p+(1-p)\ln(1-p)\right]$, la misma del problema 4. Si $T\to\infty$, entonces
$p\to\frac12$ y $S\to Nk_B\ln2$, la entropía máxima.

Las dos colectividades dan el mismo resultado cuando $N$ es grande.

{{< /details >}}
