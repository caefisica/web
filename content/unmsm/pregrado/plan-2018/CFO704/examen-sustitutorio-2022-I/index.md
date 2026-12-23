---
title: "Física Estadística: examen sustitutorio 2022-I"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2022-I"
author: "jaime-francisco-vento-flores"
original: "https://drive.google.com/file/d/1cyWSWaNMpuSG22uy9ZHZ2s0OFGLAEMw5/view"
date: 2026-12-22
draft: false
math: true
---

31 de agosto de 2022.

## Problema 1

Los experimentos con una banda elástica dan

$$
\left(\frac{\partial J}{\partial L}\right)_T
= \frac{aT}{L_0}\left[1 + 2\left(\frac{L_0}{L}\right)^3\right], \qquad
\left(\frac{\partial J}{\partial T}\right)_L
= \frac{aL}{L_0}\left[1 - \left(\frac{L_0}{L}\right)^3\right]
$$

donde $J$ es la tensión, $a = 1.0\times10^3$ dinas/K y $L_0 = 0.5$ m es la
longitud de la banda sin tensión. La masa de la banda es fija.

1. Calcule $(\partial L/\partial T)_J$ y explique su significado físico.
2. Encuentre la ecuación de estado y muestre que $dJ$ es una diferencial exacta.
3. La capacidad calorífica a longitud constante es $C_L = 1.0$ J/K. Encuentre el
   trabajo necesario para estirar la banda de forma reversible y adiabática
   hasta 1 m. Al inicio la banda no tiene tensión y está a $T = 290$ K. ¿Cuánto
   cambia la temperatura?

{{< details "Solución" >}}

**1.** De la relación cíclica $\left(\frac{\partial L}{\partial
T}\right)_J\left(\frac{\partial T}{\partial J}\right)_L\left(\frac{\partial
J}{\partial L}\right)_T = -1$,

$$
\left(\frac{\partial L}{\partial T}\right)_J
= -\frac{(\partial J/\partial T)_L}{(\partial J/\partial L)_T}
= -\frac{L}{T}\,\frac{1-(L_0/L)^3}{1+2(L_0/L)^3}
$$

Si la banda está estirada ($L > L_0$), la derivada es negativa: al calentarla
con la tensión fija, la banda se encoge. Es lo contrario de lo que hace la
mayoría de los sólidos.

**2.** Las derivadas cruzadas coinciden:

$$
\frac{\partial}{\partial T}\left(\frac{\partial J}{\partial L}\right)_T
= \frac{a}{L_0}\left[1+2\left(\frac{L_0}{L}\right)^3\right]
= \frac{\partial}{\partial L}\left(\frac{\partial J}{\partial T}\right)_L
$$

Por eso $dJ$ es exacta. Integramos la segunda derivada en $T$. La función de $L$
que queda es constante, porque la primera derivada ya se cumple, y vale cero
porque $J = 0$ en $L = L_0$:

$$
J = aT\left[\frac{L}{L_0} - \left(\frac{L_0}{L}\right)^2\right]
$$

**3.** Primero vemos de qué depende la energía. Con $dU = T\,dS + J\,dL$ y la
relación de Maxwell $(\partial S/\partial L)_T = -(\partial J/\partial T)_L$,

$$
\left(\frac{\partial U}{\partial L}\right)_T
= J - T\left(\frac{\partial J}{\partial T}\right)_L = 0
$$

La energía depende solo de $T$, así que $dU = C_L\,dT$. En el proceso adiabático
$dU = J\,dL$. Con $\lambda = L/L_0$,

$$
C_L\frac{dT}{T} = aL_0\left(\lambda - \frac{1}{\lambda^2}\right)d\lambda
$$

La integral de $\lambda = 1$ a $\lambda = 2$ es $\frac{3}{2} - \frac{1}{2} = 1$.
En unidades del SI, $a = 1.0\times10^{-2}$ N/K y $aL_0 = 5.0\times10^{-3}$ J/K.
Entonces

$$
\ln\frac{T_f}{T_i} = \frac{aL_0}{C_L} = 0.005, \qquad
\Delta T = 290\,(e^{0.005} - 1) = 1.45\ \text{K}
$$

$$
W = C_L\,\Delta T = 1.45\ \text{J}
$$

La banda se calienta 1.45 K al estirarla.

{{< /details >}}

## Problema 2

La ecuación fundamental de un sistema es

$$
U = \left(\frac{v_0\theta}{R}\right)\frac{S^2}{V}\,e^{S/NR}
$$

Muestre que es homogénea de primer orden y encuentre las tres ecuaciones de
estado.

{{< details "Solución" >}}

Al cambiar $S$, $V$, $N$ por $\lambda S$, $\lambda V$, $\lambda N$, el exponente
$S/NR$ no cambia y $S^2/V$ queda multiplicado por $\lambda$:

$$
U(\lambda S, \lambda V, \lambda N) = \lambda\, U(S,V,N)
$$

De $dU = T\,dS - p\,dV + \mu\,dN$,

$$
T = \left(\frac{\partial U}{\partial S}\right)_{V,N}
= \frac{v_0\theta}{R}\,\frac{S}{V}\left(2 + \frac{S}{NR}\right)e^{S/NR}
$$

