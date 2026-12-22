---
title: "Teoría General de la Relatividad: práctica calificada 4, 2023-I"
layout: "exam"
exam: "Práctica calificada 4"
semester: "2023-I"
original: "https://drive.google.com/file/d/1zP5kaYsb6Xyrwt6HKJFLiqOAW3hwAHi_/view"
date: 2026-12-22
draft: false
math: true
---

Se pueden usar libros y apuntes. Puntaje total: 20 puntos.

Las soluciones usan la signatura $(+,-,-,-)$, salvo en el problema 4, y el
tensor de Riemann

$$
R^\rho{}_{\sigma\mu\nu} = \partial_\mu\Gamma^\rho_{\nu\sigma} - \partial_\nu\Gamma^\rho_{\mu\sigma} + \Gamma^\rho_{\mu\lambda}\Gamma^\lambda_{\nu\sigma} - \Gamma^\rho_{\nu\lambda}\Gamma^\lambda_{\mu\sigma}
$$

## Problema 1

(2 puntos) Un planeta orbita a una estrella de forma tal que la distancia entre
la estrella y el planeta es mucho mayor a sus radios. Derive la ecuación de
movimiento relativista del planeta.

{{< details "Solución" >}}

Como la distancia es mucho mayor que los radios, los dos cuerpos se tratan como
puntos. Si además la masa del planeta es mucho menor que la de la estrella, el
planeta es una partícula de prueba. Se mueve por una geodésica de la métrica de
Schwarzschild de la estrella, de masa $M$:

$$
\frac{d^2x^\mu}{d\tau^2} + \Gamma^\mu_{\alpha\beta}\frac{dx^\alpha}{d\tau}\frac{dx^\beta}{d\tau} = 0
$$

Por la simetría esférica la órbita es plana y podemos tomar $\theta = \pi/2$.
Sea $r_s = 2GM/c^2$ y sea el punto la derivada respecto de $\tau$.

**Cantidades conservadas.** La métrica no depende de $t$ ni de $\phi$. Las
componentes $t$ y $\phi$ de la geodésica se integran una vez:

$$
\left(1 - \frac{r_s}{r}\right)\dot{t} = k, \qquad r^2\dot\phi = h
$$

**Ecuación radial.** La condición $u_\mu u^\mu = c^2$ es

$$
\left(1 - \frac{r_s}{r}\right)c^2\dot{t}^2 - \left(1 - \frac{r_s}{r}\right)^{-1}\dot{r}^2 - r^2\dot\phi^2 = c^2
$$

Al reemplazar $\dot{t}$ y $\dot\phi$:

$$
\dot{r}^2 = c^2k^2 - \left(1 - \frac{r_s}{r}\right)\left(c^2 + \frac{h^2}{r^2}\right)
$$

**Ecuación de la órbita.** Con $u = 1/r$ se tiene $\dot{r} = -h\,du/d\phi$, y

$$
h^2\left(\frac{du}{d\phi}\right)^2 = c^2(k^2 - 1) + 2GMu - h^2u^2 + \frac{2GMh^2}{c^2}u^3
$$

Derivamos respecto de $\phi$ y dividimos entre $2h^2\,du/d\phi$:

$$
\frac{d^2u}{d\phi^2} + u = \frac{GM}{h^2} + \frac{3GM}{c^2}u^2
$$

Los dos primeros términos y $GM/h^2$ forman la ecuación de Newton, cuya solución
es una elipse. El último término es la corrección relativista. Hace que el
perihelio avance en cada vuelta un ángulo

$$
\Delta\phi \approx \frac{6\pi GM}{c^2a(1 - e^2)}
$$

con $a$ el semieje mayor y $e$ la excentricidad. Para Mercurio son 43 segundos
de arco por siglo.

{{< /details >}}

## Problema 2

(1 punto) Derive la ecuación de movimiento que define la trayectoria de una onda
gravitacional que se propaga en un espacio-tiempo curvo.

{{< details "Solución" >}}

