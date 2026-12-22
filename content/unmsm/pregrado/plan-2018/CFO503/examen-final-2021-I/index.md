---
title: "Mecánica Clásica II: examen final 2021-I"
layout: "exam"
exam: "Examen final"
semester: "2021-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1Ssb9-vQxdXsPe9iKNpbHxKtrlHCxms5y/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 3 horas. Cada pregunta vale 4 puntos.

## Problema 1

Una partícula de masa $m$ se mueve bajo la influencia de la gravedad a lo largo
de la espiral $z = k\varphi$, como se muestra en la figura, donde $r$ y $k$ son
constantes.

{{< img src="helice.png" alt="Hélice de eje vertical z y radio r. La partícula de masa m está sobre la hélice, a una altura z y con un ángulo φ." >}}

a) Hallar la hamiltoniana.

b) Hallar las ecuaciones de movimiento de Hamilton.

{{< details "Solución" >}}

**a)** En coordenadas cilíndricas, con $r$ constante y $\dot z = k\dot\varphi$,

$$
L = \tfrac12 m(r^2 + k^2)\dot\varphi^2 - mgk\varphi,\qquad
p_\varphi = m(r^2 + k^2)\dot\varphi.
$$

La hamiltoniana es

$$H = \frac{p_\varphi^2}{2m(r^2 + k^2)} + mgk\varphi.$$

**b)** Las ecuaciones de Hamilton son

$$\dot\varphi = \frac{p_\varphi}{m(r^2 + k^2)},\qquad \dot p_\varphi = -mgk.$$

De ellas, $\ddot\varphi = -gk/(r^2 + k^2)$: la aceleración angular es constante.
La altura cumple $\ddot z = -gk^2/(r^2 + k^2)$.

{{< /details >}}

## Problema 2

a) Encuentre la transformación canónica generada por $F(q,Q) = \lambda q^2\cot
Q$, donde $\lambda$ es una constante.

b) Si en la representación $(Q,P)$ la hamiltoniana es

$$
K(Q,P) = \left(\frac{2\lambda}{\mu}\cos^2 Q +
\frac{\mu\Omega^2}{2\lambda}\sin^2 Q\right)P,
$$

donde $\mu$ y $\Omega$ son constantes, encuentre la hamiltoniana $H(q,p)$ en la
representación $(q,p)$.

c) Encuentre el valor de $\lambda$ tal que $K(Q,P)$ sea independiente de $Q$ y
describa el movimiento en las representaciones $(Q,P)$ y $(q,p)$.

{{< details "Solución" >}}

**a)** Para una función generadora de primer tipo,

$$
p = \frac{\partial F}{\partial q} = 2\lambda q\cot Q,\qquad
P = -\frac{\partial F}{\partial Q} = \frac{\lambda q^2}{\sin^2 Q}.
$$

Despejamos las variables antiguas:

$$q = \sqrt{\frac{P}{\lambda}}\,\sin Q,\qquad p = 2\sqrt{\lambda P}\,\cos Q.$$

**b)** La función generadora no depende del tiempo, así que $H = K$. Con
$P\cos^2 Q = p^2/4\lambda$ y $P\sin^2 Q = \lambda q^2$,

$$H(q,p) = \frac{p^2}{2\mu} + \tfrac12\mu\Omega^2 q^2.$$

Es un oscilador armónico de masa $\mu$ y frecuencia $\Omega$.

**c)** $K$ no depende de $Q$ cuando los dos coeficientes son iguales,
$2\lambda/\mu = \mu\Omega^2/2\lambda$. Tomamos la raíz positiva:

$$\lambda = \frac{\mu\Omega}{2},\qquad K = \Omega P.$$

En $(Q,P)$ el momento $P$ es constante y $Q = \Omega t + Q_0$ crece de manera
uniforme. En $(q,p)$ el movimiento es oscilatorio:

$$
q = \sqrt{\frac{2P}{\mu\Omega}}\,\sin(\Omega t + Q_0),\qquad
p = \sqrt{2\mu\Omega P}\,\cos(\Omega t + Q_0).
$$

La energía es $E = \Omega P$. En el plano $(Q,P)$ la trayectoria es una recta
horizontal, y en el plano $(q,p)$ es una elipse.

