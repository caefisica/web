---
title: "Mecánica Clásica II: examen parcial 2021-I"
layout: "exam"
exam: "Examen parcial"
semester: "2021-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/126nTiXkW3XtB7YtmCLTFAfa-3CKzvNU8/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 4 horas.

## Problema 1

Considere un solo bucle de la cicloide con un valor fijo de $a$, como se muestra
en la figura:

$$x = a(\theta - \sin\theta),\qquad y = a(1 - \cos\theta).$$

Un automóvil se libera desde el reposo en un punto $P_0$ en cualquier lugar de
la pista entre $O$ y el punto más bajo $P$, es decir, $P_0$ tiene un parámetro
$0 < \theta_0 < \pi$.

{{< svg src="cicloide.typ" alt="Bucle de una cicloide que sale del origen O, con el eje y hacia abajo. El automóvil parte de P0, de parámetro θ0, y baja hacia el punto más bajo P, donde θ vale π." >}}

a) Demuestre que el tiempo para que el carro se deslice de $P_0$ a $P$ está dado
por la integral (2 puntos)

$$
T(P_0\to P) = \sqrt{\frac ag}\int_{\theta_0}^{\pi}
\sqrt{\frac{1 - \cos\theta}{\cos\theta_0 - \cos\theta}}\,d\theta.
$$

b) Evalúe la integral para un $\theta_0$ arbitrario y demuestre que el tiempo de
viaje es independiente de $P_0$ y que las oscilaciones creadas alrededor de $P$
serían isócronas. (1 punto)

c) ¿Cuál es el período de un "péndulo cicloide" alrededor del punto $P$? (1
punto)

{{< details "Solución" >}}

**a)** El eje $y$ apunta hacia abajo. La energía da la velocidad:

$$v = \sqrt{2g(y - y_0)} = \sqrt{2ga(\cos\theta_0 - \cos\theta)}.$$

El elemento de arco es $ds = \sqrt{dx^2 + dy^2} = a\sqrt{2(1 -
\cos\theta)}\,d\theta$. Al integrar $dt = ds/v$ entre $\theta_0$ y $\pi$ se
obtiene la expresión pedida.

**b)** Usamos $1 - \cos\theta = 2\sin^2(\theta/2)$ y $\cos\theta_0 -
\cos\theta = 2\cos^2(\theta_0/2) - 2\cos^2(\theta/2)$. Con el cambio $u =
\cos(\theta/2)/\cos(\theta_0/2)$,

$$T = 2\sqrt{\frac ag}\int_0^1\frac{du}{\sqrt{1 - u^2}} = \pi\sqrt{\frac ag}.$$

El resultado no depende de $\theta_0$. El carro llega a $P$ en el mismo tiempo
desde cualquier punto, así que las oscilaciones alrededor de $P$ tienen el mismo
período para cualquier amplitud.

**c)** Una oscilación completa recorre cuatro veces ese tramo. El período es
$4\pi\sqrt{a/g}$, igual al de un péndulo simple de longitud $4a$ con amplitud
pequeña.

{{< /details >}}

## Problema 2

Un bloque de masa $m$ desliza sin fricción sobre una rampa de pendiente
$\alpha$. La rampa tiene masa $M$ y puede deslizar libremente (sin fricción)
sobre una superficie plana horizontal.

{{< svg src="rampa.typ" alt="Rampa de masa M con la pared vertical a la izquierda. Su superficie baja hacia la derecha y forma un ángulo α con el piso. El bloque de masa m está sobre la superficie inclinada." >}}

a) Determine la lagrangiana del problema en términos de coordenadas
generalizadas apropiadas. (1 punto)

b) Usando el formalismo lagrangiano, determine la aceleración de la rampa y la
aceleración del bloque relativa a la rampa. (2 puntos)

c) Verifique y discuta la conservación del momento lineal del sistema. (1 punto)

{{< details "Solución" >}}

**a)** Sea $X$ la posición horizontal de la rampa, positiva hacia la derecha, y
$s$ la distancia que el bloque baja por la pendiente. La velocidad del bloque es
$(\dot X + \dot s\cos\alpha,\; -\dot s\sin\alpha)$:

$$
L = \tfrac12(M + m)\dot X^2 + \tfrac12 m\dot s^2 +
m\dot X\dot s\cos\alpha + mgs\sin\alpha.
$$

**b)** Las ecuaciones de Lagrange son

$$
(M + m)\ddot X + m\ddot s\cos\alpha = 0,\qquad
\ddot s + \ddot X\cos\alpha = g\sin\alpha.
$$

Al resolverlas,

$$
\ddot X = -\frac{mg\sin\alpha\cos\alpha}{M + m\sin^2\alpha},\qquad
\ddot s = \frac{(M + m)\,g\sin\alpha}{M + m\sin^2\alpha}.
$$

La rampa acelera hacia la izquierda mientras el bloque baja hacia la derecha.

**c)** La coordenada $X$ es cíclica, así que se conserva

$$P_x = (M + m)\dot X + m\dot s\cos\alpha,$$

que es el momento lineal horizontal del sistema. El momento vertical no se
conserva: el peso y la normal del piso son fuerzas externas verticales y no se
anulan mientras el bloque acelera.

{{< /details >}}

## Problema 3

La figura muestra una partícula de masa $m$ y dimensiones despreciables, que se
mueve por acción de la gravedad a través de un alambre de forma parabólica $y =
Ax^2$, donde $A$ es una constante positiva. Despréciense los efectos de
rozamiento y de fricción del aire. La aceleración de la gravedad apunta hacia
abajo, como en la figura.

{{< svg src="parabola.typ" alt="Alambre en forma de parábola abierta hacia arriba, con el vértice en el origen y el eje y hacia arriba. La partícula de masa m está en la rama derecha. Una flecha hacia abajo indica la gravedad g." >}}

Usando el método de los multiplicadores de Lagrange:

a) Obtenga la lagrangiana del sistema. (1 punto)

b) Determine las ecuaciones de movimiento y de vínculo del sistema. (1 punto)

c) Calcule las componentes de la fuerza de vínculo que actúa sobre la partícula.
Escriba su resultado en términos de la variable $x$ y sus derivadas temporales,
y de $A$, $g$ y $m$. (2 puntos)

{{< details "Solución" >}}

La hoja escribe $\vec g = g\,\hat y$, pero en la figura el eje $y$ apunta hacia
arriba. Seguimos la figura: $\vec g = -g\,\hat y$.

**a)** El vínculo es $y - Ax^2 = 0$. Con el multiplicador $\lambda$,

$$
L = \tfrac12 m\left(\dot x^2 + \dot y^2\right) - mgy +
\lambda\left(y - Ax^2\right).
$$

**b)** Las ecuaciones de movimiento y de vínculo son

$$m\ddot x = -2Ax\lambda,\qquad m\ddot y = -mg + \lambda,\qquad y = Ax^2.$$

**c)** Al derivar dos veces el vínculo, $\ddot y = 2A\dot x^2 + 2Ax\ddot x$. La
fuerza de vínculo es $\lambda\nabla(y - Ax^2)$, con componentes

$$F_y = \lambda = m\left(g + 2A\dot x^2 + 2Ax\ddot x\right),$$

$$F_x = -2Ax\lambda = -2Amx\left(g + 2A\dot x^2 + 2Ax\ddot x\right).$$

La primera ecuación de movimiento dice que $F_x$ también es igual a $m\ddot x$.

{{< /details >}}

## Problema 4

Demostrar que cuando la lagrangiana $L(q_1,\dots,q_n,\dot q_1,\dots,\dot q_n)$
es invariante bajo el cambio de variable

$$q_i \to q_i' = q_i + \varepsilon f_i(q_1,\dots,q_n),\qquad i = 1,\dots,n,$$

hasta el primer orden del pequeño parámetro $\varepsilon$, entonces la cantidad

$$Q = \sum_{i=1}^n f_i(q)\,\frac{\partial L}{\partial\dot q_i}$$

es una constante de movimiento, o sea, una cantidad conservada. (4 puntos)

{{< details "Solución" >}}