Una onda gravitacional es una perturbación pequeña $h_{\mu\nu}$ sobre una
métrica de fondo $g_{\mu\nu}$. En el vacío, y con la condición $\nabla^\mu
h_{\mu\nu} = 0$ y traza nula, las ecuaciones de Einstein a primer orden son

$$
\nabla^\alpha\nabla_\alpha h_{\mu\nu} + 2R_{\alpha\mu\beta\nu}h^{\alpha\beta} = 0
$$

**Óptica geométrica.** Si la longitud de onda es mucho menor que el radio de
curvatura del fondo, la onda tiene una fase $S$ que varía rápido y una amplitud
que varía despacio:

$$
h_{\mu\nu} = A_{\mu\nu}\,e^{iS}, \qquad k_\mu = \partial_\mu S
$$

El término dominante es el cuadrático en $k_\mu$. El término de curvatura es
despreciable frente a él. Entonces

$$
k_\mu k^\mu = 0
$$

el vector de onda es nulo y la onda viaja a la velocidad de la luz.

**Trayectoria.** Tomamos la derivada covariante de esta condición:

$$
0 = \nabla_\nu(k_\mu k^\mu) = 2k^\mu\nabla_\nu k_\mu
$$

Como $k_\mu$ es un gradiente, $\nabla_\nu k_\mu = \nabla_\mu k_\nu$. Por tanto
$k^\mu\nabla_\mu k^\nu = 0$. Con $k^\mu = dx^\mu/d\lambda$ esto es

$$
\frac{d^2x^\mu}{d\lambda^2} + \Gamma^\mu_{\alpha\beta}\frac{dx^\alpha}{d\lambda}\frac{dx^\beta}{d\lambda} = 0, \qquad g_{\alpha\beta}\frac{dx^\alpha}{d\lambda}\frac{dx^\beta}{d\lambda} = 0
$$

La onda sigue una **geodésica nula**, igual que un rayo de luz. El parámetro
$\lambda$ no es el tiempo propio, que vale cero a lo largo de la trayectoria.

{{< /details >}}

## Problema 3

(2 puntos) Derive la ecuación de movimiento de un electrón que se mueve en un
espacio-tiempo curvo y en presencia de un campo electromagnético.

{{< details "Solución" >}}

En unidades con $c = 1$, la acción de una partícula de masa $m$ y carga $q$ es

$$
S = -m\int\sqrt{g_{\mu\nu}\dot{x}^\mu\dot{x}^\nu}\,d\tau - q\int A_\mu\dot{x}^\mu\,d\tau
$$

Calculamos la ecuación de Euler-Lagrange con $\tau$ el tiempo propio, de modo
que la raíz vale 1 sobre la trayectoria:

$$
\frac{\partial L}{\partial\dot{x}^\mu} = -mg_{\mu\nu}\dot{x}^\nu - qA_\mu
$$

$$
\frac{\partial L}{\partial x^\mu} = -\frac{m}{2}\,\partial_\mu g_{\alpha\beta}\,\dot{x}^\alpha\dot{x}^\beta - q\,\partial_\mu A_\nu\,\dot{x}^\nu
$$

Al derivar la primera respecto de $\tau$ e igualar:

$$
m\left(g_{\mu\nu}\ddot{x}^\nu + \partial_\alpha g_{\mu\beta}\,\dot{x}^\alpha\dot{x}^\beta - \frac{1}{2}\partial_\mu g_{\alpha\beta}\,\dot{x}^\alpha\dot{x}^\beta\right) = q\,(\partial_\mu A_\nu - \partial_\nu A_\mu)\dot{x}^\nu
$$

En el segundo término solo cuenta la parte simétrica en $\alpha$ y $\beta$, y lo
que multiplica a $\dot{x}^\alpha\dot{x}^\beta$ es
$g_{\mu\nu}\Gamma^\nu_{\alpha\beta}$. A la derecha aparece $F_{\mu\nu}$. Subimos
el índice:

