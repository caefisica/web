---
title: "Física Matemática III: examen final 2021-I"
layout: "exam"
exam: "Examen final"
semester: "2021-I"
author: "juan-carlos-gonzalez-gonzalez"
original: "https://drive.google.com/file/d/1s_eyDrNZAiVXO9XGj4WKAMDA80_161l_/view"
date: 2026-12-22
draft: false
math: true
---

Examen de setiembre de 2021.

## Problema 1

**Funciones de Green.** Resuelva la ecuación diferencial $y'' - k^2y = f(x)$
dentro del intervalo $0 \le x \le L$, donde la función $f(x) =
F_0\,\delta(x-\xi)$, sujeta a las condiciones de frontera $y(0) = y(L) = 0$.

{{< details "Solución" >}}

Para $x \neq \xi$ la ecuación es homogénea. Las soluciones que cumplen cada
condición de frontera son $A\operatorname{senh}kx$ a la izquierda de $\xi$ y
$B\operatorname{senh}k(L-x)$ a la derecha. En $x = \xi$ la función es continua y
su derivada salta $F_0$:

$$
A\operatorname{senh}k\xi = B\operatorname{senh}k(L-\xi)
$$

$$
-kB\cosh k(L-\xi) - kA\cosh k\xi = F_0
$$

Al resolver el sistema aparece $\operatorname{senh}kL$ en el denominador:

$$
y(x) = -\frac{F_0}{k\operatorname{senh}kL}
\begin{cases}
\operatorname{senh}kx\,\operatorname{senh}k(L-\xi), & 0 \le x \le \xi \\
\operatorname{senh}k\xi\,\operatorname{senh}k(L-x), & \xi \le x \le L
\end{cases}
$$

{{< /details >}}

## Problema 2

**Cálculo variacional.** Considere dos péndulos fabricados de varillas muy
ligeras (peso despreciable) de longitud $L$ y en un extremo se encuentra una
masa $m$, acopladas por un resorte de constante $k$, como se muestra en la
figura. Encuentre las ecuaciones de movimiento de dicho cuerpo, e integre dichas
ecuaciones para hallar las soluciones $\theta_1(t)$ y $\theta_2(t)$. [Ayuda:
considere que los desplazamientos angulares $\theta_1$ y $\theta_2$ son muy
pequeños.]

{{< svg src="pendulos.typ" alt="Dos péndulos de longitud L y masa m colgados del mismo techo, desviados los ángulos θ1 y θ2, con las masas unidas por un resorte k" >}}

{{< details "Solución" >}}

Suponemos que el resorte tiene su longitud natural cuando los péndulos cuelgan
verticales. Para ángulos pequeños su estiramiento es $L(\theta_2-\theta_1)$ y

$$
\mathcal L = \frac{mL^2}{2}\left(\dot\theta_1^2+\dot\theta_2^2\right) - \frac{mgL}{2}\left(\theta_1^2+\theta_2^2\right) - \frac{kL^2}{2}(\theta_2-\theta_1)^2
$$

Las ecuaciones de Euler-Lagrange son

$$
\ddot\theta_1 + \frac{g}{L}\theta_1 + \frac{k}{m}(\theta_1-\theta_2) = 0, \qquad
\ddot\theta_2 + \frac{g}{L}\theta_2 + \frac{k}{m}(\theta_2-\theta_1) = 0
$$

La suma $S = \theta_1+\theta_2$ y la diferencia $D = \theta_1-\theta_2$ se
desacoplan:

$$
\ddot S + \omega_1^2S = 0, \quad \omega_1^2 = \frac{g}{L}; \qquad
\ddot D + \omega_2^2D = 0, \quad \omega_2^2 = \frac{g}{L}+\frac{2k}{m}
$$

Por lo tanto,

$$
\theta_1(t) = A\cos(\omega_1t+\alpha) + B\cos(\omega_2t+\beta)
$$

$$
\theta_2(t) = A\cos(\omega_1t+\alpha) - B\cos(\omega_2t+\beta)
$$

