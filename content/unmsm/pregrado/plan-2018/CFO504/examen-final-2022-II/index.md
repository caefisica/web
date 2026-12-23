---
title: "Física Matemática III: examen final 2022-II"
layout: "exam"
exam: "Examen final"
semester: "2022-II"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1BcoZrtVh3AEzfibJm8ertZW5jCh7XJAL/view"
date: 2026-12-22
draft: false
math: true
---

Resuelva los problemas propuestos en forma detallada y ordenada.

## Problema 1

**Barra semiinfinita.** Halle la distribución de temperatura dentro de una barra
semiinfinita (considere que se encuentra en las coordenadas $0 < x < +\infty$),
si su extremo izquierdo se encuentra aislado térmicamente (es decir
$u_x(x,t)|_{x=0} = 0$). La distribución de temperatura inicial, dentro de la
barra está dada por la igualdad

$$
u(x,t)|_{t=0} = f(x)
$$

donde $f(x)$ es una función absolutamente integrable en el segmento $(0;
+\infty)$.

{{< details "Solución" >}}

La temperatura cumple $u_t = a^2u_{xx}$. Si se extiende $f$ a toda la recta como
función par, la solución también es par y su derivada en $x = 0$ se anula sola.
Con la solución fundamental de la ecuación del calor,

$$
u(x,t) = \frac{1}{2a\sqrt{\pi t}}\int_{-\infty}^{\infty}f(|\xi|)\,e^{-(x-\xi)^2/4a^2t}\,d\xi
$$

La parte con $\xi < 0$ se escribe sobre $\xi > 0$:

$$
u(x,t) = \frac{1}{2a\sqrt{\pi t}}\int_0^\infty f(\xi)\left[e^{-(x-\xi)^2/4a^2t} + e^{-(x+\xi)^2/4a^2t}\right]d\xi
$$

{{< /details >}}

## Problema 2

**Serie de Fourier-Bessel.** Desarrollar en una serie de Fourier por las
funciones de Bessel $\left\{J_0\!\left(\dfrac{\mu_k^{(0)}}{l}x\right)\right\}$
($k = 1, 2, 3, \ldots$), sobre el segmento $(0; 1)$ la función

$$
f(x) = \begin{cases} 1 & \text{para } 0 < x \le \frac{1}{2}; \\ 0 & \text{para } \frac{1}{2} < x < 1. \end{cases}
$$

{{< details "Solución" >}}

El segmento es $(0; 1)$, así que tomamos $l = 1$. Los $\mu_k^{(0)}$ son los
ceros positivos de $J_0$. Es la misma función del problema 3 a) del examen
parcial de este ciclo:

$$
f(x) = \sum_{k=1}^\infty\frac{J_1\!\left(\mu_k^{(0)}/2\right)}{\mu_k^{(0)}\,J_1^2\!\left(\mu_k^{(0)}\right)}\,J_0\!\left(\mu_k^{(0)}x\right)
$$

Los tres primeros coeficientes son $0.7698$, $0.6615$ y $-0.2830$. En $x =
\frac{1}{2}$ la serie converge a $\frac{1}{2}$.

{{< /details >}}

## Problema 3

**Función de Green.** Halle la función de Green para la ecuación de Laplace en
la semiesfera centrada en el origen, de radio $R$, que se encuentra en el
semiespacio $\{z > 0\}$.

{{< details "Solución" >}}

Buscamos $\nabla^2G = -\delta(\mathbf r-\mathbf r_0)$ con $G = 0$ en la
superficie. Para la esfera completa, la imagen de $\mathbf r_0$ está en $\mathbf
r_0^\ast = R^2\mathbf r_0/r_0^2$ y

$$
G_e(\mathbf r,\mathbf r_0) = \frac{1}{4\pi}\left[\frac{1}{|\mathbf r-\mathbf r_0|} - \frac{R}{r_0}\,\frac{1}{|\mathbf r-\mathbf r_0^\ast|}\right]
$$

La base plana $z = 0$ se cumple con la reflexión $\bar{\mathbf r}_0 =
(x_0,y_0,-z_0)$, con signo contrario:

$$
G(\mathbf r,\mathbf r_0) = G_e(\mathbf r,\mathbf r_0) - G_e(\mathbf r,\bar{\mathbf r}_0)
$$

De forma explícita,

$$
G = \frac{1}{4\pi}\left[\frac{1}{|\mathbf r-\mathbf r_0|} - \frac{1}{|\mathbf r-\bar{\mathbf r}_0|} - \frac{R}{r_0}\left(\frac{1}{|\mathbf r-\mathbf r_0^\ast|} - \frac{1}{|\mathbf r-\bar{\mathbf r}_0^\ast|}\right)\right]
$$

En $r = R$ se anula cada $G_e$. En $z = 0$ las distancias a cada punto y a su
reflejo son iguales, y los términos se cancelan de dos en dos. Las tres imágenes
están fuera de la semiesfera.

{{< /details >}}

## Problema 4

**Transformada de Fourier.** Utilice la transformada de Fourier compleja para
demostrar que

$$
V(x) = \frac{1}{2\sqrt{\pi t}}\int_{-\infty}^{\infty}f(u)\exp\left[-\frac{(x-u)^2}{4t}\right]du,
$$

es solución del problema de contorno

$$
\begin{cases}
\dfrac{\partial V}{\partial t} = \dfrac{\partial^2V}{\partial x^2}, & -\infty < x < \infty,\ t > 0; \\[8pt]
V|_{t=0} = f(x), & -\infty < x < \infty.
\end{cases}
$$

{{< details "Solución" >}}

Definimos $\hat V(k,t) = \int_{-\infty}^{\infty}V(x,t)\,e^{-ikx}\,dx$. La
ecuación se transforma en