$$
m\left(\frac{d^2x^\mu}{d\tau^2} + \Gamma^\mu_{\alpha\beta}\frac{dx^\alpha}{d\tau}\frac{dx^\beta}{d\tau}\right) = q\,F^\mu{}_\nu\frac{dx^\nu}{d\tau}
$$

Para el electrón $q = -e$ y $m = m_e$:

$$
\frac{d^2x^\mu}{d\tau^2} + \Gamma^\mu_{\alpha\beta}\frac{dx^\alpha}{d\tau}\frac{dx^\beta}{d\tau} = -\frac{e}{m_e}F^\mu{}_\nu\frac{dx^\nu}{d\tau}
$$

Sin campo electromagnético se recupera la geodésica. En un espacio-tiempo plano
con coordenadas cartesianas, $\Gamma = 0$ y queda la fuerza de Lorentz. Se ha
despreciado la radiación que emite el electrón al acelerar.

{{< /details >}}

## Problema 4

(3 puntos) Derive las ecuaciones de Euler-Lagrange de una acción cuya
lagrangiana es

$$
L = -M\sqrt{-g_{\alpha\beta}\frac{dx^\alpha}{d\tau}\frac{dx^\beta}{d\tau}}.
$$

{{< details "Solución" >}}

El signo dentro de la raíz indica la signatura $(-,+,+,+)$ y $c = 1$. Sea
$\dot{x}^\mu = dx^\mu/d\tau$ y sea $N =
\sqrt{-g_{\alpha\beta}\dot{x}^\alpha\dot{x}^\beta}$, de modo que $L = -MN$. Las
ecuaciones son

$$
\frac{d}{d\tau}\frac{\partial L}{\partial\dot{x}^\mu} - \frac{\partial L}{\partial x^\mu} = 0
$$

Las derivadas parciales son

$$
\frac{\partial L}{\partial\dot{x}^\mu} = \frac{M}{N}\,g_{\mu\beta}\dot{x}^\beta, \qquad \frac{\partial L}{\partial x^\mu} = \frac{M}{2N}\,\partial_\mu g_{\alpha\beta}\,\dot{x}^\alpha\dot{x}^\beta
$$

Si $\tau$ es el tiempo propio, $N = 1$ a lo largo de toda la trayectoria y
$dN/d\tau = 0$. Entonces

$$
\frac{d}{d\tau}\left(g_{\mu\beta}\dot{x}^\beta\right) - \frac{1}{2}\partial_\mu g_{\alpha\beta}\,\dot{x}^\alpha\dot{x}^\beta = 0
$$

Desarrollamos la derivada, con $dg_{\mu\beta}/d\tau = \partial_\alpha
g_{\mu\beta}\,\dot{x}^\alpha$, y separamos la parte simétrica:

$$
g_{\mu\beta}\ddot{x}^\beta + \frac{1}{2}\left(\partial_\alpha g_{\mu\beta} + \partial_\beta g_{\mu\alpha} - \partial_\mu g_{\alpha\beta}\right)\dot{x}^\alpha\dot{x}^\beta = 0
$$

Al multiplicar por $g^{\lambda\mu}$ aparecen los símbolos de Christoffel:

$$
\frac{d^2x^\lambda}{d\tau^2} + \Gamma^\lambda_{\alpha\beta}\frac{dx^\alpha}{d\tau}\frac{dx^\beta}{d\tau} = 0
$$

Es la ecuación de la geodésica: la trayectoria de una partícula libre de masa
$M$. La masa no aparece en el resultado, como exige el principio de
equivalencia.

{{< /details >}}

## Problema 5

(3 puntos) Utilizando la definición de la derivada covariante, reduzca las
siguientes expresiones:

- a) $(\nabla_\alpha\nabla_\beta - \nabla_\beta\nabla_\alpha)T^\mu$
- b) $(\nabla_\alpha\nabla_\beta - \nabla_\beta\nabla_\alpha)T_\mu$
- c) $(\nabla_\alpha\nabla_\beta -
  \nabla_\beta\nabla_\alpha)T^{\mu\nu}{}_{\rho\sigma}$

{{< details "Solución" >}}

