---
title: "Cálculo II: examen parcial 2021-0 (Sotelo)"
layout: "exam"
exam: "Examen parcial (Sotelo)"
semester: "2021-0"
author: "alfredo-sotelo-pejerrey"
original: "https://drive.google.com/file/d/1pNyf2nZqg-8qSlJEUxvrKDMjHU56SnEh/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(3 puntos cada una) Calcule las siguientes integrales:

**a)** $\displaystyle \int \frac{x}{\sqrt{1+x^2}\,\sqrt{1+(1+x^2)^{1/2}}}\,dx$

**b)** $\displaystyle \int \frac{x^5}{(x^3+1)(x^3+8)}\,dx$

**c)** $\displaystyle \int \frac{1}{a\cos x+b\operatorname{sen} x}\,dx$

**d)** $\displaystyle \int \frac{x^3+2x^2+3x+4}{\sqrt{x^2+2x+2}}\,dx$

{{< details "Solución" >}}

**a)** Con $u = 1+\sqrt{1+x^2}$ se tiene $du = \frac{x}{\sqrt{1+x^2}}\,dx$:

$$
\int \frac{du}{\sqrt{u}} = 2\sqrt{u} + C = 2\sqrt{1+\sqrt{1+x^2}} + C
$$

**b)** Con $u = x^3$ se tiene $x^5\,dx = \frac{1}{3}u\,du$. Las fracciones
parciales dan

$$
\frac{1}{3}\cdot\frac{u}{(u+1)(u+8)} = \frac{1}{21}\left[\frac{8}{u+8} - \frac{1}{u+1}\right]
$$

$$
\int \frac{x^5}{(x^3+1)(x^3+8)}\,dx = \frac{8\ln|x^3+8| - \ln|x^3+1|}{21} + C
$$

**c)** Con $u = \tan\frac{x}{2}$, $\cos x = \frac{1-u^2}{1+u^2}$,
$\operatorname{sen} x = \frac{2u}{1+u^2}$ y $dx = \frac{2\,du}{1+u^2}$:

$$
\int \frac{2\,du}{a - au^2 + 2bu}
$$

Sea $R = \sqrt{a^2+b^2}$. Para $a \ne 0$ se completa el cuadrado:

$$
a - au^2 + 2bu = \frac{R^2-(au-b)^2}{a}
$$

$$
\int \frac{dx}{a\cos x+b\operatorname{sen} x} = \frac{1}{R}\ln\left|\frac{a\tan\frac{x}{2} - b + R}{a\tan\frac{x}{2} - b - R}\right| + C
$$

**d)** Sea $w = \sqrt{x^2+2x+2}$. Se busca una primitiva de la forma
$(Ax^2+Bx+D)\,w + E\int\frac{dx}{w}$. Se deriva y se multiplica por $w$:

$$
x^3+2x^2+3x+4 = (2Ax+B)(x^2+2x+2) + (Ax^2+Bx+D)(x+1) + E
$$

Al igualar los coeficientes de cada potencia,

$$
\begin{aligned} x^3:&\quad 3A = 1 \\ x^2:&\quad 5A+2B = 2 \\ x^1:&\quad 4A+3B+D = 3 \\ x^0:&\quad 2B+D+E = 4 \end{aligned}
$$

Resulta $A = \frac{1}{3}$, $B = \frac{1}{6}$, $D = \frac{7}{6}$ y $E =
\frac{5}{2}$. Como $x^2+2x+2 = (x+1)^2+1$,

$$
\int \frac{x^3+2x^2+3x+4}{w}\,dx = \frac{2x^2+x+7}{6}\,w + \frac{5}{2}\ln(x+1+w) + C
$$

{{< /details >}}

## Problema 2

(4 puntos) Cuando el interés es compuesto continuamente, la cantidad de dinero
aumenta con una razón proporcional a la cantidad presente $S$ al tiempo $t$, es
decir, $\dfrac{dS}{dt} = rS$, donde $r$ es la razón de interés anual.

**a)** Calcule la cantidad reunida al final de 5 años cuando se depositan 5000
dólares en una cuenta de ahorro que rinde el 5,75 % de interés anual compuesto
continuamente.

**b)** ¿En cuántos años se habrá duplicado el capital inicial?

{{< details "Solución" >}}

Se separan las variables y se integra: $S(t) = S_0e^{rt}$, con $r = 0{,}0575$
por año.

**a)** Al final de 5 años hay

$$
S(5) = 5000\,e^{0{,}2875} \approx 6665
$$

Son unos 6665 dólares.

**b)** El capital se duplica cuando $e^{rt} = 2$:

$$
t = \frac{\ln 2}{0{,}0575} \approx 12{,}05\ \text{años}
$$

{{< /details >}}

## Problema 3

(4 puntos) La razón con la que un cuerpo se enfría también depende de su área
superficial expuesta $S$. Si $S$ es una constante, su ecuación es

$$
\frac{dT}{dt} = kS(T-T_m)
$$

donde $k \lt 0$ y $T_m$ es una constante. Suponga que dos tazas A y B están
llenas de café al mismo tiempo. Inicialmente la temperatura del café es de
$150\ \text{°F}$. El área superficial del café en la taza B es el doble del área
superficial del café en la taza A. Después de 30 min la temperatura del café en
la taza A es de $100\ \text{°F}$. Si $T_m = 70\ \text{°F}$, ¿cuál es la
temperatura del café de la taza B después de 30 min?

{{< details "Solución" >}}

La solución de la ecuación es $T = T_m + (T_0-T_m)\,e^{kSt}$. Para la taza A, a
los 30 min,

$$
100 = 70 + 80\,e^{30kS} \quad\Rightarrow\quad e^{30kS} = \frac{3}{8}
$$

En la taza B el área es $2S$, así que el factor queda al cuadrado:

$$
T_B = 70 + 80\left(\frac{3}{8}\right)^2 = 81{,}25\ \text{°F}
$$

{{< /details >}}
