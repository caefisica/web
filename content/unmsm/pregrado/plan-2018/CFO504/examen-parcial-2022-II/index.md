---
title: "Física Matemática III: examen parcial 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1qBm23Z2ZIQ-W4hS1xnhpls4n3fVO8mSj/view"
date: 2026-12-22
draft: false
math: true
---

Resuelva los problemas propuestos en forma detallada y ordenada.

## Problema 1

**Forma canónica.** Halle la forma canónica de las siguientes ecuaciones:

a) (2 puntos) $e^{2y}u_{xx} + 2e^yu_{xy} + u_{yy} + u_x + u_y = 0$,

b) (2 puntos) $x^2u_{xx} + 2x\operatorname{sen}(2y)u_{xy} +
\operatorname{sen}^2(2y)u_{yy} - \operatorname{sen}(4y)u_y = 0$.

{{< details "Solución" >}}

Las dos ecuaciones son parabólicas, porque $B^2-AC = 0$. Hay una sola familia de
características, y la otra coordenada se elige libremente.

**a)** Las características cumplen $dx/dy = e^y$. Tomamos $\xi = x-e^y$, $\eta =
y$. Entonces $u_x = u_\xi$ y $u_y = -e^yu_\xi+u_\eta$, y al reemplazar queda

$$
u_{\eta\eta} + u_\eta + \left(1-2e^\eta\right)u_\xi = 0
$$

**b)** Las características cumplen $dy/dx = \operatorname{sen}(2y)/x$, cuya
integral es $\tan y = c\,x^2$. Tomamos $\xi = \tan y/x^2$, $\eta = x$:

$$
\eta^2u_{\eta\eta} - \frac{2\xi\left(3-5\xi^2\eta^4\right)}{1+\xi^2\eta^4}\,u_\xi = 0
$$

{{< /details >}}

## Problema 2

**Método de las características.** Resolver las siguientes ecuaciones utilizando
el método de las características:

a) (2 puntos) $u_{xx} + 8u_{xy} + 16u_{yy} + 32u_x + 128u_y + 192u = 0$,

b) (2 puntos) $u_{xx} - 2\cos(x)u_{xy} - \operatorname{sen}^2(x)u_{yy} +
\operatorname{sen}(x)u_y = 0$.

{{< details "Solución" >}}

**a)** Con el operador $D = \partial_x+4\partial_y$ la ecuación es

$$
\left(D^2 + 32D + 192\right)u = (D+8)(D+24)u = 0
$$

En las coordenadas $\xi = y-4x$, $\eta = x$ se tiene $D = \partial_\eta$, y
queda una ecuación ordinaria con coeficientes constantes. La solución general es

$$
u(x,y) = e^{-8x}f(y-4x) + e^{-24x}g(y-4x)
$$

**b)** Aquí $B^2-AC = \cos^2x+\operatorname{sen}^2x = 1$ y la ecuación es
hiperbólica. Las características cumplen $dy/dx = -\cos x\pm1$, así que

$$
\xi = y+\operatorname{sen}x+x, \qquad \eta = y+\operatorname{sen}x-x
$$

En estas coordenadas los términos de primer orden se cancelan y queda
$u_{\xi\eta} = 0$. Por lo tanto,

$$
u(x,y) = f(y+\operatorname{sen}x+x) + g(y+\operatorname{sen}x-x)
$$

{{< /details >}}

## Problema 3

**Series de funciones ortogonales.**

a) (2 puntos) Expanda en una serie de Fourier en términos de funciones de Bessel
$\{J_0(\mu_kx)\}$ ($k = 1, 2, 3, \ldots$), en el intervalo $(0, 1)$ la función,

$$
f(x) = \begin{cases} 1 & \text{para } 0 < x \le \dfrac{1}{2}; \\[6pt] 0 & \text{para } \dfrac{1}{2} < x < 1. \end{cases}
$$

Calcule los tres primeros coeficientes no nulos de la serie.

b) (2 puntos) Expanda la función $f(\theta) = \operatorname{sen}^2\theta$, en
una serie de Fourier por el sistema ortogonal de polinomios de Legendre
$\{P_n(\cos\theta)\}$, en el segmento $0 < \theta < \pi$.

{{< details "Solución" >}}

**a)** Tomamos $\mu_k$ como los ceros positivos de $J_0$. Las funciones son
ortogonales con peso $x$, y

$$
c_k = \frac{\displaystyle\int_0^{1/2}xJ_0(\mu_kx)\,dx}{\displaystyle\int_0^1xJ_0^2(\mu_kx)\,dx}
= \frac{J_1(\mu_k/2)/(2\mu_k)}{J_1^2(\mu_k)/2}
= \frac{J_1(\mu_k/2)}{\mu_k\,J_1^2(\mu_k)}
$$

Con $\mu_1 = 2.4048$, $\mu_2 = 5.5201$ y $\mu_3 = 8.6537$,

$$
f(x) \approx 0.7698\,J_0(\mu_1x) + 0.6615\,J_0(\mu_2x) - 0.2830\,J_0(\mu_3x) + \cdots
$$

