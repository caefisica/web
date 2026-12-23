---
title: "Geofísica General: práctica dirigida 1, 2022-II"
layout: "exam"
exam: "Práctica dirigida 1"
semester: "2022-II"
author: "oscar-rolando-baltuano-elias"
original: "https://drive.google.com/file/d/1e6LSXaz93jYbM9HmjHZYYwPpveFFKHnZ/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Deducir el modelo de atmósfera estándar internacional (ISA) para la troposfera:

$$
P_{ISA}(z) = P_0\left(1 - \frac{\delta}{T_0}z\right)^{g/\delta R_s}
$$

A partir de la ley de gases ideales:

$$
P = \rho R_s T
$$

Donde $\rho$ es la densidad y $R_s$ es la constante específica del aire seco.
Considerando:

$$
\frac{dP}{dz} = -\rho g
$$

$$
T = T_0 + \delta z
$$

**Nota:** la fórmula pedida corresponde a una temperatura que baja con la
altura, $T = T_0 - \delta z$ con $\delta \gt 0$. El signo más del enunciado es
una errata.

{{< details "Solución" >}}

De la ley de gases ideales, $\rho = P/(R_s T)$. Al reemplazarla en la ecuación
hidrostática queda una ecuación de variables separables:

$$
\frac{dP}{P} = -\frac{g}{R_s}\,\frac{dz}{T_0 - \delta z}
$$

Integramos desde el suelo, donde $P = P_0$, hasta la altura $z$, con $g$
constante:

$$
\ln\frac{P}{P_0} = \frac{g}{\delta R_s}\,\ln\frac{T_0 - \delta z}{T_0}
$$

Al tomar la exponencial resulta

$$
P_{ISA}(z) = P_0\left(1 - \frac{\delta}{T_0}z\right)^{g/\delta R_s}
$$

Cuando $\delta \to 0$ la atmósfera es isotérmica y se recupera $P =
P_0\,e^{-gz/R_sT_0}$.

{{< /details >}}

## Problema 2

Considerando el modelo de atmósfera estándar internacional (ISA) para la
troposfera, representar gráficamente la variación de la presión con la altura
($P_0 = 101\ \text{kPa}$, $\delta = 6{,}5\ \text{K/km}$, $T_0 = 288\ \text{K}$,
$R_s = 287{,}06\ \text{J/(kg·K)}$).

{{< details "Solución" >}}

Con $g = 9{,}81\ \text{m/s}^2$ el exponente es

$$
n = \frac{g}{\delta R_s} = \frac{9{,}81}{(0{,}0065)(287{,}06)} = 5{,}26
$$

y la altura característica es $T_0/\delta = 44{,}3\ \text{km}$. Entonces

$$
P(z) = 101\left(1 - \frac{z}{44{,}3\ \text{km}}\right)^{5{,}26}\ \text{kPa}
$$

| Altura (km) | Presión (kPa) |
| ----------- | ------------- |
| 0           | 101,0         |
| 2           | 79,2          |
| 4           | 61,4          |
| 6           | 47,0          |
| 8           | 35,5          |
| 10          | 26,3          |
| 11          | 22,5          |

{{< svg src="presion.typ" alt="Curva de la presión en kilopascales contra la altura en kilómetros, de 0 a 11 km. Baja desde 101 kPa en el suelo hasta unos 22,5 kPa a 11 km y pasa por la mitad del valor inicial cerca de 5,5 km." >}}

El modelo de la troposfera vale hasta unos 11 km de altura.

{{< /details >}}

## Problema 3

Estimar la masa total de la atmósfera.

{{< details "Solución" >}}

La presión en el suelo es el peso de la columna de aire por unidad de área. Al
integrar la ecuación hidrostática desde el suelo hasta donde la presión se
anula:

$$
P_0 = \int_0^{\infty}\rho g\,dz \approx g\,\frac{M}{4\pi R^2}
$$

Casi todo el aire está en los primeros 30 km, una altura mucho menor que el
radio terrestre, así que podemos tomar constantes $g$ y el área. Con $R =
6{,}37\times 10^6\ \text{m}$:

$$
M = \frac{4\pi R^2 P_0}{g} = \frac{4\pi(6{,}37\times 10^6)^2(1{,}01\times 10^5)}{9{,}81} \approx 5{,}2\times 10^{18}\ \text{kg}
$$

Es cerca de una millonésima de la masa de la Tierra.

{{< /details >}}

## Problema 4

Determinar a qué altitud la presión y la densidad se hacen la mitad del valor en
el suelo ($P_0$).

{{< details "Solución" >}}

Usamos los datos del [problema 2](#problema-2), con $n = g/(\delta R_s) =
5{,}26$ y $T_0/\delta = 44{,}3\ \text{km}$.

**Presión.** De $P/P_0 = (1 - \delta z/T_0)^n = 1/2$:

$$
z_P = \frac{T_0}{\delta}\left(1 - 2^{-1/n}\right) = 44{,}3\,(1 - 0{,}876) = 5{,}47\ \text{km}
$$

**Densidad.** Como $\rho = P/(R_s T)$, la densidad lleva una potencia menos:

$$
\frac{\rho}{\rho_0} = \left(1 - \frac{\delta z}{T_0}\right)^{n-1}
$$

$$
z_\rho = \frac{T_0}{\delta}\left(1 - 2^{-1/(n-1)}\right) = 44{,}3\,(1 - 0{,}850) = 6{,}66\ \text{km}
$$

La densidad baja más despacio que la presión porque el aire de arriba está más
frío.

{{< /details >}}
