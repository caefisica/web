---
title: "Tarea 2, 2021-0"
layout: "exam"
exam: "Tarea 2"
semester: "2021-0"
author: "alfredo-sotelo-pejerrey"
original: "https://drive.google.com/file/d/1-FbAtwm_bplM0I4w7QAd0nJ6b16RXCpD/view"
date: 2027-01-01
draft: false
math: true
---

La segunda tarea del verano: el teorema fundamental leído al revés, la integral
con valor absoluto y el área entre dos curvas.

## Problema 1

Si

$$
\int_0^{x^2}f(z)\,dz=x^2(1+x)
$$

hallar $f(2)$.

{{< details "Solución" >}}

Derivando ambos lados con el teorema fundamental y la regla de la cadena —el
límite superior es $x^2$, así que aparece el factor $2x$:

$$
f(x^2)\cdot 2x=\frac{d}{dx}\left[x^2(1+x)\right]=2x+3x^2
$$

de donde $f(x^2)=1+\frac32x$. Como la relación vale para todo $x$, con $z=x^2$
se lee la función misma: $f(z)=1+\frac32\sqrt z$ para $z>0$, y

$$
f(2)=1+\frac32\sqrt 2\approx3.121
$$

El ejercicio mide si el estudiante entiende que la integral con límite variable
es una función del límite —y que la cadena no perdona el factor del interior.

{{< /details >}}

## Problema 2

Calcular las siguientes integrales definidas:

**(a)** $\displaystyle\int_{-2}^4\left|\frac{x+1}{x+6}\right|dx$

**(b)** $\displaystyle\int_0^1\frac{1+x}{1+x^2}\,dx$

{{< details "Solución" >}}

**(a)** El valor absoluto exige partir donde el integrando cambia de signo. En
el intervalo el denominador es positivo y el numerador se anula en $x=-1$:
negativo antes, positivo después.

$$
\int_{-2}^4\left|\frac{x+1}{x+6}\right|dx=-\int_{-2}^{-1}\frac{x+1}{x+6}\,dx+\int_{-1}^4\frac{x+1}{x+6}\,dx
$$

La fracción se prepara dividiendo: $\frac{x+1}{x+6}=1-\frac{5}{x+6}$, cuya
primitiva es $x-5\ln(x+6)$. Evaluando los dos tramos y juntando los logaritmos:

$$
\int_{-2}^4\left|\frac{x+1}{x+6}\right|dx=4+5\ln\frac58\approx1.650
$$

**(b)** El numerador se reparte sobre el denominador en las dos formas
canónicas:

$$
\int_0^1\frac{1+x}{1+x^2}\,dx=\int_0^1\frac{dx}{1+x^2}+\int_0^1\frac{x\,dx}{1+x^2}
=\arctan 1+\frac12\ln 2=\frac{\pi}{4}+\frac12\ln 2\approx1.132
$$

{{< /details >}}

## Problema 3

Hallar el área de la región limitada por las curvas $y=x^3-3x$, $y=x$.

{{< details "Solución" >}}

Las intersecciones salen de $x^3-3x=x$, o sea $x(x^2-4)=0$: los puntos
$x=-2,0,2$. La cúbica es impar y la recta también, así que la región es
simétrica respecto al origen y basta integrar un lado. En $[-2,0]$ la cúbica va
por encima —en $x=-1$ vale $2$ contra $-1$ de la recta:

$$
A=2\int_{-2}^0\left[(x^3-3x)-x\right]dx=2\int_{-2}^0(x^3-4x)\,dx
=2\left[\frac{x^4}{4}-2x^2\right]_{-2}^0=2(0-(4-8))=8
$$

El área es exactamente $8$ unidades cuadradas —resultado limpio que la simetría
impar hace casi inmediato.

{{< /details >}}
