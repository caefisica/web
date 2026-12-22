---
title: "Cálculo II: examen parcial 2022-II (Saldaña)"
layout: "exam"
exam: "Examen parcial (Saldaña)"
semester: "2022-II"
author: "jose-saldana-tovar"
original: "https://drive.google.com/file/d/1gVSgFz_kdyIWJ9x5XCICRR81WAQaRg3V/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(1 punto cada una) Justifique la veracidad o falsedad de las siguientes
afirmaciones.

**a)** Sean $a \lt b$ y $f$ una función integrable en $[a, b]$. Entonces

$$
\int_a^bf(x)\,dx \le \int_a^b|f(x)|\,dx
$$

**b)** Si $f$ es una función continua por tramos en $[a, b]$ y $g$ es una
función diferenciable en $[a, b]$, entonces $f+g$ es una función integrable en
$[a, b]$.

**c)** Sea $f: [a, b] \to \mathbb{R}$. Si $|f|+2$ es integrable sobre $[a, b]$,
entonces $f$ también es integrable sobre $[a, b]$.

**d)** Si $f(x) = x+|x-1|$ y

$$
F(x) = \begin{cases} x, & x \lt 1 \\ x^2-x+1, & x \le 1 \end{cases}
$$

entonces $F$ es una antiderivada de $f$ en $\langle-\infty, \infty\rangle$.

**e)** Si $P_1$ y $P_2$ son dos particiones del intervalo $I = [a, b]$ tales que
$P_2 \subset P_1$, entonces $\lVert P_1\rVert \lt \lVert P_2\rVert$.

**Nota:** en la parte d) la segunda condición debe ser $x \ge 1$.

{{< details "Solución" >}}

**a)** Verdadera. Si $f$ es integrable, $|f|$ también lo es. Como $f(x)
\le |f(x)|$ para todo $x$, la integral conserva el orden.

**b)** Verdadera. Una función continua por tramos es acotada y tiene un número
finito de discontinuidades, así que es integrable. Una función diferenciable es
continua, y por eso integrable. La suma de dos funciones integrables es
integrable.

**c)** Falsa. Sea $f(x) = 1$ si $x$ es racional y $f(x) = -1$ si es irracional.
Entonces $|f|+2 = 3$ es constante e integrable, pero $f$ no lo es: sus sumas
superiores valen $b-a$ y las inferiores valen $-(b-a)$.

**d)** Verdadera, con la condición corregida. Si $x \lt 1$, $f(x) = x+1-x = 1$ y
$F'(x) = 1$. Si $x > 1$, $f(x) = 2x-1$ y $F'(x) = 2x-1$. En $x = 1$ los dos
tramos valen 1, y las derivadas laterales valen 1, igual que $f(1)$.

**e)** Falsa. Solo se puede asegurar $\lVert P_1\rVert \le \lVert P_2\rVert$. En
$[0, 2]$, con $P_2 = \{0, 1, 2\}$ y $P_1 = \left\{0, \frac{1}{2}, 1, 2\right\}$,
se cumple $P_2 \subset P_1$ y las dos normas valen 1.

{{< /details >}}

## Problema 2