La conexión es simétrica: $\Gamma^\lambda_{\alpha\beta} =
\Gamma^\lambda_{\beta\alpha}$.

**a)** El objeto $\nabla_\beta T^\mu$ es un tensor de rango (1,1), así que

$$
\nabla_\alpha\nabla_\beta T^\mu = \partial_\alpha(\nabla_\beta T^\mu) + \Gamma^\mu_{\alpha\lambda}\nabla_\beta T^\lambda - \Gamma^\lambda_{\alpha\beta}\nabla_\lambda T^\mu
$$

Reemplazamos $\nabla_\beta T^\mu = \partial_\beta T^\mu +
\Gamma^\mu_{\beta\nu}T^\nu$:

$$
\begin{aligned} \nabla_\alpha\nabla_\beta T^\mu &= \partial_\alpha\partial_\beta T^\mu + (\partial_\alpha\Gamma^\mu_{\beta\nu})T^\nu + \Gamma^\mu_{\beta\nu}\partial_\alpha T^\nu \\ &\quad + \Gamma^\mu_{\alpha\lambda}\partial_\beta T^\lambda + \Gamma^\mu_{\alpha\lambda}\Gamma^\lambda_{\beta\nu}T^\nu - \Gamma^\lambda_{\alpha\beta}\nabla_\lambda T^\mu \end{aligned}
$$

Restamos la misma expresión con $\alpha$ y $\beta$ intercambiados. Se cancelan
las segundas derivadas, los términos con $\partial T$ y el último. Queda

$$
(\nabla_\alpha\nabla_\beta - \nabla_\beta\nabla_\alpha)T^\mu = \left(\partial_\alpha\Gamma^\mu_{\beta\nu} - \partial_\beta\Gamma^\mu_{\alpha\nu} + \Gamma^\mu_{\alpha\lambda}\Gamma^\lambda_{\beta\nu} - \Gamma^\mu_{\beta\lambda}\Gamma^\lambda_{\alpha\nu}\right)T^\nu
$$

$$
(\nabla_\alpha\nabla_\beta - \nabla_\beta\nabla_\alpha)T^\mu = R^\mu{}_{\nu\alpha\beta}T^\nu
$$

**b)** Para cualquier vector $V^\mu$, la cantidad $T_\mu V^\mu$ es un escalar, y
las derivadas covariantes de un escalar conmutan. El conmutador cumple la regla
del producto, porque los términos cruzados se cancelan. Entonces

$$
0 = V^\mu(\nabla_\alpha\nabla_\beta - \nabla_\beta\nabla_\alpha)T_\mu + T_\nu R^\nu{}_{\mu\alpha\beta}V^\mu
$$

Como $V^\mu$ es arbitrario,

$$
(\nabla_\alpha\nabla_\beta - \nabla_\beta\nabla_\alpha)T_\mu = -R^\nu{}_{\mu\alpha\beta}T_\nu
$$

**c)** Por la misma regla del producto, cada índice superior aporta un término
como el de a) y cada índice inferior uno como el de b):

$$
\begin{aligned} (\nabla_\alpha\nabla_\beta - \nabla_\beta\nabla_\alpha)T^{\mu\nu}{}_{\rho\sigma} &= R^\mu{}_{\lambda\alpha\beta}T^{\lambda\nu}{}_{\rho\sigma} + R^\nu{}_{\lambda\alpha\beta}T^{\mu\lambda}{}_{\rho\sigma} \\ &\quad - R^\lambda{}_{\rho\alpha\beta}T^{\mu\nu}{}_{\lambda\sigma} - R^\lambda{}_{\sigma\alpha\beta}T^{\mu\nu}{}_{\rho\lambda} \end{aligned}
$$

{{< /details >}}

## Problema 6

(2 puntos) Derive la ecuación del desvío geodésico y como aplicación explique lo
que le sucede a un astronauta cerca al horizonte de un agujero negro.

{{< details "Solución" >}}

**Ecuación.** Consideremos una familia de geodésicas $x^\mu(\tau, s)$: $s$
indica cuál es la geodésica y $\tau$ es el tiempo propio a lo largo de ella.
Definimos

