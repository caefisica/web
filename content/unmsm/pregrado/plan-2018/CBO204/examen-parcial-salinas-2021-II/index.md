---
title: "Cálculo II: examen parcial 2021-II (Salinas)"
layout: "exam"
exam: "Examen parcial (Salinas)"
semester: "2021-II"
author: "aldo-arquimedes-salinas-encinas"
original: "https://drive.google.com/file/d/19UwDHkgExAHP4KeqehUvhi9pD34FTJY8/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(3 puntos) Sean $f, g: \mathbb{R} \to \mathbb{R}$ funciones continuas definidas
en un intervalo $I = [a, b]$. Determine el valor de verdad de las siguientes
afirmaciones:

**a)** Si $\displaystyle\int_a^bf(x)\,dx \ge 0$, entonces $f(x) \ge 0$ para todo
$x \in I$.

**b)** Sea $f(x) = \dfrac{e^x\operatorname{sen}(x)}{x}$. Si $f$ es integrable en
$I = [0, 1]$, entonces $\displaystyle\int_0^1f(x)\,dx$ es acotada.

**c)** Si $f(x) = \displaystyle\frac{d}{dx}\int_{\cos
x}^0\sqrt{t}\,\arcsin(t)\,dt$, con $x \in I = \left[-\frac{\pi}{2},
\frac{\pi}{2}\right]$, entonces existe $x_0 \in I$ tal que $f(x_0) > 0$.

**d)** Si $f(x) > g(x)$ para todo $x \in I$ y $\displaystyle\int_a^bf^2(x)\,dx =
\int_a^bg^2(x)\,dx$, entonces existe un $c \in I$ tal que $f(c) = -g(c)$.

{{< details "Solución" >}}

**a)** Falsa. Con $f(x) = x$ en $[-1, 2]$ la integral vale $\frac{3}{2}$, pero
$f$ es negativa en $[-1, 0)$.

**b)** Verdadera. $f$ tiende a 1 cuando $x \to 0$, así que se extiende a una
función continua en $[0, 1]$. Es acotada e integrable, y su integral es un
número. Como $\operatorname{sen} x \le x$,

$$
0 \le \int_0^1\frac{e^x\operatorname{sen} x}{x}\,dx \le \int_0^1e^x\,dx = e-1
$$

**c)** Verdadera. Por el teorema fundamental del cálculo y la regla de la
cadena,

$$
f(x) = -\sqrt{\cos x}\,\arcsin(\cos x)\cdot(-\operatorname{sen} x) = \sqrt{\cos x}\,\arcsin(\cos x)\,\operatorname{sen} x
$$

Para $0 \lt x \lt \frac{\pi}{2}$ los tres factores son positivos. Por ejemplo,
$x_0 = \frac{\pi}{4}$.

**d)** Verdadera. La hipótesis se escribe

$$
\int_a^b(f-g)(f+g)\,dx = 0
$$

El factor $f-g$ es positivo en todo $I$. Si $f+g$ no se anulara, por ser
continua tendría signo constante. El producto también tendría signo constante y
la integral no sería cero. Entonces existe $c$ con $f(c)+g(c) = 0$.

{{< /details >}}

## Problema 2

(3 puntos) Calcule las siguientes integrales:

**a)** $\displaystyle \int \sqrt{\frac{x}{x+1}}\,dx$

**b)** $\displaystyle \int \frac{1}{1+3\operatorname{sen} x}\,dx$

**c)** $\displaystyle \int \frac{3(x-1)\sqrt{x^2+1}}{x^4-x^3+x^2-x}\,dx$

Considere hacer en la b) el cambio de variable $u = \tan(x/2)$.

{{< details "Solución" >}}

**a)** Para $x > 0$ se toma $t = \sqrt{x}$, con $dx = 2t\,dt$:

$$
\int \frac{2t^2}{\sqrt{t^2+1}}\,dt = t\sqrt{t^2+1}-\ln\left(t+\sqrt{t^2+1}\right) + C
$$

