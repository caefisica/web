---
title: "Cálculo II: práctica dirigida 2, 2018-II"
layout: "exam"
exam: "Práctica dirigida 2"
semester: "2018-II"
original: "https://drive.google.com/file/d/1SprRNt5v_pFBIqYjCf30CpIRPwajd7ia/view"
date: 2026-12-22
draft: false
math: true
---

Tema: integración de funciones racionales.

La hoja numera sus cuatro partes con números romanos y algunas con letras. Aquí
cada parte es un problema y sus integrales van numeradas.

## Problema 1

Calcule las siguientes integrales:

1. $\int \frac{3x+2}{x^2+x-6}\,dx$
2. $\int \frac{5x+4}{x^3-x^2-2x}\,dx$
3. $\int \frac{9}{x^2(x+3)}\,dx$
4. $\int \frac{5x+1}{x^2(x+1)^2}\,dx$
5. $\int \frac{3x^2+7}{16x^4-8x^2+1}\,dx$
6. $\int \frac{4x^2+9x-1}{x^3+2x^2-x-2}\,dx$
7. $\int \frac{4x^2+6}{x^3+3x}\,dx$
8. $\int \frac{2x^2+3x-1}{(x+2)(x+3)(x-1)}\,dx$
9. $\int \frac{4x^3+4x^2-18x+6}{x^4-3x^3-x^2+3x}\,dx$
10. $\int \frac{x^2-x+1}{x^4-5x^3+5x^2+5x-6}\,dx$

{{< details "Solución" >}}

Se factoriza el denominador y se separa en fracciones parciales. Por ejemplo, en
la 1:

$$
\frac{3x+2}{(x-2)(x+3)} = \frac{A}{x-2} + \frac{B}{x+3}, \qquad A = \frac{8}{5}, \quad B = \frac{7}{5}
$$

Un factor repetido lleva una fracción por cada potencia. En la 4:

$$
\frac{5x+1}{x^2(x+1)^2} = \frac{3}{x} + \frac{1}{x^2} - \frac{3}{x+1} - \frac{4}{(x+1)^2}
$$

1. $\frac{8}{5}\ln|x-2| + \frac{7}{5}\ln|x+3| + C$
2. $-2\ln|x| + \frac{7}{3}\ln|x-2| - \frac{1}{3}\ln|x+1| + C$
3. $\ln|\frac{x+3}{x}| - \frac{3}{x} + C$
4. $3\ln|\frac{x}{x+1}| - \frac{1}{x} + \frac{4}{x+1} + C$
5. $\frac{25}{32}\ln|\frac{2x+1}{2x-1}| - \frac{31x}{8(4x^2-1)} + C$
6. $2\ln|x-1| + 3\ln|x+1| - \ln|x+2| + C$
7. $2\ln|x| + \ln(x^2+3) + C$
8. $2\ln|x+3| + \frac{1}{3}\ln|\frac{x-1}{x+2}| + C$
9. $2\ln|x| + 4\ln|x-3| + \ln|x-1| - 3\ln|x+1| + C$
10. $\frac{7}{8}\ln|x-3| - \ln|x-2| + \frac{1}{4}\ln|x-1| -
    \frac{1}{8}\ln|x+1| + C$

Los denominadores menos directos son $16x^4-8x^2+1 = (4x^2-1)^2$,
$x^3+2x^2-x-2 = (x-1)(x+1)(x+2)$ y

$$
x^4-5x^3+5x^2+5x-6 = (x-1)(x+1)(x-2)(x-3)
$$

{{< /details >}}

## Problema 2

Halle las siguientes integrales:

1. $\int \frac{x^3+1}{x^2-3x+2}\,dx$
2. $\int \frac{x^4-4x^2-14x}{x^2-2x-8}\,dx$
3. $\int \frac{x^5+4x^4-1}{x^3-4x}\,dx$
4. $\int \frac{x^5}{(x^2+4)^2}\,dx$
5. $\int \frac{x^5}{x^3-1}\,dx$
6. $\int \frac{z^2}{z^2-4}\,dz$
7. $\int \frac{\mu^3-3\mu+3}{\mu^2+\mu-2}\,d\mu$
8. $\int \frac{t^2-6t+8}{t^2+2t+5}\,dt$
9. $\int \frac{w^4-1}{w^3+w^2+w}\,dw$
10. $\int \frac{x^{15}-2x^{10}+x^5-1}{x^{10}-3x^5+2}\,dx$

{{< details "Solución" >}}

El grado del numerador no es menor que el del denominador. Primero se divide y
luego se separa el resto en fracciones parciales.

1. $\frac{x^2}{2} + 3x + 9\ln|x-2| - 2\ln|x-1| + C$
2. $\frac{x^3}{3} + x^2 + 8x + \frac{68}{3}\ln|x-4| - \frac{14}{3}\ln|x+2| + C$
3. $\frac{x^3}{3} + 2x^2 + 4x + \frac{1}{4}\ln|x| + \frac{95}{8}\ln|x-2| +
   \frac{31}{8}\ln|x+2| + C$
4. $\frac{x^2}{2} - 4\ln(x^2+4) - \frac{8}{x^2+4} + C$
5. $\frac{x^3}{3} + \frac{1}{3}\ln|x^3-1| + C$
6. $z + \ln|\frac{z-2}{z+2}| + C$
7. $\frac{\mu^2}{2} - \mu + \frac{1}{3}\ln|\frac{\mu-1}{\mu+2}| + C$
8. $t - 4\ln(t^2+2t+5) + \frac{11}{2}\arctan(\frac{t+1}{2}) + C$
9. $\frac{w^2}{2} - w - \ln|w| + \frac{1}{2}\ln(w^2+w+1) +
   \sqrt{3}\arctan(\frac{2w+1}{\sqrt{3}}) + C$
10. $\frac{x^6}{6} + x + G(x) + 2^{-4/5}\,G(2^{-1/5}x) + C$

En la 4 conviene $u = x^2+4$ y en la 5, $u = x^3-1$.

En la 10 se divide como si $x^5$ fuera la variable. El denominador es
$(x^5-1)(x^5-2)$ y

$$
\frac{x^{15}-2x^{10}+x^5-1}{x^{10}-3x^5+2} = x^5 + 1 + \frac{1}{x^5-1} + \frac{1}{x^5-2}
$$

La función $G$ es una antiderivada de $\frac{1}{x^5-1}$. Las raíces de $x^5 = 1$
dan un factor lineal y dos cuadráticos. Con $\theta_1 = \frac{2\pi}{5}$ y
$\theta_2 = \frac{4\pi}{5}$:

$$
G(x) = \frac{1}{5}\ln|x-1| + \frac{1}{5}\sum_{k=1}^{2}\left[\cos\theta_k\,\ln(x^2-2x\cos\theta_k+1) - 2\operatorname{sen}\theta_k\,\arctan\left(\frac{x-\cos\theta_k}{\operatorname{sen}\theta_k}\right)\right]
$$

El término con $x^5-2$ se reduce al anterior con $x = 2^{1/5}s$.

{{< /details >}}

## Problema 3

Calcule las siguientes integrales:

1. $\int \frac{dx}{x(x^{1555}+2)^2}$
2. $\int \frac{\cot x}{(\operatorname{sen} x)^{100}+100}\,dx$
3. $\int \frac{\tan x}{(\cos x)^{169}+169}\,dx$
4. $\int \frac{x^4\sqrt{\operatorname{sen} x}+\sqrt{\operatorname{sen} x}+\cos
   x}{(x^4+1)\cos x}\,dx$