$$
u^\mu = \frac{\partial x^\mu}{\partial\tau}, \qquad \xi^\mu = \frac{\partial x^\mu}{\partial s}
$$

El vector $\xi^\mu$ une dos geodésicas vecinas. Como las derivadas parciales
conmutan y la conexión es simétrica,

$$
u^\alpha\nabla_\alpha\xi^\mu = \xi^\alpha\nabla_\alpha u^\mu
$$

La aceleración relativa es la segunda derivada absoluta de $\xi^\mu$. Usamos dos
veces la relación anterior:

$$
\frac{D^2\xi^\mu}{d\tau^2} = u^\alpha\nabla_\alpha(\xi^\beta\nabla_\beta u^\mu) = (\xi^\alpha\nabla_\alpha u^\beta)\nabla_\beta u^\mu + \xi^\beta u^\alpha\nabla_\alpha\nabla_\beta u^\mu
$$

Con el conmutador del [problema 5](#problema-5), $\nabla_\alpha\nabla_\beta
u^\mu = \nabla_\beta\nabla_\alpha u^\mu + R^\mu{}_{\nu\alpha\beta}u^\nu$. Además

$$
\xi^\beta u^\alpha\nabla_\beta\nabla_\alpha u^\mu = \xi^\beta\nabla_\beta(u^\alpha\nabla_\alpha u^\mu) - (\xi^\beta\nabla_\beta u^\alpha)\nabla_\alpha u^\mu
$$

El primer término es cero porque $u^\alpha\nabla_\alpha u^\mu = 0$ (son
geodésicas). El segundo se cancela con el término que ya teníamos. Resulta

$$
\frac{D^2\xi^\mu}{d\tau^2} = R^\mu{}_{\nu\alpha\beta}\,u^\nu u^\alpha\xi^\beta
$$

La curvatura hace que dos partículas en caída libre se acerquen o se alejen.

**Astronauta.** En la métrica de Schwarzschild, para quien cae radialmente, las
componentes en su propio sistema de referencia son

$$
\frac{d^2\xi^r}{d\tau^2} = \frac{2GM}{r^3}\,\xi^r, \qquad \frac{d^2\xi^\perp}{d\tau^2} = -\frac{GM}{r^3}\,\xi^\perp
$$

El astronauta se **estira** en la dirección radial y se **comprime** en las dos
transversales. El efecto crece como $1/r^3$ y se conoce como espaguetización.

En el horizonte, $r = r_s = 2GM/c^2$, la marea radial por unidad de longitud
vale

$$
\frac{2GM}{r_s^3} = \frac{c^6}{4G^2M^2}
$$

Depende de la masa como $1/M^2$:

- Para un agujero negro de una masa solar es de unos
  $1{,}0\times10^{10}\ \text{s}^{-2}$. Entre la cabeza y los pies, separados 2
  m, la diferencia de aceleraciones es de $2\times10^{10}\ \text{m/s}^2$. El
  astronauta queda destruido mucho antes de llegar al horizonte.
- Para el del centro de la galaxia, de unos 4,3 millones de masas solares, es de
  $5{,}6\times10^{-4}\ \text{s}^{-2}$. La diferencia es de solo
  $10^{-3}\ \text{m/s}^2$. El astronauta cruza el horizonte sin notar nada
  especial y las mareas lo destruyen después, cerca de la singularidad.

Un observador lejano nunca lo ve cruzar: su imagen se vuelve cada vez más lenta
y más roja al acercarse al horizonte.

{{< /details >}}

## Problema 7

(1 punto) Redacte un resumen de la sección 9.2, _Mach's Principle_ (pp.
121-125), del libro de Ray D'Inverno, _Introducing Einstein's Relativity_.

## Problema 8

(3 puntos) Derive todas las componentes no nulas del tensor de Ricci en la
métrica de Schwarzschild dada por:

$$
ds^2 = A(r)c^2dt^2 - B(r)dr^2 - r^2(d\theta^2 + \sin^2\theta\,d\phi^2).
$$

