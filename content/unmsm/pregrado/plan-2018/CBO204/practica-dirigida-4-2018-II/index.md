---
title: "Cálculo II: práctica dirigida 4, 2018-II"
layout: "exam"
exam: "Práctica dirigida 4"
semester: "2018-II"
original: "https://drive.google.com/file/d/1Fr6fpzNZfn-iXKMP8p5knX3y4XAjGDYq/view"
date: 2026-12-22
draft: false
math: true
---

Tema: integración de funciones irracionales.

## Problema 1

Calcule las siguientes integrales irracionales:

1. $\int \frac{dx}{\sqrt{x}(1+\sqrt[4]{x})}$
2. $\int \frac{x+3}{\sqrt{2-x^2-4x}}\,dx$
3. $\int \frac{dx}{\sqrt{x+6}+\sqrt[3]{x+6}}$
4. $\int \frac{\sqrt[4]{x}}{1+\sqrt{x}}\,dx$
5. $\int \frac{x}{\sqrt{x+1}+\sqrt[3]{x+1}}\,dx$
6. $\int \frac{dx}{\sqrt{1-2x}-\sqrt[4]{1-2x}}$
7. $\int \frac{\sqrt{x}}{1+x}\,dx$
8. $\int \sqrt{1+x}\,dx$
9. $\int \frac{\sqrt[6]{x}}{1+\sqrt[3]{x}}\,dx$
10. $\int \frac{dx}{\sqrt{x+2018}+\sqrt{(x+2018)^3}}$
11. $\int \sqrt{\frac{x+1}{x-1}}\,dx$
12. $\int x\sqrt{x^2-2x+2}\,dx$
13. $\int \frac{dx}{(1+\sqrt{x(x+1)})^2}$
14. $\int \frac{x+\sqrt{1+x+x^2}}{1+x+\sqrt{1+x+x^2}}\,dx$
15. $\int \frac{dx}{\sqrt[n]{(x-2)^{n+1}(x-3)^{n+1}}}$
16. $\int \frac{\sqrt{1-x^4}}{x^5}\,dx$
17. $\int \frac{dx}{x^3\sqrt{1+x^5}}$
18. $\int \frac{\sqrt{x(x+1)}}{\sqrt{x}+\sqrt{x+1}}\,dx$
19. $\int \frac{\sqrt{2+x^2}}{1+x^2}\,dx$
20. $\int \frac{dx}{x-\sqrt{1-x+x^2}}$
21. $\int \sqrt[3]{3x-x^3}\,dx$
22. $\int \frac{dx}{(2x+1)^{2/3}-(2x+1)^{1/2}}$
23. $\int \frac{2x^2-3x}{\sqrt{x^2-2x+5}}\,dx$
24. $\int \frac{dx}{(x+2)\sqrt{x^2+2x}}$

**Nota:** dos integrales, tal como están impresas, no tienen primitiva
elemental. En la 15 ocurre para casi todo $n$; la versión usual lleva los
exponentes $n-1$ y $n+1$. En la 17 el 3 está entre la $x$ y el radical, y lo más
probable es que sea el índice de una raíz cúbica: $x\sqrt[3]{1+x^5}$. La
solución resuelve esas dos versiones.

{{< details "Solución" >}}

Cuando todas las raíces son de una misma expresión, se toma $t$ igual a la raíz
cuyo índice es el mínimo común múltiplo de los índices. Así, en la 3 y la 5
aparecen raíces cuadradas y cúbicas, y conviene la raíz sexta.

1. $4\sqrt[4]{x} - 4\ln(1+\sqrt[4]{x}) + C$
2. $-\sqrt{2-4x-x^2} + \operatorname{arcsen}\frac{x+2}{\sqrt{6}} + C$
3. $2\sqrt{x+6} - 3\sqrt[3]{x+6} + 6\sqrt[6]{x+6} - 6\ln(1+\sqrt[6]{x+6}) + C$
4. $\frac{4}{3}\sqrt[4]{x^3} - 4\sqrt[4]{x} + 4\arctan\sqrt[4]{x} + C$
5. Con $t=\sqrt[6]{x+1}$: $\frac{2}{3}t^9 - \frac{3}{4}t^8 + \frac{6}{7}t^7 -
   t^6 + \frac{6}{5}t^5 - \frac{3}{2}t^4 + C$