$$
\int \sqrt{\frac{x}{x+1}}\,dx = \sqrt{x(x+1)}-\ln\left(\sqrt{x}+\sqrt{x+1}\right) + C
$$

**b)** Con $u = \tan\frac{x}{2}$, $\operatorname{sen} x = \frac{2u}{1+u^2}$ y
$dx = \frac{2\,du}{1+u^2}$:

$$
\int \frac{2\,du}{u^2+6u+1} = \int \frac{2\,du}{(u+3)^2-8}
$$

$$
\int \frac{dx}{1+3\operatorname{sen} x} = \frac{1}{2\sqrt{2}}\ln\left|\frac{\tan\frac{x}{2}+3-2\sqrt{2}}{\tan\frac{x}{2}+3+2\sqrt{2}}\right| + C
$$

**c)** El denominador se factoriza: $x^3(x-1)+x(x-1) = x(x-1)(x^2+1)$. Al
simplificar,

$$
\int \frac{3\,dx}{x\sqrt{x^2+1}} = -3\ln\frac{1+\sqrt{x^2+1}}{|x|} + C
$$

La última integral sale con $x = \tan\theta$, que la convierte en
$3\int\csc\theta\,d\theta$.

{{< /details >}}

## Problema 3

(3 puntos) Un niño curioso tiene una pecera que tiene una capacidad para 25
litros. Al inicio contiene 10 litros de agua con 1 kg de sal disuelta. Decide
conectarla al caño de su casa con una manguera, por la cual fluye agua a razón
de 2 L/min. La solución se mezcla perfectamente. Además, la pecera tiene un
orificio que drena la mezcla a razón de 1,5 L/min. Después de 10 min el niño
piensa que sus peces se pueden morir, por lo que decide agregarle 0,25 kg de
sal, la cual se disuelve de manera perfecta. ¿Cuál será la cantidad de sal
después de 5 min?

{{< details "Solución" >}}

El volumen crece 0,5 L por minuto: $V = 10+0{,}5t$. A los 15 min es de 17,5 L,
menos que la capacidad, así que no hay rebose. El agua que entra no trae sal. Si
$S$ es la sal en kg,

$$
\frac{dS}{dt} = -\frac{1{,}5\,S}{10+0{,}5t} = -\frac{3S}{20+t} \quad\Rightarrow\quad S = \frac{C}{(20+t)^3}
$$

Con $S(0) = 1$, a los 10 min queda

$$
S(10) = \left(\frac{20}{30}\right)^3 = \frac{8}{27}\ \text{kg}
$$

Se agrega $\frac{1}{4}$ kg y la cantidad pasa a $\frac{8}{27}+\frac{1}{4} =
\frac{59}{108}$ kg. En los 5 min siguientes se multiplica por
$\left(\frac{30}{35}\right)^3$:

$$
S(15) = \frac{59}{108}\left(\frac{6}{7}\right)^3 = \frac{118}{343} \approx 0{,}344\ \text{kg}
$$

{{< /details >}}

## Problema 4

(3 puntos) Sea $f: \mathbb{R}^+ \to \mathbb{R}$ una función diferenciable e
integrable.

**a)** Halle la función $f$ que satisface la expresión

$$
\int ax^2f(x)\,dx = xf(x)-bx^2+c, \qquad a, b, c > 0
$$

**b)** Si $f(1) = 0$, calcule el valor de $f(2)$.

{{< details "Solución" >}}

**a)** Se derivan los dos lados: $ax^2f = (xf)'-2bx$. Con $h = xf$ la ecuación
es de variables separables:

$$
h' = axh+2bx = x(ah+2b)
$$

$$
\frac{1}{a}\ln|ah+2b| = \frac{x^2}{2}+C_1 \quad\Rightarrow\quad h = Ce^{ax^2/2}-\frac{2b}{a}
$$

$$
f(x) = \frac{1}{x}\left(Ce^{ax^2/2}-\frac{2b}{a}\right)
$$

**b)** De $f(1) = 0$ se obtiene $C = \frac{2b}{a}e^{-a/2}$. Entonces