5. $\int \frac{2}{\sqrt{\cos x}\,\operatorname{sen} x}\,dx$
6. $\int \frac{x^3+4x^2+5x+9}{x(x^2+9)^2}\,dx$
7. $\int \frac{(x+1)^4}{(x^2+2x+2)^3}\,dx$
8. $\int \frac{x^6+x^4-4x^2-4}{x^3(x^2-1)^2}\,dx$
9. $\int \frac{7}{3x^2(2x^2-3)^3}\,dx$
10. $\int \frac{3x^4+4}{x^2(1+x^2)^3}\,dx$

**Nota:** la copia está borrosa. En la integral 7 el numerador se leyó como
$(x+1)^4$.

{{< details "Solución" >}}

**Integrales 1, 2 y 3.** Se multiplica arriba y abajo por la potencia que falta.
En la 1, con $u = x^{1555}$ y $du = 1555\,x^{1554}\,dx$:

$$
\int \frac{dx}{x(x^{1555}+2)^2} = \frac{1}{1555}\int \frac{du}{u(u+2)^2} = \frac{1}{1555}\left[\frac{1}{4}\ln\left|\frac{x^{1555}}{x^{1555}+2}\right| + \frac{1}{2(x^{1555}+2)}\right] + C
$$

En la 2, $u = \operatorname{sen} x$; en la 3, $u = \cos x$:

$$
\int \frac{\cot x}{(\operatorname{sen} x)^{100}+100}\,dx = \frac{1}{10\,000}\ln\left(\frac{(\operatorname{sen} x)^{100}}{(\operatorname{sen} x)^{100}+100}\right) + C
$$

$$
\int \frac{\tan x}{(\cos x)^{169}+169}\,dx = -\frac{1}{28\,561}\ln\left|\frac{(\cos x)^{169}}{(\cos x)^{169}+169}\right| + C
$$

**Integral 4.** El integrando se separa en dos partes:

$$
\frac{\sqrt{\operatorname{sen} x}}{\cos x} + \frac{1}{x^4+1}
$$

En la primera, con $t = \sqrt{\operatorname{sen} x}$, queda $\int
\frac{2t^2}{1-t^4}\,dt$. En la segunda se factoriza $x^4+1 =
(x^2+\sqrt{2}\,x+1)(x^2-\sqrt{2}\,x+1)$.

$$
\int \frac{\sqrt{\operatorname{sen} x}}{\cos x}\,dx = \frac{1}{2}\ln\left(\frac{1+\sqrt{\operatorname{sen} x}}{1-\sqrt{\operatorname{sen} x}}\right) - \arctan\sqrt{\operatorname{sen} x} + C
$$

$$
\int \frac{dx}{x^4+1} = \frac{\sqrt{2}}{8}\ln\left(\frac{x^2+\sqrt{2}\,x+1}{x^2-\sqrt{2}\,x+1}\right) + \frac{\sqrt{2}}{4}\left[\arctan(\sqrt{2}\,x+1) + \arctan(\sqrt{2}\,x-1)\right] + C
$$

La integral pedida es la suma de las dos.

**Integral 5.** Con $t = \sqrt{\cos x}$ queda $\int \frac{-4}{1-t^4}\,dt$:

$$
\int \frac{2\,dx}{\sqrt{\cos x}\,\operatorname{sen} x} = \ln\left(\frac{1-\sqrt{\cos x}}{1+\sqrt{\cos x}}\right) - 2\arctan\sqrt{\cos x} + C
$$

**Integrales 6 a 10.** Se separan en fracciones parciales. En la 7 conviene $u =
x+1$, porque $x^2+2x+2 = u^2+1$.

$$
\text{6)}\;\; \frac{1}{9}\ln|x| - \frac{1}{18}\ln(x^2+9) + \frac{7}{27}\arctan\left(\frac{x}{3}\right) - \frac{4x+27}{18(x^2+9)} + C
$$