Las velocidades cambian como $\dot q_i' = \dot q_i + \varepsilon\dot f_i$. La
lagrangiana no cambia a primer orden en $\varepsilon$, es decir,

$$
\sum_i\left(\frac{\partial L}{\partial q_i}f_i +
\frac{\partial L}{\partial\dot q_i}\dot f_i\right) = 0.
$$

Sobre una trayectoria real valen las ecuaciones de Lagrange, así que podemos
cambiar $\partial L/\partial q_i$ por $\frac{d}{dt}\left(\partial L/\partial\dot
q_i\right)$:

$$
\sum_i\left[f_i\,\frac{d}{dt}\frac{\partial L}{\partial\dot q_i} +
\dot f_i\,\frac{\partial L}{\partial\dot q_i}\right] = \frac{d}{dt}\sum_i
f_i\,\frac{\partial L}{\partial\dot q_i} = \frac{dQ}{dt} = 0.
$$

{{< /details >}}

## Problema 5

Demostrar que los momentos principales de inercia de un triángulo de lados $a$,
$b$, $c$ y de masa $M$ alrededor del centro de masa están dados por (4 puntos)

$$
I_{1,2} = \frac{M}{72}\left(a^2 + b^2 + c^2 \pm 2\sqrt{a^4 + b^4 + c^4 -
a^2b^2 - b^2c^2 - c^2a^2}\right),
$$

$$I_3 = \frac{M}{36}\left(a^2 + b^2 + c^2\right).$$

{{< details "Solución" >}}

Tomamos el triángulo como una lámina uniforme en el plano $xy$, con el origen en
el centro de masa. Sean $\vec r_1$, $\vec r_2$, $\vec r_3$ las posiciones de los
vértices, que cumplen $\vec r_1 + \vec r_2 + \vec r_3 = 0$.

**Matriz de segundos momentos.** Un punto de la lámina es $\vec r = \sum_i
u_i\vec r_i$, con $u_i \ge 0$ y $\sum_i u_i = 1$. En un triángulo uniforme los
promedios son $\langle u_i^2\rangle = 1/6$ y $\langle u_iu_j\rangle = 1/12$ si
$i \neq j$. Como la suma de los vértices es cero, queda

$$S = \int\vec r\,\vec r^{\,T}dm = \frac{M}{12}\sum_i\vec r_i\,\vec r_i^{\,T}.$$

**Traza.** Para tres vectores de suma cero, $a^2 + b^2 + c^2 = 3\sum_i r_i^2$.
Entonces

$$
I_3 = \int(x^2 + y^2)\,dm = \operatorname{tr}S =
\frac{M}{36}\left(a^2 + b^2 + c^2\right).
$$

**Determinante.** El determinante de $\sum_i\vec r_i\vec r_i^{\,T}$ es la suma
de $(\vec r_i\times\vec r_j)^2$ sobre los tres pares. Cada producto vectorial
vale $2\Delta/3$, donde $\Delta$ es el área del triángulo. Por lo tanto

$$
\det S = \frac{M^2}{144}\cdot\frac{4\Delta^2}{3} =
\frac{M^2\Delta^2}{108}.
$$

La fórmula de Herón da $16\Delta^2 = 2(a^2b^2 + b^2c^2 + c^2a^2) - (a^4 + b^4 +
c^4)$, y con ella

$$
(\operatorname{tr}S)^2 - 4\det S = \frac{M^2}{1296}\cdot 4\left(a^4 + b^4 +
c^4 - a^2b^2 - b^2c^2 - c^2a^2\right).
$$

**Momentos en el plano.** El tensor de inercia en el plano es
$(\operatorname{tr}S)\,\mathbb 1 - S$. Como $S$ es de $2\times 2$, los dos
tienen los mismos valores propios:

$$
I_{1,2} = \tfrac12\left(\operatorname{tr}S \pm
\sqrt{(\operatorname{tr}S)^2 - 4\det S}\right).
$$

Al reemplazar la traza y el determinante se obtiene la expresión pedida. Además
$I_1 + I_2 = I_3$, como debe ser en toda lámina plana.

{{< /details >}}
