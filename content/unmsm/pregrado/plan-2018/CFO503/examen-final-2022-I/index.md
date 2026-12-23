---
title: "Mecánica Clásica II: examen final 2022-I"
layout: "exam"
exam: "Examen final"
semester: "2022-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1wHPAESa5KPVPM6El7oteFVo2pAsA20tu/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Una partícula de masa $m$ se mueve bajo la influencia de la gravedad a lo largo
de la espiral $z = k\varphi$, como se muestra en la figura, donde $r$ y $k$ son
constantes.

{{< svg src="../examen-final-2021-I/helice.typ" alt="Hélice de eje vertical z y radio r. La partícula de masa m está sobre la hélice, a una altura z y con un ángulo φ." >}}

a) Hallar la hamiltoniana.

b) Hallar las ecuaciones de movimiento de Hamilton.

La solución está en el [examen final 2021-I](../examen-final-2021-i/).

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

La solución está en el [examen final 2021-I](../examen-final-2021-i/).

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

La solución está en el [examen final 2021-I](../examen-final-2021-i/).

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

La solución está en el [examen final 2021-I](../examen-final-2021-i/).

## Problema 5

Se tiene un proyectil (partícula puntual de masa $m$) que es disparado en un
tiempo $t = 0$ desde el origen de coordenadas con una velocidad inicial $v_0$ y
un ángulo $\alpha$ con la horizontal, en presencia de un campo de fuerzas
gravitatorio. Considere que la aceleración de la gravedad, de magnitud $g$, está
en la dirección $y$ y que en la dirección $x$ actúa una aceleración $a_x = g/2$.
Considerando el movimiento en dos dimensiones (plano $xy$), calcule lo siguiente
utilizando el formalismo de Hamilton-Jacobi:

a) Las ecuaciones de movimiento para cada coordenada: $y(t)$ y $x(t)$.

b) La ecuación de la trayectoria, $y(x)$. Utilice las condiciones iniciales para
obtener el valor de las constantes obtenidas por el método.

{{< details "Solución" >}}

**a)** Tomamos el eje $y$ hacia arriba. La aceleración horizontal viene del
potencial $-mgx/2$:

$$H = \frac{p_x^2 + p_y^2}{2m} - \tfrac12 mgx + mgy.$$

Las variables se separan. Con $S = -(E_x + E_y)\,t + W_x(x) + W_y(y)$,

$$
p_x = \frac{dW_x}{dx} = \sqrt{2mE_x + m^2gx},\qquad
p_y = \frac{dW_y}{dy} = \sqrt{2mE_y - 2m^2gy}.
$$

Las derivadas de $S$ respecto de $E_x$ y $E_y$ son constantes:

$$\beta_x = -t + \frac{2p_x}{mg},\qquad \beta_y = -t - \frac{p_y}{mg}.$$

En $t = 0$ el proyectil está en el origen, así que

$$
E_x = \tfrac12 mv_0^2\cos^2\alpha,\quad E_y = \tfrac12 mv_0^2\sin^2\alpha,\quad
\beta_x = \frac{2v_0\cos\alpha}{g},\quad \beta_y = -\frac{v_0\sin\alpha}{g}.
$$

De aquí $p_x = mv_0\cos\alpha + \tfrac12 mgt$ y $p_y = mv_0\sin\alpha - mgt$. Al
reemplazar en las expresiones de $p_x$ y $p_y$,

$$
x(t) = v_0\cos\alpha\;t + \tfrac14 gt^2,\qquad
y(t) = v_0\sin\alpha\;t - \tfrac12 gt^2.
$$

**b)** Despejamos el tiempo de $x(t)$, con la raíz que vale cero en $x = 0$:

$$t(x) = \frac2g\left(\sqrt{v_0^2\cos^2\alpha + gx} - v_0\cos\alpha\right).$$

De las dos ecuaciones, $2x + y = v_0(2\cos\alpha + \sin\alpha)\,t$. La
trayectoria es entonces

$$
y(x) = \frac{2v_0}{g}\left(2\cos\alpha + \sin\alpha\right)
\left(\sqrt{v_0^2\cos^2\alpha + gx} - v_0\cos\alpha\right) - 2x.
$$

Es una parábola con el eje inclinado, porque la aceleración total no es
vertical.

{{< /details >}}
