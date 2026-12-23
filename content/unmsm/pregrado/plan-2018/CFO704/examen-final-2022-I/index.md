---
title: "Física Estadística: examen final 2022-I"
layout: "exam"
exam: "Examen final"
semester: "2022-I"
author: "jaime-francisco-vento-flores"
original: "https://drive.google.com/file/d/1_O3a6GnQsNjyNOCHVatO2CHrmg2zLnC7/view"
date: 2026-12-22
draft: false
math: true
---

Segundo examen, 23 de agosto de 2022.

## Problema 1

Un sistema tiene $N$ átomos indistinguibles. Cada átomo puede estar en uno de
dos niveles de energía, $\varepsilon_0 = 0$ y $\varepsilon_1 = \varepsilon$, con
poblaciones $n_0$ y $n_1$. La energía del sistema es $U = n_0\varepsilon_0 +
n_1\varepsilon_1$. Use la colectividad microcanónica.

1. Encuentre la entropía en función de $U$.
2. Encuentre el calor específico $c(T)$ y haga un bosquejo de su gráfica.

{{< details "Solución" >}}

**1.** Con $U$ fija, las poblaciones quedan fijas: $n_1 = U/\varepsilon$ y
$n_0 = N - U/\varepsilon$. El número de maneras de repartir los átomos es

$$
\Omega = \frac{N!}{n_0!\,n_1!}
$$

Este conteo supone que los átomos son iguales pero ocupan sitios que se pueden
distinguir, como en un sólido. Con la aproximación de Stirling,

$$
S = k_B \ln\Omega = k_B\left[ N\ln N - \frac{U}{\varepsilon}\ln\frac{U}{\varepsilon} - \left(N - \frac{U}{\varepsilon}\right)\ln\left(N - \frac{U}{\varepsilon}\right)\right]
$$

**2.** La temperatura sale de la derivada de la entropía:

$$
\frac{1}{T} = \frac{\partial S}{\partial U}
= \frac{k_B}{\varepsilon}\ln\frac{N\varepsilon - U}{U}
\quad\Rightarrow\quad U = \frac{N\varepsilon}{e^{\varepsilon/k_BT}+1}
$$

Con $x = \varepsilon/k_BT$, el calor específico por átomo es

$$
c = \frac{1}{N}\frac{\partial U}{\partial T}
= k_B\, \frac{x^2 e^x}{(e^x+1)^2}
$$

A temperatura baja $c \approx k_B x^2 e^{-x}$ tiende a cero. A temperatura alta
$c \approx k_B x^2/4$ también tiende a cero, porque los dos niveles ya están
igual de poblados. En medio hay un máximo, llamado anomalía de Schottky: $c =
0.439\,k_B$ en $k_BT = 0.417\,\varepsilon$.

{{< svg src="calor-dos-niveles.typ" alt="Calor específico de un sistema de dos niveles: parte de cero, sube hasta 0.44 k_B cerca de k_B T = 0.42 ε y decae a temperatura alta" >}}

{{< /details >}}

## Problema 2

En la colectividad canónica, la desviación cuadrática media de la energía es

$$
\langle(\Delta E_j)^2\rangle = \langle E_j^2\rangle - \langle E_j\rangle^2
= \frac{1}{Z}\sum_j E_j^2 e^{-\beta E_j} - \left[\frac{1}{Z}\sum_j E_j e^{-\beta E_j}\right]^2
$$

1. Muestre que $\langle(\Delta E_j)^2\rangle =
   \frac{\partial}{\partial\beta}\left[\frac{1}{Z}\frac{\partial
   Z}{\partial\beta}\right] = -\frac{\partial\langle
   E_j\rangle}{\partial\beta}$.
2. Muestre que, para el gas ideal clásico con $\langle E_j\rangle = U = Nu$,

$$
\frac{\sqrt{\langle(\Delta E_j)^2\rangle}}{\langle E_j\rangle}
= \frac{\sqrt{N k_B T^2 c_v}}{U} \sim \frac{1}{\sqrt{N}}
$$

{{< details "Solución" >}}

**1.** Partimos de $Z = \sum_j e^{-\beta E_j}$. Sus derivadas son

$$
\frac{\partial Z}{\partial\beta} = -\sum_j E_j e^{-\beta E_j}, \qquad
\frac{\partial^2 Z}{\partial\beta^2} = \sum_j E_j^2 e^{-\beta E_j}
$$

Entonces $\langle E_j\rangle = -\frac{1}{Z}\frac{\partial Z}{\partial\beta}$ y
$\langle E_j^2\rangle = \frac{1}{Z}\frac{\partial^2 Z}{\partial\beta^2}$. Al
derivar el cociente,

$$
\frac{\partial}{\partial\beta}\left[\frac{1}{Z}\frac{\partial Z}{\partial\beta}\right]
= \frac{1}{Z}\frac{\partial^2 Z}{\partial\beta^2} - \frac{1}{Z^2}\left(\frac{\partial Z}{\partial\beta}\right)^2
= \langle E_j^2\rangle - \langle E_j\rangle^2
$$

