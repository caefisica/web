---
title: "Cálculo II: examen de aplazados 2021-I"
layout: "exam"
exam: "Examen de aplazados"
semester: "2021-I"
original: "https://drive.google.com/file/d/1NU3Xvgy72OEKm2M3Nj6Gk4L5vhl5xNX4/view"
date: 2026-12-22
draft: false
math: true
---

La hoja no indica el semestre. Se ubica en 2021-I por la fecha del archivo.

## Problema 1

Calcule la siguiente integral:

$$
\int\left(\frac{\operatorname{sen} x\cdot e^{(\tan x)^2}}{(\cos x)^2}+\ln\left(x+\sqrt{1+x^2}\right)\right)dx
$$

**Nota:** el primer término, tal como está impreso, no tiene una primitiva
elemental. Con $(\cos x)^3$ en el denominador sí la tiene. Es probable que el
exponente sea una errata.

{{< details "Solución" >}}

Se resuelve con $(\cos x)^3$ en el denominador del primer término.

**Primer término.** Con $u = \tan^2 x$ se tiene $du = 2\tan x\sec^2 x\,dx =
\frac{2\operatorname{sen} x}{\cos^3 x}\,dx$:

$$
\int \frac{\operatorname{sen} x\,e^{\tan^2 x}}{\cos^3 x}\,dx = \frac{1}{2}e^{\tan^2 x}
$$

**Segundo término.** La derivada de $\ln\left(x+\sqrt{1+x^2}\right)$ es
$\frac{1}{\sqrt{1+x^2}}$. Por partes,

$$
\int \ln\left(x+\sqrt{1+x^2}\right)dx = x\ln\left(x+\sqrt{1+x^2}\right)-\sqrt{1+x^2}
$$

La suma es

$$
\frac{1}{2}e^{\tan^2 x}+x\ln\left(x+\sqrt{1+x^2}\right)-\sqrt{1+x^2}+C
$$

{{< /details >}}

## Problema 2

**a)** Sea $f(x) = k$ ($k > 0$) la función constante definida en $I = [a, b]$ y
$P$ una partición de $[a, b]$. Pruebe que $\underline{S}(f, P) = \overline{S}(f,
P)$.

**b)** Calcule $f(0)$ sabiendo que $f(\pi) = 2$ y

$$
\int_0^\pi\left[f(x)+f''(x)\right]\operatorname{sen}(x)\,dx = 5
$$

{{< details "Solución" >}}

**a)** Sea $P = \{x_0, x_1, \dots, x_n\}$. En cada intervalo $f$ solo toma el
valor $k$, así que el ínfimo y el supremo son $k$:

$$
\underline{S}(f, P) = \sum_{i=1}^nk\,(x_i-x_{i-1}) = k(b-a) = \overline{S}(f, P)
$$

**b)** Se integra por partes dos veces el término con $f''$:

$$
\int_0^\pi f''\operatorname{sen} x\,dx = \left[f'\operatorname{sen} x-f\cos x\right]_0^\pi-\int_0^\pi f\operatorname{sen} x\,dx
$$

La última integral se cancela con el otro término del enunciado. Como
$\operatorname{sen} 0 = \operatorname{sen}\pi = 0$,

$$
5 = f(\pi)+f(0) \quad\Rightarrow\quad f(0) = 3
$$

{{< /details >}}

## Problema 3

**a)** Sabiendo que

$$
\int_0^{+\infty}\frac{\cos x}{\sqrt{x}}\,dx = \sqrt{\frac{\pi}{2}}
$$

halle el valor, si existe, de

$$
\int_0^{+\infty}\frac{\operatorname{sen} x}{\sqrt{x^3}}\,dx
$$

**b)** Demuestre que

$$
\int_a^b\frac{dx}{b-x}
$$

converge si $0 \lt p \lt 1$ y diverge si $p > 1$.

**Nota:** en la parte b) falta el exponente $p$. El denominador debe ser
$(b-x)^p$.

{{< details "Solución" >}}

**a)** Por partes, con $u = \operatorname{sen} x$ y $dv = x^{-3/2}\,dx$, es
decir, $v = -2x^{-1/2}$:

$$
\int_0^{+\infty}\frac{\operatorname{sen} x}{\sqrt{x^3}}\,dx = \left[-\frac{2\operatorname{sen} x}{\sqrt{x}}\right]_0^{+\infty}+2\int_0^{+\infty}\frac{\cos x}{\sqrt{x}}\,dx
$$

El corchete vale 0. En infinito el numerador es acotado, y cerca de cero
$\frac{\operatorname{sen} x}{\sqrt{x}}$ se comporta como $\sqrt{x}$. La integral
existe y vale

$$
2\sqrt{\frac{\pi}{2}} = \sqrt{2\pi}
$$

**b)** Con $a \lt b$, el integrando no es acotado en $x = b$. Para $p \ne 1$,

$$
\int_a^{b-\varepsilon}\frac{dx}{(b-x)^p} = \frac{(b-a)^{1-p}-\varepsilon^{1-p}}{1-p}
$$

Si $0 \lt p \lt 1$, el exponente $1-p$ es positivo y $\varepsilon^{1-p} \to 0$.
La integral converge a $\frac{(b-a)^{1-p}}{1-p}$.

Si $p > 1$, el exponente es negativo y $\varepsilon^{1-p} \to \infty$. La
integral diverge.

En el caso $p = 1$ también diverge, porque queda $\ln(b-a)-\ln\varepsilon \to
\infty$.

{{< /details >}}

## Problema 4

**a)** Grafique y calcule la medida del área de la región limitada por las
gráficas de $y = 4-\ln(x+1)$, $y = \ln(x+1)$ y la recta $x = 0$.

**b)** A la gráfica de $y^2 = 12x$, en el punto cuya abscisa es 6, se le ha
trazado una tangente. Calcule el volumen del sólido generado al girar alrededor
del eje $x$ la región limitada por la tangente trazada, el eje $x$ y la
parábola.

{{< details "Solución" >}}

**a)** Las curvas se cortan donde $\ln(x+1) = 2$, es decir, en $x = e^2-1$ e
$y = 2$.

{{< svg src="area.typ" alt="La curva decreciente 4 - ln(x+1) y la curva creciente ln(x+1). La región entre ellas va desde x = 0 hasta el corte en x = 6,39, y = 2." >}}

$$
A = \int_0^{e^2-1}\left[4-2\ln(x+1)\right]dx
$$

Con $u = x+1$ y $\int \ln u\,du = u\ln u-u$:

$$
A = 4(e^2-1)-2\left[u\ln u-u\right]_1^{e^2} = 4(e^2-1)-2(e^2+1) = 2(e^2-3) \approx 8{,}78
$$

**b)** Se toma la rama superior. En $x = 6$, $y = 6\sqrt{2}$. De $2yy' = 12$
sale la pendiente $\frac{1}{\sqrt{2}}$. La tangente es

$$
y = \frac{x+6}{\sqrt{2}}
$$

y corta al eje $x$ en $x = -6$. El sólido es un cono de altura 12 y radio
$6\sqrt{2}$, menos el paraboloide que genera la parábola entre 0 y 6:

$$
V = \frac{\pi(6\sqrt{2})^2\cdot 12}{3}-\pi\int_0^612x\,dx = 288\pi-216\pi = 72\pi
$$

{{< /details >}}

## Problema 5

Halle, por integración, el área lateral del cono engendrado al hacer girar el
segmento de recta que une el origen con el punto $(a, b)$ alrededor de $OX$.

{{< details "Solución" >}}

Se toma $a > 0$. El segmento es $y = \frac{b}{a}x$, con $0 \le x \le a$. El
elemento de arco es

$$
ds = \sqrt{1+\frac{b^2}{a^2}}\,dx = \frac{\sqrt{a^2+b^2}}{a}\,dx
$$

El área lateral es

$$
S = \int_0^a2\pi|y|\,ds = 2\pi\,\frac{|b|}{a}\cdot\frac{\sqrt{a^2+b^2}}{a}\int_0^ax\,dx = \pi|b|\sqrt{a^2+b^2}
$$

Coincide con la fórmula $\pi rg$, con radio $r = |b|$ y generatriz $g =
\sqrt{a^2+b^2}$.

{{< /details >}}