Consejo: utilice los resultados obtenidos en la práctica anterior para las
conexiones.

{{< details "Solución" >}}

Las conexiones están en el
[problema 8 de la práctica 3](../practica-3-2023-i/#problema-8). El tensor de
Ricci $R_{\mu\nu} = R^\lambda{}_{\mu\lambda\nu}$ se calcula más rápido si usamos
$\Gamma^\lambda_{\lambda\mu} = \partial_\mu\ln\sqrt{-g}$:

$$
R_{\mu\nu} = \partial_\lambda\Gamma^\lambda_{\mu\nu} + \Gamma^\lambda_{\mu\nu}\,\partial_\lambda\ln\sqrt{-g} - \partial_\mu\partial_\nu\ln\sqrt{-g} - \Gamma^\lambda_{\mu\sigma}\Gamma^\sigma_{\nu\lambda}
$$

Aquí $\sqrt{-g} = \sqrt{AB}\,r^2\sin\theta$, y

$$
\partial_r\ln\sqrt{-g} = \frac{A'}{2A} + \frac{B'}{2B} + \frac{2}{r}, \qquad \partial_\theta\ln\sqrt{-g} = \cot\theta
$$

**Componente 00.** Contribuyen $\Gamma^r_{00}$ y el producto
$\Gamma^0_{0r}\Gamma^r_{00}$, que aparece dos veces:

$$
R_{00} = \left(\frac{A'}{2B}\right)' + \frac{A'}{2B}\left(\frac{A'}{2A} + \frac{B'}{2B} + \frac{2}{r}\right) - \frac{A'^2}{2AB}
$$

$$
R_{00} = \frac{A''}{2B} - \frac{A'}{4B}\left(\frac{A'}{A} + \frac{B'}{B}\right) + \frac{A'}{rB}
$$

**Componente rr.** Los cuadrados que se restan son los de $\Gamma^0_{0r}$,
$\Gamma^r_{rr}$, $\Gamma^\theta_{r\theta}$ y $\Gamma^\phi_{r\phi}$:

$$
R_{rr} = \left(\frac{B'}{2B}\right)' + \frac{B'}{2B}\,\partial_r\ln\sqrt{-g} - \partial_r^2\ln\sqrt{-g} - \frac{A'^2}{4A^2} - \frac{B'^2}{4B^2} - \frac{2}{r^2}
$$

$$
R_{rr} = -\frac{A''}{2A} + \frac{A'}{4A}\left(\frac{A'}{A} + \frac{B'}{B}\right) + \frac{B'}{rB}
$$

**Componente θθ.** Ahora $\Gamma^r_{\theta\theta} = -r/B$,
$-\partial_\theta^2\ln\sin\theta = 1/\sin^2\theta$ y los productos son
$2\Gamma^r_{\theta\theta}\Gamma^\theta_{r\theta} = -2/B$ y
$(\Gamma^\phi_{\theta\phi})^2 = \cot^2\theta$:

$$
R_{\theta\theta} = -\left(\frac{r}{B}\right)' - \frac{r}{B}\left(\frac{A'}{2A} + \frac{B'}{2B} + \frac{2}{r}\right) + \frac{1}{\sin^2\theta} + \frac{2}{B} - \cot^2\theta
$$

$$
R_{\theta\theta} = 1 - \frac{1}{B} - \frac{r}{2B}\left(\frac{A'}{A} - \frac{B'}{B}\right)
$$

**Componente φφ.** Por la simetría esférica,

$$
R_{\phi\phi} = \sin^2\theta\,R_{\theta\theta}
$$

Las componentes fuera de la diagonal son cero.

**Uso.** En el vacío $R_{\mu\nu} = 0$. La combinación $R_{00}/A + R_{rr}/B = 0$
da $(AB)' = 0$, y con $AB = 1$ la ecuación $R_{\theta\theta} = 0$ se reduce a
$(rA)' = 1$. Su solución es $A = 1 - r_s/r$, la métrica de Schwarzschild.

{{< /details >}}

## Problema 9

(3 puntos) Derive todas las componentes diagonales del tensor de Ricci en la
métrica de Friedmann-Robertson-Walker dada por:

$$
ds^2 = c^2dt^2 - a(t)^2\left(\frac{dr^2}{1 - kr^2} + r^2d\theta^2 + r^2\sin^2\theta\,d\phi^2\right).
$$

Consejo: utilice los resultados obtenidos en la práctica anterior para las
conexiones.

{{< details "Solución" >}}

La práctica anterior trata el caso plano en coordenadas cartesianas. Con
curvatura $k$ y coordenadas esféricas, con $x^0 = ct$, las conexiones no nulas
son

$$
\Gamma^0_{rr} = \frac{a\dot{a}}{c(1 - kr^2)}, \qquad \Gamma^0_{\theta\theta} = \frac{a\dot{a}r^2}{c}, \qquad \Gamma^0_{\phi\phi} = \frac{a\dot{a}r^2\sin^2\theta}{c}
$$

$$
\Gamma^r_{0r} = \Gamma^\theta_{0\theta} = \Gamma^\phi_{0\phi} = \frac{\dot{a}}{ca}
$$

$$
\Gamma^r_{rr} = \frac{kr}{1 - kr^2}, \qquad \Gamma^r_{\theta\theta} = -r(1 - kr^2), \qquad \Gamma^r_{\phi\phi} = -r(1 - kr^2)\sin^2\theta
$$

$$
\Gamma^\theta_{r\theta} = \Gamma^\phi_{r\phi} = \frac{1}{r}, \qquad \Gamma^\theta_{\phi\phi} = -\sin\theta\cos\theta, \qquad \Gamma^\phi_{\theta\phi} = \cot\theta
$$

Usamos la misma fórmula del [problema 8](#problema-8), ahora con

$$
\partial_0\ln\sqrt{-g} = \frac{3\dot{a}}{ca}, \qquad \partial_r\ln\sqrt{-g} = \frac{kr}{1 - kr^2} + \frac{2}{r}, \qquad \partial_\theta\ln\sqrt{-g} = \cot\theta
$$

**Componente 00.** No hay $\Gamma^\lambda_{00}$:

$$
R_{00} = -\frac{3}{c^2}\frac{d}{dt}\left(\frac{\dot{a}}{a}\right) - 3\left(\frac{\dot{a}}{ca}\right)^2 = -\frac{3\ddot{a}}{c^2a}
$$

**Componente rr.** Los términos con derivadas del tiempo son

$$
\frac{1}{c^2(1 - kr^2)}\left[(a\ddot{a} + \dot{a}^2) + 3\dot{a}^2 - 2\dot{a}^2\right] = \frac{a\ddot{a} + 2\dot{a}^2}{c^2(1 - kr^2)}
$$

Los espaciales, con $\Gamma = \Gamma^r_{rr}$, son

$$
\Gamma' + \Gamma\left(\Gamma + \frac{2}{r}\right) - \left(\Gamma' - \frac{2}{r^2}\right) - \Gamma^2 - \frac{2}{r^2} = \frac{2\Gamma}{r} = \frac{2k}{1 - kr^2}
$$

La suma es

$$
R_{rr} = \frac{a\ddot{a} + 2\dot{a}^2 + 2kc^2}{c^2(1 - kr^2)}
$$

**Componentes angulares.** El mismo cálculo da

$$
R_{\theta\theta} = \frac{r^2}{c^2}\left(a\ddot{a} + 2\dot{a}^2 + 2kc^2\right), \qquad R_{\phi\phi} = \sin^2\theta\,R_{\theta\theta}
$$

Las tres componentes espaciales son proporcionales a la métrica, con el mismo
factor. Es lo que se espera de un espacio homogéneo e isótropo:

$$
R_{ij} = -\frac{1}{c^2}\left(\frac{\ddot{a}}{a} + \frac{2\dot{a}^2}{a^2} + \frac{2kc^2}{a^2}\right)g_{ij}
$$

{{< /details >}}