{{< /details >}}

## Problema 3

Considere un movimiento unidimensional de una partícula con coordenada
generalizada $q$, cuya lagrangiana es

$$L = \frac12\left(\frac{\dot q^2}{q^4} - \frac{1}{q^2}\right).$$

a) Obtenga la hamiltoniana $H(q,p)$.

b) Utilizando la función generadora de primer tipo $F(q,Q) = -Q/q$, obtenga la
transformación $Q = pq^2$ y $P = 1/q$, donde $Q$ y $P$ representan
respectivamente la coordenada y el momento transformados. Verifique que esa
transformación es canónica.

c) Calcule la hamiltoniana transformada $K(Q,P)$ y resuelva las ecuaciones de
Hamilton para $Q(t)$ y $P(t)$. Considere $Q(0) = 1$ y $P(0) = 0$.

d) De los resultados anteriores calcule $q(t)$ y $p(t)$. Verifique
explícitamente que esta solución satisface la ecuación de Hamilton para
$H(q,p)$.

{{< details "Solución" >}}

**a)** El momento es $p = \partial L/\partial\dot q = \dot q/q^4$, de donde
$\dot q = pq^4$ y

$$H = p\dot q - L = \frac12\left(p^2q^4 + \frac{1}{q^2}\right).$$

**b)** De la función generadora,

$$
p = \frac{\partial F}{\partial q} = \frac{Q}{q^2}\;\Rightarrow\; Q = pq^2,
\qquad P = -\frac{\partial F}{\partial Q} = \frac1q.
$$

El corchete de Poisson confirma que es canónica:

$$
\{Q,P\} = \frac{\partial Q}{\partial q}\frac{\partial P}{\partial p} -
\frac{\partial Q}{\partial p}\frac{\partial P}{\partial q} =
0 - q^2\left(-\frac{1}{q^2}\right) = 1.
$$

**c)** Como $Q^2 = p^2q^4$ y $P^2 = 1/q^2$,

$$K = \tfrac12\left(Q^2 + P^2\right),\qquad \dot Q = P,\qquad \dot P = -Q.$$

Con $Q(0) = 1$ y $P(0) = 0$, la solución es $Q = \cos t$, $P = -\sin t$.

**d)** Invertimos la transformación:

$$q = \frac1P = -\frac{1}{\sin t},\qquad p = \frac{Q}{q^2} = \cos t\,\sin^2 t.$$

Comprobamos la primera ecuación de Hamilton, $\dot q = pq^4$:

$$
\dot q = \frac{\cos t}{\sin^2 t},\qquad
pq^4 = \frac{\cos t\,\sin^2 t}{\sin^4 t} = \frac{\cos t}{\sin^2 t}.
$$

La segunda es $\dot p = -\partial H/\partial q = -2p^2q^3 + 1/q^3$:

$$
\dot p = 2\sin t\cos^2 t - \sin^3 t,\qquad
-2p^2q^3 + \frac{1}{q^3} = 2\sin t\cos^2 t - \sin^3 t.
$$

En $t = 0$ se tiene $P = 0$, así que $q$ es infinita. La solución vale para $0 <
t < \pi$.

{{< /details >}}

## Problema 4

Considere una partícula descrita por la hamiltoniana

$$H = \frac{p^2}{2m} - kxe^{-\lambda t},$$

donde $m$ es la masa, y $k$ y $\lambda$ son constantes positivas.

a) Resuelva la ecuación de Hamilton-Jacobi

$$
\frac{\partial S}{\partial t} + H\left(x,\, p = \frac{\partial S}{\partial x},
\, t\right) = 0.
$$

b) Obtenga $x(t)$ y $p(t)$ para $x(0) = 0 = p(0)$.

c) Calcule la aceleración $a(t)$ y describa el movimiento de la partícula para
$t > 0$ y $t \gg 1/\lambda$.

{{< details "Solución" >}}

**a)** La hamiltoniana es lineal en $x$. Probamos $S = xf(t) - g(t)$:

$$x\dot f - \dot g + \frac{f^2}{2m} - kxe^{-\lambda t} = 0.$$