$$
p = -\left(\frac{\partial U}{\partial V}\right)_{S,N}
= \frac{v_0\theta}{R}\,\frac{S^2}{V^2}\,e^{S/NR} = \frac{U}{V}
$$

$$
\mu = \left(\frac{\partial U}{\partial N}\right)_{S,V}
= -\frac{v_0\theta}{R^2}\,\frac{S^3}{V N^2}\,e^{S/NR}
$$

La relación de Euler $U = TS - pV + \mu N$ sirve de comprobación. En unidades de
$U$, los tres términos son $2 + S/NR$, $-1$ y $-S/NR$, que suman 1.

{{< /details >}}

## Problema 3

Un sistema tiene $N$ partículas clásicas que no interactúan. Cada una puede
tener energía $0$, $\varepsilon$ o $3\varepsilon$. Haciendo uso de la
colectividad microcanónica, encuentre $u(T)$, $s(T)$ y $c(T)$. Haga un bosquejo
de cada una e indique sus límites.

{{< details "Solución" >}}

Sean $n_0$, $n_1$ y $n_2$ las poblaciones de los tres niveles. El número de
microestados de una configuración es

$$
\Omega = \frac{N!}{n_0!\,n_1!\,n_2!}
$$

Buscamos la configuración más probable, con dos restricciones: $\sum n_i = N$ y
$\sum n_i\varepsilon_i = U$. Con Stirling y los multiplicadores $\alpha$ y
$\beta$,

$$
\frac{\partial}{\partial n_i}\left[\ln\Omega - \alpha\sum_j n_j - \beta\sum_j n_j\varepsilon_j\right] = -\ln n_i - \alpha - \beta\varepsilon_i = 0
$$

(las constantes se absorben en $\alpha$). Al normalizar,

$$
\frac{n_i}{N} = \frac{e^{-\beta\varepsilon_i}}{z}, \qquad
z = 1 + e^{-\beta\varepsilon} + e^{-3\beta\varepsilon}
$$

La entropía es

$$
S = -k_B\sum_i n_i\ln\frac{n_i}{N} = k_B\left(N\ln z + \beta U\right)
$$

Como $\partial(N\ln z)/\partial\beta = -U$, queda $dS = k_B\beta\,dU$. Entonces
$\beta = 1/k_BT$. Con $x = \varepsilon/k_BT$,

$$
u = \varepsilon\,\frac{e^{-x}+3e^{-3x}}{1+e^{-x}+e^{-3x}}, \qquad
s = k_B\ln z + \frac{u}{T}
$$

$$
c = k_Bx^2\,\frac{e^{-x}+9e^{-3x}+4e^{-4x}}{(1+e^{-x}+e^{-3x})^2}
$$

| Límite       | $u$              | $s$        | $c$ |
| ------------ | ---------------- | ---------- | --- |
| $T\to0$      | 0                | 0          | 0   |
| $T\to\infty$ | $4\varepsilon/3$ | $k_B\ln 3$ | 0   |

{{< svg src="../examen-final-2022-I/tres-niveles.typ" alt="Tres gráficas contra k_B T/ε: la energía sube de 0 hacia 4/3, la entropía sube de 0 hacia ln 3 y el calor específico tiene un máximo de 0.495 cerca de 0.58" >}}

Son los mismos resultados que da la colectividad canónica en el
[examen final 2022-I](../examen-final-2022-i/#problema-3).

{{< /details >}}

## Problema 4

Un gas ideal tiene $N$ átomos «rojos», $N$ átomos «azules» y $N$ átomos
«verdes», todos de masa $m$. Los átomos del mismo color son indistinguibles. Los
de colores diferentes se pueden distinguir.

1. Use la colectividad canónica para calcular la entropía del gas.
2. Calcule la entropía de un gas de $3N$ átomos rojos. ¿Es diferente de la
   entropía de la mezcla? ¿En cuánto?

{{< details "Solución" >}}

Sea $\lambda = h/\sqrt{2\pi mk_BT}$. La función de partición de un átomo es
$V/\lambda^3$.

**1.** Solo se dividen las permutaciones entre átomos del mismo color:

$$
Z = \left[\frac{1}{N!}\left(\frac{V}{\lambda^3}\right)^N\right]^3
$$

Con Stirling, $F = -k_BT\ln Z = -3Nk_BT\left[\ln\frac{V}{N\lambda^3} +
1\right]$. De $S = -(\partial F/\partial T)_{V,N}$ y $\lambda \propto T^{-1/2}$,

$$
S_\text{mezcla} = 3Nk_B\left[\ln\frac{V}{N\lambda^3} + \frac{5}{2}\right]
$$

**2.** Ahora los $3N$ átomos son indistinguibles y $Z =
\frac{1}{(3N)!}\left(\frac{V}{\lambda^3}\right)^{3N}$. Entonces

$$
S_\text{rojos} = 3Nk_B\left[\ln\frac{V}{3N\lambda^3} + \frac{5}{2}\right]
$$

Sí es diferente. La mezcla tiene más entropía:

$$
S_\text{mezcla} - S_\text{rojos} = 3Nk_B\ln 3
$$

Es la entropía de mezcla: cada uno de los $3N$ átomos puede ser de cualquiera de
los tres colores.

{{< /details >}}