$$
\frac{\partial\hat V}{\partial t} = -k^2\hat V, \qquad \hat V(k,0) = \hat f(k)
$$

cuya solución es $\hat V = \hat f(k)\,e^{-k^2t}$. La antitransformada del factor
gaussiano se obtiene al completar cuadrados:

$$
\frac{1}{2\pi}\int_{-\infty}^{\infty}e^{-k^2t}e^{ikx}\,dk
= \frac{e^{-x^2/4t}}{2\pi}\int_{-\infty}^{\infty}e^{-t(k-ix/2t)^2}\,dk
= \frac{1}{2\sqrt{\pi t}}\,e^{-x^2/4t}
$$

El producto de transformadas corresponde a una convolución, así que

$$
V(x,t) = \frac{1}{2\sqrt{\pi t}}\int_{-\infty}^{\infty}f(u)\exp\left[-\frac{(x-u)^2}{4t}\right]du
$$

Cuando $t \to 0^+$ la gaussiana tiene área $1$ y se concentra en $u = x$, y por
eso $V \to f(x)$ donde $f$ es continua.

{{< /details >}}

## Problema 5

**Método de las imágenes.** Halle el potencial del campo de una carga puntual
$q$ que se encuentra en el punto $M_0$ de la región limitada por dos planos
conductores ideales paralelos, los cuales se encuentran conectados a tierra.

{{< details "Solución" >}}

Colocamos los planos en $z = 0$ y $z = d$, y la carga en el eje $z$, a la altura
$z_0$, con $0 < z_0 < d$. Cada plano refleja la carga y todas las imágenes del
otro plano. Resultan dos filas infinitas:

- cargas $q$ en $z = z_0+2nd$;
- cargas $-q$ en $z = -z_0+2nd$, con $n = 0, \pm1, \pm2, \ldots$

En unidades gaussianas, con $\rho$ la distancia al eje,

$$
V(\rho,z) = q\sum_{n=-\infty}^{\infty}\left[\frac{1}{\sqrt{\rho^2+(z-z_0-2nd)^2}} - \frac{1}{\sqrt{\rho^2+(z+z_0-2nd)^2}}\right]
$$

Las dos filas son simétricas y de signo contrario respecto de $z = 0$ y de $z =
d$, así que $V = 0$ en ambos planos. Dentro de la región solo está la carga
real, que es el término $n = 0$ de la primera fila.

{{< /details >}}

## Problema 6

**Función delta.** Encuentre las expresiones para $\gamma(x)$, $\delta(x)$ y
$\delta'(x)$ a partir de las siguientes funciones auxiliares.

a) $\displaystyle \gamma(x) =
\frac{1}{\pi}\int_0^\infty\frac{\operatorname{sen}kx}{k}\,dk$

b) $\displaystyle f(x',x,\alpha) = \frac{1}{e^{\frac{x'-x}{\alpha}}+1}$

Compruebe que se cumplen las propiedades de la función delta. Realice las
gráficas para $\gamma(x)$, $\delta(x)$ y $\delta'(x)$.

{{< details "Solución" >}}

**a)** La integral vale $\pi/2$ para $x > 0$ y $-\pi/2$ para $x < 0$. Entonces
$\gamma(x) = \frac{1}{2}\operatorname{sgn}x$, un escalón de altura $1$. Sus
derivadas son

$$
\delta(x) = \gamma'(x) = \frac{1}{\pi}\int_0^\infty\cos kx\,dk, \qquad
\delta'(x) = -\frac{1}{\pi}\int_0^\infty k\operatorname{sen}kx\,dk
$$

Estas integrales se entienden como límites. Con un factor $e^{-\varepsilon k}$ y
$\varepsilon \to 0^+$,

$$
\gamma_\varepsilon = \frac{1}{\pi}\arctan\frac{x}{\varepsilon}, \qquad
\delta_\varepsilon = \frac{1}{\pi}\,\frac{\varepsilon}{x^2+\varepsilon^2}, \qquad
\delta'_\varepsilon = -\frac{1}{\pi}\,\frac{2\varepsilon x}{(x^2+\varepsilon^2)^2}
$$

{{< svg src="delta.typ" alt="Gráficas de γε, δε y δ'ε para ε igual a 0.6, 0.3 y 0.15: el escalón se vuelve más abrupto, el pico más alto y angosto, y la derivada más intensa a cada lado del origen" >}}

**b)** Cuando $\alpha \to 0^+$, $f$ tiende a $1$ si $x > x'$ y a $0$ si $x <
x'$. Es el escalón $\gamma(x-x') = \theta(x-x')$. Al derivar respecto de $x$,

$$
\delta(x-x') = \lim_{\alpha\to0^+}\frac{\partial f}{\partial x}
= \lim_{\alpha\to0^+}\frac{1}{4\alpha\cosh^2\!\left(\frac{x-x'}{2\alpha}\right)}
$$

$$
\delta'(x-x') = -\lim_{\alpha\to0^+}\frac{1}{4\alpha^2}\,
\frac{\tanh\!\left(\frac{x-x'}{2\alpha}\right)}{\cosh^2\!\left(\frac{x-x'}{2\alpha}\right)}
$$

**Propiedades.** En los dos casos:

- $\delta(x) = 0$ para $x \neq 0$, porque las funciones auxiliares tienden a
  cero allí.
- El área es $1$, porque $\int\delta\,dx = \gamma(\infty)-\gamma(-\infty) = 1$.
- Para una $F$ continua, el pico se concentra en $x'$ y $\int
  F(x)\,\delta(x-x')\,dx = F(x')$.
- $\delta$ es par y $\delta'$ es impar. Al integrar por partes, $\int
  F(x)\,\delta'(x-x')\,dx = -F'(x')$.

{{< /details >}}