$$
\text{7)}\;\; \frac{3}{8}\arctan(x+1) - \frac{5(x+1)^3+3(x+1)}{8(x^2+2x+2)^2} + C
$$

$$
\text{8)}\;\; \frac{13}{2}\ln|x^2-1| - 12\ln|x| + \frac{5x^2-2}{x^2(x^2-1)} + C
$$

$$
\text{9)}\;\; \frac{35\sqrt{6}}{1296}\ln\left|\frac{2x-\sqrt{6}}{2x+\sqrt{6}}\right| + \frac{7(10x^4-25x^2+12)}{108x(2x^2-3)^2} + C
$$

$$
\text{10)}\;\; -\frac{57}{8}\arctan x - \frac{57x^4+103x^2+32}{8x(x^2+1)^2} + C
$$

{{< /details >}}

## Problema 4

Calcule las siguientes integrales de funciones racionales:

1. $\int \frac{2x^2-1}{x^3-x}\,dx$
2. $\int \frac{2x+1}{x^3-7x+6}\,dx$
3. $\int \frac{5x+3}{x^3+4x^2+4x}\,dx$
4. $\int \frac{x^2-2x-3}{(x-1)(x^2+2x+2)}\,dx$
5. $\int \frac{x^2+x}{x^3-x^2+x-1}\,dx$
6. $\int \frac{x^2-2x+3}{(x-1)^2(x^2+4)}\,dx$
7. $\int \frac{x^2+3x-2}{x(x+3)(x-1)^2}\,dx$
8. $\int \frac{1}{1+x^3}\,dx$
9. $\int \frac{1}{x(x^2+1)^2}\,dx$
10. $\int \frac{x^7+x^3}{x^{12}-2x^4+1}\,dx$
11. $\int \frac{1}{x(x^7+1)}\,dx$
12. $\int \frac{1}{x(x^5+1)^2}\,dx$
13. $\int \frac{10x^2+9x+1}{2x^3+3x^2+x}\,dx$
14. $\int \frac{x^2-x+14}{(x-4)^3(x-2)}\,dx$
15. $\int \frac{2x^2+4x-8}{x^3-4x}\,dx$
16. $\int \frac{x}{x^2-5x+6}\,dx$
17. $\int \frac{x^2}{x^2-3x+2}\,dx$
18. $\int \frac{3x^2-10}{x^2-4x+4}\,dx$
19. $\int \frac{x^2+6x-1}{x^3-7x^2+15x-9}\,dx$
20. $\int \frac{x^3+2x^2+5x+8}{x^5+8x^3+16x}\,dx$
21. $\int \frac{x^4-6x^3+12x^2+6}{x^3-6x^2+12x-8}\,dx$
22. $\int \frac{x^2+x+1}{x^2-x-1}\,dx$
23. $\int \frac{x^3}{(x^2+a^2)(x^2+b)}\,dx$
24. $\int \frac{2x^3+x+3}{(1+x^2)^2}\,dx$
25. $\int \frac{\operatorname{sen}\theta}{\cos^2\theta+\cos\theta-2}\,d\theta$
26. $\int \frac{e^t}{e^{2t}+3e^t+2}\,dt$
27. $\int \frac{1-\sqrt{x}}{1+\sqrt{x}}\,dx$
28. $\int \frac{1}{\sqrt{y}+\sqrt[3]{y}}\,dy$

**Nota:** la copia está borrosa. Se leyó $x^2-3x+2$ en la integral 17, $+6$ en
el numerador de la 21 y $x^3$ en el numerador de la 23.

{{< details "Solución" >}}

1. $\ln|x| + \frac{1}{2}\ln|x^2-1| + C$
2. $\ln|x-2| - \frac{3}{4}\ln|x-1| - \frac{1}{4}\ln|x+3| + C$
3. $\frac{3}{4}\ln|\frac{x}{x+2}| - \frac{7}{2(x+2)} + C$
4. $-\frac{4}{5}\ln|x-1| + \frac{9}{10}\ln(x^2+2x+2) - \frac{2}{5}\arctan(x+1) +
   C$