(3 puntos) Sea la función $f: \,]0, +\infty[\, \to \mathbb{R}$ definida por

$$
f(x) = \sum_{k=0}^n\ln((k+1)x)
$$

Halle la función primitiva de $f$ y luego verifique por definición.

{{< details "Solución" >}}

Cada término es $\ln(k+1)+\ln x$. Al sumar los $n+1$ términos,

$$
f(x) = \ln((n+1)!)+(n+1)\ln x
$$

Como $\int \ln x\,dx = x\ln x-x$, la primitiva es

$$
F(x) = x\ln((n+1)!)+(n+1)(x\ln x-x)+C
$$

**Verificación.** Para $x > 0$,

$$
F'(x) = \ln((n+1)!)+(n+1)(\ln x+1-1) = \sum_{k=0}^n\left[\ln(k+1)+\ln x\right] = f(x)
$$

{{< /details >}}

## Problema 3

(4 puntos) Usando sumatorias, calcule el área de la región limitada por las
gráficas de $f(x) = 2^{-x}$, $x = -3$, $x = 0$ y el eje $X$.

{{< details "Solución" >}}

Se divide $[-3, 0]$ en $n$ partes iguales, con $\Delta x = \frac{3}{n}$ y $x_i =
\frac{3i}{n}-3$. Entonces $f(x_i) = 8r^i$, con $r = 2^{-3/n}$. La suma es
geométrica:

$$
S_n = \frac{3}{n}\sum_{i=1}^n8r^i = \frac{3}{n}\cdot\frac{8r(1-r^n)}{1-r}
$$

Como $r^n = \frac{1}{8}$, queda

$$
S_n = 7r\cdot\frac{3/n}{1-2^{-3/n}}
$$

Cuando $n \to \infty$, $r \to 1$. Con $h = \frac{3}{n}$, el cociente
$\frac{h}{1-2^{-h}}$ tiende a $\frac{1}{\ln 2}$. El área es

$$
A = \frac{7}{\ln 2} \approx 10{,}1
$$

{{< /details >}}

## Problema 4

(4 puntos) Calcule el siguiente límite:

$$
\lim_{x\to 1}\frac{\displaystyle\int_a^x\ln(3t-3t^2+t^3)\,dt}{(1-x)^3}
$$

**Nota:** el resultado depende de $a$. El caso que da la forma $\frac{0}{0}$ es
$a = 1$.

{{< details "Solución" >}}

El argumento del logaritmo es $3t-3t^2+t^3 = 1-(1-t)^3$, positivo para $t > 0$.

**Caso $a = 1$.** El numerador y el denominador tienden a cero. Por la regla de
L'Hôpital y el teorema fundamental del cálculo,

$$
\lim_{x\to 1}\frac{\ln\left[1-(1-x)^3\right]}{-3(1-x)^2}
$$

Para $x$ cerca de 1, $\ln\left[1-(1-x)^3\right]$ se comporta como $-(1-x)^3$. El
cociente se comporta como $\frac{1-x}{3}$ y **el límite es 0**.

**Caso $a > 0$, $a \ne 1$.** El numerador tiende a
$\int_a^1\ln\left[1-(1-t)^3\right]dt$, que es un número negativo. Si $a \lt 1$,
el logaritmo es negativo entre $a$ y 1. Si $a > 1$, el logaritmo es positivo,
pero se integra de mayor a menor.

El denominador tiende a cero y cambia de signo. El cociente tiende a $-\infty$
por la izquierda y a $+\infty$ por la derecha, así que el límite no existe.

{{< /details >}}

## Problema 5

Suponga que $f$ y $g$ son integrables sobre $[a, b]$.

**a)** (2 puntos) Pruebe la desigualdad de Cauchy-Schwarz:

$$
\left(\int_a^bf\cdot g\right)^2 \le \left(\int_a^bf^2\right)\left(\int_a^bg^2\right)
$$

Sugerencia: use el hecho de que $(f-\lambda g)^2 \ge 0$ para algún $\lambda \in
\mathbb{R}$.

**b)** (2 puntos) Pruebe que

$$
\left(\int_0^1f\right)^2 \le \int_0^1f^2
$$

¿Sigue siendo verdadero el resultado si 0 y 1 se reemplazan por $a$ y $b$?

{{< details "Solución" >}}

**a)** Sean $A = \int_a^bf^2$, $B = \int_a^bfg$ y $G = \int_a^bg^2$. Para todo
$\lambda$ real,

$$
0 \le \int_a^b(f-\lambda g)^2 = A-2\lambda B+\lambda^2G
$$

Si $G > 0$, se elige $\lambda = \frac{B}{G}$. Queda $A-\frac{B^2}{G} \ge 0$, es
decir, $B^2 \le AG$.

Si $G = 0$, se cumple $A-2\lambda B \ge 0$ para todo $\lambda$. Eso solo es
posible si $B = 0$, y la desigualdad también se cumple.

**b)** Se aplica la parte a) en $[0, 1]$ con $g = 1$. Como $\int_0^11^2 = 1$,
sale la desigualdad pedida.

En $[a, b]$ la misma cuenta da

$$
\left(\int_a^bf\right)^2 \le (b-a)\int_a^bf^2
$$

El resultado sin el factor $b-a$ sigue siendo verdadero si $b-a \le 1$, pero
**no en general**. Con $f = 1$ en $[0, 2]$, el lado izquierdo vale 4 y
$\int_0^2f^2 = 2$.

{{< /details >}}
