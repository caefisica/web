---
title: "Cálculo II: práctica calificada 1, 2021-0 (Sotelo)"
layout: "exam"
exam: "Práctica calificada 1 (Sotelo)"
semester: "2021-0"
author: "alfredo-sotelo-pejerrey"
original: "https://drive.google.com/file/d/19Kgonht36Vws7Tv58FVzjJOuQd0CDYAJ/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(3 puntos cada una) Calcule las siguientes integrales:

**a)** $\displaystyle \int \sqrt{x+2}\,\ln\left(\sqrt{x+2}\right) dx$

**b)** $\displaystyle \int \tan^7 x\,\sec^5 x\,dx$

**c)** $\displaystyle \int \frac{x+2}{(x^2+x+1)^2}\,dx$

**d)** $\displaystyle \int \operatorname{senh}^4 x\,dx$

**e)** $\displaystyle \int \frac{1}{1+\tan x}\,dx$

{{< details "Solución" >}}

**a)** Se escribe $\ln\sqrt{x+2} = \frac{1}{2}\ln(x+2)$ y se cambia $w = x+2$.
Por partes, con $u = \ln w$ y $dv = \sqrt{w}\,dw$:

$$
\frac{1}{2}\int \sqrt{w}\,\ln w\,dw = \frac{1}{3}w^{3/2}\ln w - \frac{1}{3}\int \sqrt{w}\,dw = \frac{1}{3}w^{3/2}\ln w - \frac{2}{9}w^{3/2} + C
$$

$$
\int \sqrt{x+2}\,\ln\sqrt{x+2}\,dx = \frac{(x+2)^{3/2}}{9}\left[3\ln(x+2) - 2\right] + C
$$

**b)** Se separa $\sec x\tan x\,dx = du$, con $u = \sec x$ y $\tan^6 x =
(u^2-1)^3$:

$$
\int (u^2-1)^3 u^4\,du = \int (u^{10} - 3u^8 + 3u^6 - u^4)\,du
$$

$$
\int \tan^7 x\,\sec^5 x\,dx = \frac{\sec^{11}x}{11} - \frac{\sec^9 x}{3} + \frac{3\sec^7 x}{7} - \frac{\sec^5 x}{5} + C
$$

**c)** Se separa el numerador: $x + 2 = \frac{1}{2}(2x+1) + \frac{3}{2}$. La
primera parte es inmediata:

$$
\frac{1}{2}\int \frac{2x+1}{(x^2+x+1)^2}\,dx = -\frac{1}{2(x^2+x+1)}
$$

Para la segunda, $x^2+x+1 = w^2 + \frac{3}{4}$, con $w = x + \frac{1}{2}$, y se
usa

$$
\int \frac{dw}{(w^2+m^2)^2} = \frac{w}{2m^2(w^2+m^2)} + \frac{1}{2m^3}\arctan\frac{w}{m}
$$

Con $m = \frac{\sqrt{3}}{2}$, al multiplicar por $\frac{3}{2}$ se obtiene

$$
\frac{3}{2}\int \frac{dw}{(w^2+m^2)^2} = \frac{2x+1}{2(x^2+x+1)} + \frac{2}{\sqrt{3}}\arctan\frac{2x+1}{\sqrt{3}}
$$

La suma de las dos partes es

$$
\int \frac{x+2}{(x^2+x+1)^2}\,dx = \frac{x}{x^2+x+1} + \frac{2}{\sqrt{3}}\arctan\frac{2x+1}{\sqrt{3}} + C
$$

**d)** Con $\operatorname{senh}^2 x = \frac{1}{2}(\cosh 2x - 1)$ y $\cosh^2 2x =
\frac{1}{2}(\cosh 4x + 1)$:

$$
\operatorname{senh}^4 x = \frac{\cosh 4x}{8} - \frac{\cosh 2x}{2} + \frac{3}{8}
$$

$$
\int \operatorname{senh}^4 x\,dx = \frac{\operatorname{senh} 4x}{32} - \frac{\operatorname{senh} 2x}{4} + \frac{3x}{8} + C
$$

**e)** Se escribe el integrando con seno y coseno, y se separa el numerador:

$$
\frac{1}{1+\tan x} = \frac{\cos x}{\cos x + \operatorname{sen} x} = \frac{1}{2}\left[1 + \frac{\cos x - \operatorname{sen} x}{\cos x + \operatorname{sen} x}\right]
$$

En la última fracción el numerador es la derivada del denominador:

$$
\int \frac{dx}{1+\tan x} = \frac{1}{2}\left(x + \ln|\cos x + \operatorname{sen} x|\right) + C
$$

{{< /details >}}

## Problema 2

(2 puntos) Analice cómo evaluar la siguiente integral sin usar el método de
fracciones parciales:

$$
\int \frac{x}{(x^2+5)^2}\,dx
$$

{{< details "Solución" >}}

El numerador es, salvo un factor, la derivada de $x^2+5$. Basta el cambio $u =
x^2+5$, con $du = 2x\,dx$:

$$
\int \frac{x}{(x^2+5)^2}\,dx = \frac{1}{2}\int \frac{du}{u^2} = -\frac{1}{2(x^2+5)} + C
$$

{{< /details >}}

## Problema 3

(3 puntos) Se ha estimado que dentro de $t$ años, a partir del año 2007, la
población de una determinada ciudad cambia a una razón dada por
$\dfrac{1}{4t^2+1}$ miles de personas por año. Si la población en el 2007 era de
318 140 personas, ¿cuál será la población en el año 2019?

{{< details "Solución" >}}

Sea $P$ la población en miles. Desde 2007 hasta 2019 pasan 12 años:

$$
P(12) = 318{,}140 + \int_0^{12}\frac{dt}{4t^2+1} = 318{,}140 + \frac{1}{2}\arctan 24
$$

Como $\arctan 24 = 1{,}529$ radianes, el aumento es de $0{,}765$ miles de
personas. La población en 2019 será de unas **318 905 personas**.

{{< /details >}}