5. $\ln|x-1| + \arctan(x) + C$
6. $-\frac{4}{25}\ln|x-1| + \frac{2}{25}\ln(x^2+4) +
   \frac{19}{50}\arctan(\frac{x}{2}) - \frac{2}{5(x-1)} + C$
7. $-\frac{2}{3}\ln|x| + \frac{5}{8}\ln|x-1| + \frac{1}{24}\ln|x+3| -
   \frac{1}{2(x-1)} + C$
8. $\frac{1}{3}\ln|x+1| - \frac{1}{6}\ln(x^2-x+1) +
   \frac{1}{\sqrt{3}}\arctan(\frac{2x-1}{\sqrt{3}}) + C$
9. $\ln|x| - \frac{1}{2}\ln(x^2+1) + \frac{1}{2(x^2+1)} + C$
10. $\frac{1}{2}\ln|x^4-1| - \frac{1}{4}\ln|x^8+x^4-1| -
    \frac{1}{2\sqrt{5}}\ln|\frac{2x^4+1-\sqrt{5}}{2x^4+1+\sqrt{5}}| + C$
11. $\frac{1}{7}\ln|\frac{x^7}{x^7+1}| + C$
12. $\frac{1}{5}\ln|\frac{x^5}{x^5+1}| + \frac{1}{5(x^5+1)} + C$
13. $\ln|x| + 2\ln|2x^2+3x+1| + C$
14. $2\ln|\frac{x-4}{x-2}| + \frac{3}{x-4} - \frac{13}{2(x-4)^2} + C$
15. $2\ln|x| + \ln|\frac{x-2}{x+2}| + C$
16. $3\ln|x-3| - 2\ln|x-2| + C$
17. $x + 4\ln|x-2| - \ln|x-1| + C$
18. $3x + 12\ln|x-2| - \frac{2}{x-2} + C$
19. $\frac{3}{2}\ln|x-1| - \frac{1}{2}\ln|x-3| - \frac{13}{x-3} + C$
20. $\frac{1}{2}\ln|x| - \frac{1}{4}\ln(x^2+4) +
    \frac{9}{16}\arctan(\frac{x}{2}) + \frac{x}{8(x^2+4)} + C$
21. $\frac{x^2}{2} - \frac{8}{x-2} - \frac{11}{(x-2)^2} + C$
22. $x + \ln|x^2-x-1| +
    \frac{3}{\sqrt{5}}\ln|\frac{2x-1-\sqrt{5}}{2x-1+\sqrt{5}}| + C$
23. $\frac{a^2\ln(x^2+a^2) - b\ln|x^2+b|}{2(a^2-b)} + C$, si $a^2 \ne b$
24. $\ln(x^2+1) + \frac{3}{2}\arctan(x) + \frac{3x+1}{2(x^2+1)} + C$
25. $\frac{1}{3}\ln(\frac{2+\cos\theta}{1-\cos\theta}) + C$
26. $\ln(\frac{e^t+1}{e^t+2}) + C$
27. $-x + 4\sqrt{x} - 4\ln(1+\sqrt{x}) + C$
28. $2\sqrt{y} - 3\sqrt[3]{y} + 6\sqrt[6]{y} - 6\ln(1+\sqrt[6]{y}) + C$

Cambios de variable: en la 10, $u = x^4$; en la 11, $u = x^7$; en la 12, $u =
x^5$; en la 23, $u = x^2$; en la 25, $u = \cos\theta$; en la 26, $u = e^t$; en
la 27, $x = t^2$; en la 28, $y = t^6$. Por ejemplo, la 28 queda

$$
\int \frac{6t^5}{t^3+t^2}\,dt = 6\int \left(t^2-t+1-\frac{1}{t+1}\right)dt
$$

{{< /details >}}
