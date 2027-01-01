---
title: "Tarea 1, 2021-0"
layout: "exam"
exam: "Tarea 1"
semester: "2021-0"
author: "alfredo-sotelo-pejerrey"
original: "https://drive.google.com/file/d/1-eyZfZ6-wu6j6RkH817j0EdH7db9IGDI/view"
date: 2027-01-01
draft: false
math: true
---

La primera tarea del verano del 2021: fracciones parciales en dos registros y
una integral con significado físico.

## Problema 1

$$
\int\frac{3x^2-8x+13}{x^3+x^2-5x+3}\,dx
$$

{{< details "Solución" >}}

El denominador factoriza probando las raíces enteras: $x=1$ lo anula y la
división deja $(x-1)^2(x+3)$. La raíz doble exige la descomposición con dos
términos:

$$
\frac{3x^2-8x+13}{(x-1)^2(x+3)}=\frac{A}{x-1}+\frac{B}{(x-1)^2}+\frac{C}{x+3}
$$

Multiplicando por el denominador y evaluando: en $x=1$ queda $4B=8$, así $B=2$;
en $x=-3$ queda $16C=64$, así $C=4$; y comparando los coeficientes de $x^2$,
$A+C=3$ da $A=-1$. Cada fracción integra directamente —la del término de la raíz
doble es potencia, no logaritmo— y el resultado es

$$
\int\frac{3x^2-8x+13}{x^3+x^2-5x+3}\,dx=4\ln|x+3|-\ln|x-1|-\frac{2}{x-1}+K
$$

{{< /details >}}

## Problema 2

$$
\int\frac{x+1}{(x+2)(x^2+2x+2)^2}\,dx
$$

{{< details "Solución" >}}

La forma del denominador pide el cambio $u=x+1$: entonces $x+2=u+1$ y
$x^2+2x+2=(x+1)^2+1=u^2+1$, y la integral se vuelve manejable:

$$
\int\frac{u}{(u+1)(u^2+1)^2}\,du
$$

La descomposición en fracciones parciales con factor lineal y factor cuadrático
repetido,

$$
\frac{u}{(u+1)(u^2+1)^2}=\frac{A}{u+1}+\frac{Bu+C}{u^2+1}+\frac{Du+E}{(u^2+1)^2}
$$

se resuelve evaluando en $u=-1$ —que da $A=-1/4$— y comparando coeficientes para
el resto. Integrando término a término —los del factor cuadrático simple salen
por logaritmo y arcotangente, los del cuadrado por la reducción de la
arcotangente— y volviendo a la variable original el resultado se ordena como

$$
\frac{x}{4(x^2+2x+2)}+\frac18\ln(x^2+2x+2)-\frac14\ln|x+2|+K
$$

el ejercicio más pesado de la tarea y una buena medida de cuánto simplifica una
sustitución elegida a tiempo: en la variable original la descomposición tiene
cinco coeficientes; en $u$ la estructura se ve de inmediato.

{{< /details >}}

## Problema 3

Una partícula se mueve a lo largo de una recta de modo que su velocidad $v(t)$,
medida en pies por segundo, en cualquier instante $t$ está dada por la fórmula

$$
v(t)=\frac{2t+1}{(t+3)(t^2+1)}
$$

Calcule la distancia recorrida por la partícula desde $t=0$ s hasta $t=1$ s.

{{< details "Solución" >}}

En el intervalo la velocidad es positiva, así que la distancia es la integral
directa:

$$
d=\int_0^1\frac{2t+1}{(t+3)(t^2+1)}\,dt
$$

La descomposición

$$
\frac{2t+1}{(t+3)(t^2+1)}=\frac{A}{t+3}+\frac{Bt+C}{t^2+1}
$$

evaluada en $t=-3$ da $A=-1/2$, y de los coeficientes del numerador resultante
salen $B=1/2$ y $C=1/2$ —la comprobación es inmediata: el término lineal da
$3B+C=2$ y el independiente $A+3C=1$. Integrando cada pieza:

$$
d=\left[-\frac12\ln(t+3)+\frac14\ln(t^2+1)+\frac12\arctan t\right]_0^1
=\frac{\pi}{8}+\frac14\ln 2-\frac12\ln\frac43
$$

numéricamente $d\approx0.422$ pies. La mezcla de logaritmo, logaritmo cuadrático
y arcotangente en una sola integral es exactamente el repertorio que la tarea
vino a ejercitar.

{{< /details >}}