El corchete es $-\langle E_j\rangle$, así que también vale $-\partial\langle
E_j\rangle/\partial\beta$.

**2.** Como $\beta = 1/k_BT$, se tiene $\frac{\partial}{\partial\beta} =
-k_BT^2\frac{\partial}{\partial T}$. Por tanto

$$
\langle(\Delta E_j)^2\rangle = k_BT^2\left(\frac{\partial U}{\partial T}\right)_V
= N k_B T^2 c_v
$$

Al dividir la raíz entre $U = Nu$,

$$
\frac{\sqrt{N k_BT^2 c_v}}{N u} = \frac{1}{\sqrt{N}}\,\frac{\sqrt{k_BT^2c_v}}{u}
$$

En un gas ideal $u$ y $c_v$ no dependen de $N$, así que el cociente va como
$1/\sqrt{N}$. Para el gas monoatómico, $u = \frac{3}{2}k_BT$ y $c_v =
\frac{3}{2}k_B$ dan $\sqrt{2/(3N)}$. Con $N \sim 10^{23}$ la fluctuación
relativa es del orden de $10^{-12}$. Por eso las colectividades canónica y
microcanónica dan los mismos resultados para un sistema macroscópico.

{{< /details >}}

## Problema 3

Un sistema de $N$ partículas clásicas que no interactúan está en contacto con un
reservorio a temperatura $T$. Cada partícula puede tener energía $0$,
$\varepsilon$ o $3\varepsilon$. Use la colectividad canónica.

1. Encuentre la función de partición $Z$.
2. Encuentre la energía por partícula $u(T)$. Haga un bosquejo e indique los
   límites $T \to 0$ y $T \to \infty$.
3. Haga un bosquejo de la entropía por partícula $s(T)$.
4. Haga un bosquejo del calor específico $c(T)$.

{{< details "Solución" >}}

Usamos $x = \varepsilon/k_BT$.

**1.** Las partículas no interactúan, así que $Z$ es un producto:

$$
Z = z^N, \qquad z = 1 + e^{-x} + e^{-3x}
$$

Si las partículas no se pueden distinguir, hay que dividir entre $N!$. Eso no
cambia $u$ ni $c$.

**2.** De $u = -\partial\ln z/\partial\beta$,

$$
u = \varepsilon\, \frac{e^{-x} + 3e^{-3x}}{1 + e^{-x} + e^{-3x}}
$$

Si $T \to 0$, todas las partículas están en el nivel más bajo y $u \to 0$. Si $T
\to \infty$, los tres niveles tienen la misma probabilidad y $u \to
(0+1+3)\varepsilon/3 = 4\varepsilon/3$.

**3.** De $F = -Nk_BT\ln z$ y $s = (u-f)/T$,

$$
s = k_B\ln z + \frac{u}{T}
$$

Los límites son $s \to 0$ para $T \to 0$ y $s \to k_B\ln 3$ para $T \to \infty$.

**4.** Al derivar $u$ respecto a $T$,

$$
c = k_B x^2\, \frac{e^{-x} + 9e^{-3x} + 4e^{-4x}}{(1 + e^{-x} + e^{-3x})^2}
$$

Tiende a cero en los dos límites. Su máximo es $0.495\,k_B$ en $k_BT =
0.579\,\varepsilon$.

{{< svg src="tres-niveles.typ" alt="Tres gráficas contra k_B T/ε: la energía sube de 0 hacia 4/3, la entropía sube de 0 hacia ln 3 y el calor específico tiene un máximo de 0.495 cerca de 0.58" >}}

{{< /details >}}

## Problema 4

Un sistema tiene $N$ osciladores en una dimensión con hamiltoniano

$$
H = \sum_{i=1}^{N}\left[\frac{p_i^2}{2m} + \frac{1}{2}m\omega^2 x_i^n\right]
$$

donde $n$ es un número par positivo. Encuentre la capacidad calorífica.

{{< details "Solución" >}}

La función de partición de un oscilador es

$$
z = \frac{1}{h}\int_{-\infty}^{\infty} e^{-\beta p^2/2m}\,dp
\int_{-\infty}^{\infty} e^{-\beta m\omega^2x^n/2}\,dx
$$

Solo importa cómo depende de $\beta$. En la primera integral ponemos $p =
\beta^{-1/2}\,q$ y sale un factor $\beta^{-1/2}$. En la segunda ponemos $x =
\beta^{-1/n}\,y$ y sale $\beta^{-1/n}$. Lo que queda no depende de la
temperatura. Las integrales convergen porque $n$ es par y positivo. Entonces

$$
z = A\,\beta^{-(1/2+1/n)}
$$

$$
U = -N\frac{\partial\ln z}{\partial\beta}
= N k_BT\left(\frac{1}{2}+\frac{1}{n}\right), \qquad
C = N k_B\left(\frac{1}{2}+\frac{1}{n}\right)
$$

Para $n = 2$ se recupera el oscilador armónico, $C = Nk_B$. Si $n$ es muy
grande, el potencial se parece a una caja y queda solo la parte cinética, $C \to
Nk_B/2$.

{{< /details >}}