**b)** Con $u = \cos\theta$ se tiene $\operatorname{sen}^2\theta = 1-u^2$, y
$u^2 = \frac{1}{3}\left[2P_2(u)+P_0(u)\right]$. La serie es finita:

$$
\operatorname{sen}^2\theta = \frac{2}{3}P_0(\cos\theta) - \frac{2}{3}P_2(\cos\theta)
$$

{{< /details >}}

## Problema 4

**Cable colgante.** (4 puntos) Un cable pesado de longitud $l$ ($0 < x < l$), se
encuentra colgado de uno de sus extremos ($x = 0$) en el campo gravitacional
homogéneo de la Tierra. Halle la frecuencia de sus oscilaciones si su densidad
es $\rho(x) = \rho_0\left(1-\dfrac{x}{l}\right)^\nu$, donde $\nu > -1$.

Sugerencia: para resolver el problema de Sturm-Liouville obtenido utilice el
cambio de variable $1-\dfrac{x}{l} = \dfrac{\xi^2g}{4\lambda l(\nu+1)}$, y de la
función $X = \xi^{-\nu}v(\xi)$.

{{< details "Solución" >}}

La tensión en $x$ sostiene el peso del tramo que está debajo:

$$
T(x) = g\int_x^l\rho\,dx' = \frac{\rho_0gl}{\nu+1}\left(1-\frac{x}{l}\right)^{\nu+1}
$$

La ecuación de las oscilaciones pequeñas es $\rho\,u_{tt} = (Tu_x)_x$. Con $u =
X(x)\cos\omega t$, $\lambda = \omega^2$ y $s = 1-x/l$,

$$
sX'' + (\nu+1)X' + \frac{\lambda l(\nu+1)}{g}\,X = 0
$$

donde las derivadas son respecto de $s$. El cambio sugerido, $s =
\xi^2g/[4\lambda l(\nu+1)]$ y $X = \xi^{-\nu}v$, la convierte en la ecuación de
Bessel

$$
\xi^2v'' + \xi v' + (\xi^2-\nu^2)v = 0
$$

En el extremo libre ($\xi = 0$) la oscilación es acotada, así que $v =
J_\nu(\xi)$. En $x = 0$ el cable está fijo, y allí $\xi =
2\omega\sqrt{l(\nu+1)/g}$ debe ser un cero $\mu_k$ de $J_\nu$. Las frecuencias
son

$$
\omega_k = \frac{\mu_k}{2}\sqrt{\frac{g}{l(\nu+1)}}, \qquad J_\nu(\mu_k) = 0, \qquad k = 1, 2, 3, \ldots
$$

Para un cable uniforme, $\nu = 0$ y $\omega_1 \approx 1.20\sqrt{g/l}$.

{{< /details >}}

## Problema 5

**Membrana circular.** (4 puntos) Resuelva el siguiente problema de contorno,

$$
\begin{cases}
u_{tt} = a^2\,\dfrac{1}{r}\dfrac{\partial}{\partial r}\left(r\dfrac{\partial u}{\partial r}\right) + Ar^2, & 0 < r < r_0,\ 0 < t, \\[8pt]
|u(0,t)| < \infty, \quad u(r,0) = u_t(r,0) = 0, &
\end{cases}
$$

para los siguientes casos:

a) $u(r_0,t) = 0$;

b) $u_r(r_0,t) + hu(r_0,t) = 0$.

{{< details "Solución" >}}

Se separa una parte estática: $u = w(r)+v(r,t)$, donde $w$ equilibra la fuerza
$Ar^2$ y cumple la condición en $r_0$. La parte $v$ cumple la ecuación homogénea
con $v(r,0) = -w(r)$ y $v_t(r,0) = 0$. Por lo tanto,

$$
u(r,t) = w(r) - \sum_{k=1}^\infty c_k\,J_0\!\left(\frac{\mu_kr}{r_0}\right)\cos\frac{a\mu_kt}{r_0}
$$

donde $c_k$ son los coeficientes de Fourier-Bessel de $w$.

**a)** La parte estática es

$$
w(r) = \frac{A}{16a^2}\left(r_0^4-r^4\right)
$$

Los $\mu_k$ son los ceros positivos de $J_0$, y

$$
c_k = \frac{2Ar_0^4}{a^2}\,\frac{\mu_k^2-4}{\mu_k^5\,J_1(\mu_k)}
$$

**b)** Con $H = hr_0$, la parte estática es

$$
w(r) = \frac{A}{16a^2}\left(r_0^4 + \frac{4r_0^3}{h} - r^4\right)
$$

Los $\mu_k$ son las raíces positivas de $\mu J_1(\mu) = HJ_0(\mu)$, y

$$
c_k = \frac{2Ar_0^4}{a^2}\,\frac{H(\mu_k^2-4)+2\mu_k^2}{\mu_k^4\,(\mu_k^2+H^2)\,J_0(\mu_k)}
$$

Cuando $h \to \infty$ se recupera el resultado de a).

{{< /details >}}