$$
f(2) = \frac{1}{2}\cdot\frac{2b}{a}\left(e^{2a-a/2}-1\right) = \frac{b}{a}\left(e^{3a/2}-1\right)
$$

{{< /details >}}

## Problema 5

(4 puntos) Sea $f: I = [a, b] \subset \mathbb{R} \to \mathbb{R}$ una función
integrable sobre $I$. Usando sumas de Riemann, pruebe que para cualquier número
real $c \ne 0$ se tiene

$$
\int_a^bf(x)\,dx = \frac{1}{c}\int_{ca}^{cb}f\left(\frac{x}{c}\right)dx
$$

{{< details "Solución" >}}

Sea $g(y) = f\left(\frac{y}{c}\right)$, definida en el intervalo de extremos
$ca$ y $cb$.

**La función $g$ es integrable.** Una partición $\{x_i\}$ de $[a, b]$ da la
partición $\{cx_i\}$ del otro intervalo. En cada parte, $g$ toma los mismos
valores que $f$ en la parte correspondiente, así que los supremos y los ínfimos
coinciden. Las longitudes quedan multiplicadas por $|c|$. Entonces la diferencia
entre la suma superior y la inferior de $g$ es $|c|$ veces la de $f$, y se puede
hacer tan pequeña como se quiera.

**El valor de la integral.** Se toman $x_i = a+i\,\Delta x$, con $\Delta x =
\frac{b-a}{n}$, y los puntos $y_i = cx_i$. El paso es $\Delta y = c\,\Delta x$,
negativo si $c \lt 0$, lo que corresponde a integrar de $ca$ a $cb$ en ese
orden:

$$
\sum_{i=1}^ng(y_i)\,\Delta y = c\sum_{i=1}^nf(x_i)\,\Delta x
$$

Cuando $n \to \infty$, el lado izquierdo tiende a
$\int_{ca}^{cb}f\left(\frac{y}{c}\right)dy$ y el derecho a $c\int_a^bf(x)\,dx$.
Al dividir entre $c$ se obtiene la igualdad.

{{< /details >}}

## Problema 6

(4 puntos) Sean $a, b, c \in \mathbb{R}^+$, con $a^2 > b^2+c^2$. Calcule

$$
\int \frac{1}{a+b\cos x+c\operatorname{sen} x}\,dx
$$

{{< details "Solución" >}}

Con $u = \tan\frac{x}{2}$ la integral queda

$$
\int \frac{2\,du}{(a-b)u^2+2cu+(a+b)}
$$

Como $a > b$, se multiplica arriba y abajo por $a-b$ y se completa el cuadrado:

$$
(a-b)^2u^2+2c(a-b)u+a^2-b^2 = \left[(a-b)u+c\right]^2+D^2
$$

con $D = \sqrt{a^2-b^2-c^2}$, que es real por la hipótesis. Entonces

$$
\int \frac{dx}{a+b\cos x+c\operatorname{sen} x} = \frac{2}{D}\arctan\frac{(a-b)\tan\frac{x}{2}+c}{D} + C
$$

{{< /details >}}

## Problema 7

(Opcional) Puede cambiar cualquiera de las preguntas de 4 puntos por esta.
Muestre que la función $f: [a, b] \to \mathbb{R}$ definida por

$$
f(x) = \begin{cases} 1, & x \in \mathbb{Q}\cap[a, b] \\ 0, & x \notin \mathbb{Q}\cap[a, b] \end{cases}
$$

no es integrable según Riemann.

{{< details "Solución" >}}

Sea $P$ cualquier partición de $[a, b]$, con $a \lt b$. En cada intervalo
$[x_{i-1}, x_i]$ hay números racionales e irracionales. Por eso el supremo de
$f$ es 1 y el ínfimo es 0:

$$
U(f, P) = \sum_i1\cdot\Delta x_i = b-a, \qquad L(f, P) = \sum_i0\cdot\Delta x_i = 0
$$

Esto vale para toda partición. La integral superior es $b-a$ y la inferior es 0.
Como son distintas, $f$ no es integrable.

{{< /details >}}