6. $-\sqrt{1-2x} - 2\sqrt[4]{1-2x} - 2\ln|\sqrt[4]{1-2x}-1| + C$
7. $2\sqrt{x} - 2\arctan\sqrt{x} + C$
8. $\frac{2}{3}\sqrt{(1+x)^3} + C$
9. Con $t=\sqrt[6]{x}$: $\frac{6}{5}t^5 - 2t^3 + 6t - 6\arctan t + C$
10. $2\arctan\sqrt{x+2018} + C$
11. Para $x \gt 1$: $\sqrt{x^2-1} + \ln(x+\sqrt{x^2-1}) + C$
12. $\frac{1}{3}\sqrt{(x^2-2x+2)^3} + \frac{x-1}{2}\sqrt{x^2-2x+2} +
    \frac{1}{2}\ln(x-1+\sqrt{x^2-2x+2}) + C$
13. Con $t=x+\sqrt{x^2+x}$: $-\frac{8t+2}{5(t^2+3t+1)} +
    \frac{2}{5\sqrt{5}}\ln|\frac{2t+3-\sqrt{5}}{2t+3+\sqrt{5}}| + C$
14. Con $t=x+\sqrt{x^2+x+1}$: $\frac{t}{2} - 2\ln|t+1| + \frac{3}{2}\ln|2t+1| +
    \frac{3}{4(2t+1)} + C$
15. Ver abajo.
16. $-\frac{\sqrt{1-x^4}}{4x^4} + \frac{1}{4}\ln\frac{1+\sqrt{1-x^4}}{x^2} + C$
17. Ver abajo.
18. $\frac{2}{5}x^{5/2} + \frac{2}{3}x^{3/2} - \frac{2}{5}(x+1)^{5/2} +
    \frac{2}{3}(x+1)^{3/2} + C$
19. $\ln(x+\sqrt{x^2+2}) + \arctan\frac{x}{\sqrt{x^2+2}} + C$
20. Con $R=\sqrt{x^2-x+1}$: $x + R + 2\ln|x-1| + \frac{1}{2}\ln(2x-1+2R) -
    \ln|x+1+2R| + C$
21. Con $s=\frac{1}{x}\sqrt[3]{3x-x^3}$: $\frac{x^2 s}{2} -
    \frac{1}{2}\ln|s+1| + \frac{1}{4}\ln(s^2-s+1) -
    \frac{\sqrt{3}}{2}\arctan\frac{2s-1}{\sqrt{3}} + C$
22. Con $t=\sqrt[6]{2x+1}$: $\frac{3}{2}t^2 + 3t + 3\ln|t-1| + C$
23. $x\sqrt{x^2-2x+5} - 5\ln(x-1+\sqrt{x^2-2x+5}) + C$
24. $\frac{\sqrt{x^2+2x}}{x+2} + C$

**Integral 15.** Con $v = \frac{x-3}{x-2}$ se tiene $x-2 = \frac{1}{1-v}$ y
$dx = \frac{dv}{(1-v)^2}$. Para $x \gt 3$:

$$
\int \frac{dx}{\sqrt[n]{(x-2)^{n+1}(x-3)^{n+1}}} = \int v^{-1-1/n}(1-v)^{2/n}\,dv
$$

Para $n=1$ y $n=2$ sí se obtiene una función elemental:

$$
n=1: \quad -\frac{1}{v} - 2\ln|v| + v + C
$$

$$
n=2: \quad -\frac{2(2x-5)}{\sqrt{(x-2)(x-3)}} + C
$$

Con los exponentes usuales, el mismo cambio resuelve la integral para todo $n$:

$$
\int \frac{dx}{\sqrt[n]{(x-2)^{n-1}(x-3)^{n+1}}} = \int v^{-1-1/n}\,dv = -n\sqrt[n]{\frac{x-2}{x-3}} + C
$$

**Integral 17.** Con la raíz cúbica se toma $s=\sqrt[3]{1+x^5}$, de modo que
$5x^4\,dx = 3s^2\,ds$:

$$
\int \frac{dx}{x\sqrt[3]{1+x^5}} = \frac{3}{5}\int \frac{s}{s^3-1}\,ds
$$

$$
= \frac{1}{5}\ln|s-1| - \frac{1}{10}\ln(s^2+s+1) + \frac{\sqrt{3}}{5}\arctan\frac{2s+1}{\sqrt{3}} + C
$$

{{< /details >}}