Las constantes $A$, $B$, $\alpha$ y $\beta$ salen de las condiciones iniciales.
En el primer modo los péndulos oscilan juntos y el resorte no se deforma. En el
segundo oscilan en sentidos opuestos.

{{< /details >}}

## Problema 3

**Aproximación de Born de primer orden.** Trate el problema de valores propios
por la teoría de perturbación de primer orden en la siguiente ecuación
diferencial:

$$
\frac{d^2y}{dx^2} + \epsilon\operatorname{sen}\left(\frac{\pi x}{L}\right)y = \lambda y
\qquad (0 \le x \le L)
$$

$$
y(0) = y(L) = 0
$$

donde $\epsilon$ es un parámetro pequeño. Encuentre los valores propios
perturbados y no perturbados, así como las funciones propias de la ecuación
diferencial.

{{< details "Solución" >}}

**Sin perturbación.** Con $\epsilon = 0$,

$$
y_n^{(0)} = \sqrt{\frac{2}{L}}\operatorname{sen}\frac{n\pi x}{L}, \qquad
\lambda_n^{(0)} = -\frac{n^2\pi^2}{L^2}, \qquad n = 1, 2, 3, \ldots
$$

**Elementos de matriz.** Definimos

$$
V_{mn} = \frac{2}{L}\int_0^L\operatorname{sen}\frac{m\pi x}{L}
\operatorname{sen}\frac{\pi x}{L}\operatorname{sen}\frac{n\pi x}{L}\,dx
$$

La integral es cero si $m+n$ es impar. Si $m+n$ es par,

$$
V_{mn} = \frac{2}{\pi}\left[\frac{1}{1-(m-n)^2} - \frac{1}{1-(m+n)^2}\right]
$$

**Valores propios a primer orden.** La corrección es $\epsilon V_{nn}$:

$$
\lambda_n \approx -\frac{n^2\pi^2}{L^2} + \frac{8\epsilon}{\pi}\,\frac{n^2}{4n^2-1}
$$

**Funciones propias a primer orden.** Como $\lambda_n^{(0)}-\lambda_m^{(0)} =
(m^2-n^2)\pi^2/L^2$,

$$
y_n \approx \sqrt{\frac{2}{L}}\left[\operatorname{sen}\frac{n\pi x}{L} + \frac{\epsilon L^2}{\pi^2}\sum_{\substack{m\neq n\\ m+n\ \text{par}}}
\frac{V_{mn}}{m^2-n^2}\operatorname{sen}\frac{m\pi x}{L}\right]
$$

{{< /details >}}

## Problema 4

**Análisis tensorial.** Escriba cada una de las siguientes series utilizando la
convención de la suma:

a) $\displaystyle d\phi = \frac{\partial\phi}{\partial x^1}dx^1 +
\frac{\partial\phi}{\partial x^2}dx^2 + \cdots + \frac{\partial\phi}{\partial
x^N}dx^N$

b) $\displaystyle \frac{d\bar x^k}{dt} = \frac{\partial\bar x^k}{\partial
x^1}\frac{dx^1}{dt} + \frac{\partial\bar x^k}{\partial x^2}\frac{dx^2}{dt} +
\cdots + \frac{\partial\bar x^k}{\partial x^N}\frac{dx^N}{dt}$

c) $(x^1)^2 + (x^2)^2 + (x^3)^2 + \cdots + (x^N)^2$

{{< details "Solución" >}}

Un índice repetido indica una suma de $1$ a $N$.

$$
\text{a)}\quad d\phi = \frac{\partial\phi}{\partial x^i}\,dx^i
$$

$$
\text{b)}\quad \frac{d\bar x^k}{dt} = \frac{\partial\bar x^k}{\partial x^i}\,\frac{dx^i}{dt}
$$

$$
\text{c)}\quad x^ix^i
$$

En b) el índice $k$ es libre, así que la expresión representa $N$ ecuaciones. En
c) los superíndices numeran coordenadas y no son potencias. En coordenadas
cartesianas también se escribe $x_ix^i$.

{{< /details >}}