Los términos con $x$ y los términos sin $x$ se anulan por separado:

$$
f(t) = \alpha - \frac k\lambda e^{-\lambda t},\qquad
\dot g = \frac{f^2}{2m}.
$$

La solución, con la constante $\alpha$, es

$$
S(x,\alpha,t) = x\left(\alpha - \frac k\lambda e^{-\lambda t}\right) -
\frac{1}{2m}\int_0^t\left(\alpha - \frac k\lambda
e^{-\lambda t'}\right)^2dt'.
$$

**b)** El momento es $p = \partial S/\partial x = f(t)$. De $p(0) = 0$ sale
$\alpha = k/\lambda$. La otra constante es

$$\beta = \frac{\partial S}{\partial\alpha} = x - \frac1m\int_0^t f(t')\,dt',$$

y de $x(0) = 0$ sale $\beta = 0$. Por lo tanto

$$
p(t) = \frac k\lambda\left(1 - e^{-\lambda t}\right),\qquad
x(t) = \frac{k}{m\lambda}\,t - \frac{k}{m\lambda^2}
\left(1 - e^{-\lambda t}\right).
$$

**c)** La aceleración es

$$a(t) = \frac{\dot p}{m} = \frac km\,e^{-\lambda t}.$$

Al inicio, para $t \ll 1/\lambda$, la fuerza es casi constante y $x \approx
kt^2/2m$. La aceleración es siempre positiva y decrece. Para $t \gg 1/\lambda$
la fuerza ya se apagó y la partícula avanza con velocidad constante
$k/m\lambda$.

{{< /details >}}

## Problema 5

Se tiene un proyectil (partícula puntual de masa $m$) que es disparado en un
tiempo $t = 0$ desde el origen de coordenadas con una velocidad inicial $v_0$ y
un ángulo $\alpha$ con la horizontal, en presencia de un campo de fuerzas
gravitatorio. Considerando el movimiento en dos dimensiones (plano $xy$),
calcule lo siguiente utilizando el formalismo de Hamilton-Jacobi:

a) Las ecuaciones de movimiento para cada coordenada: $y(t)$ y $x(t)$.

b) La ecuación de la trayectoria, $y(x)$. Utilice las condiciones iniciales para
obtener el valor de las constantes obtenidas por el método.

{{< details "Solución" >}}

**a)** La hamiltoniana es $H = (p_x^2 + p_y^2)/2m + mgy$. No depende de $t$ ni
de $x$, así que proponemos $S = -Et + \alpha_x x + W(y)$. La ecuación de
Hamilton-Jacobi da

$$\frac{dW}{dy} = p_y = \sqrt{2mE - \alpha_x^2 - 2m^2gy}.$$

Las derivadas de $S$ respecto de $E$ y de $\alpha_x$ son constantes:

$$
\beta_1 = \frac{\partial S}{\partial E} = -t - \frac{p_y}{mg},\qquad
\beta_2 = \frac{\partial S}{\partial\alpha_x} = x + \frac{\alpha_x p_y}{m^2g}.
$$

En $t = 0$ el proyectil está en el origen con $p_y = mv_0\sin\alpha$ y $p_x =
mv_0\cos\alpha$. Entonces

$$
\alpha_x = mv_0\cos\alpha,\quad E = \tfrac12 mv_0^2,\quad
\beta_1 = -\frac{v_0\sin\alpha}{g},\quad
\beta_2 = \frac{v_0^2\sin\alpha\cos\alpha}{g}.
$$

De $\beta_1$ sale $p_y = mv_0\sin\alpha - mgt$. Al reemplazar en $\beta_2$ y en
la expresión de $p_y$,

$$x(t) = v_0\cos\alpha\;t,\qquad y(t) = v_0\sin\alpha\;t - \tfrac12 gt^2.$$

En la bajada $p_y$ es negativo y se toma la otra raíz de $dW/dy$. Las fórmulas
de $x(t)$ e $y(t)$ no cambian.

**b)** Con $t = x/(v_0\cos\alpha)$,

$$y(x) = x\tan\alpha - \frac{gx^2}{2v_0^2\cos^2\alpha}.$$

{{< /details >}}
