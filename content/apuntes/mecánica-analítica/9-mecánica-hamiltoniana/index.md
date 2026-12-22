---
title: "Mecánica hamiltoniana"
description:
  "Las ecuaciones de Hamilton, el espacio de fases, los corchetes de Poisson, la
  ecuación de Hamilton-Jacobi y el paso a la mecánica cuántica."
lead:
  "Las ecuaciones de Hamilton, el espacio de fases, los corchetes de Poisson, la
  ecuación de Hamilton-Jacobi y el paso a la mecánica cuántica."
date: 2026-12-22T09:30:00-05:00
draft: false
weight: 90
toc: true
types: ["física"]
source: landi-mc-09
---

El formalismo de Lagrange describe un sistema con $N$ coordenadas generalizadas
$q_i$ y sus derivadas $\dot q_i$:

$$
\mathcal{L} = \mathcal{L}(q_1, q_2, \ldots, \dot q_1, \dot q_2, \ldots). \tag{1}
$$

De ahí salen $N$ ecuaciones de segundo orden, las de Euler-Lagrange.

Hamilton propuso otra formulación. Usa las mismas coordenadas $q_i$, pero en
lugar de las velocidades usa los momentos generalizados

$$
p_i = \frac{\partial \mathcal{L}}{\partial \dot q_i}. \tag{2}
$$

Esta formulación es más cómoda para los desarrollos formales y para algunos
problemas complejos. Además, es la que se usa casi siempre para **cuantizar**
una teoría, es decir, para convertir una teoría clásica en una cuántica.

## Las ecuaciones de Hamilton

### El hamiltoniano

El punto de partida es la
[energía]({{< relref "/apuntes/mecánica-analítica/4-momento-y-energía" >}}) del
sistema,

$$
E = \sum_i \dot q_i p_i - \mathcal{L}, \tag{3}
$$

pero escrita con $q_i$ y $p_i$. Para eso inviertes la ecuación (2) y despejas
cada $\dot q_i$ en función de las $q$ y las $p$.

La energía expresada con $q_i$ y $p_i$ se llama **hamiltoniano**:

$$
\boxed{H = \sum_i \dot q_i p_i - \mathcal{L}.} \tag{4}
$$

Es una función de $q_1, q_2, \ldots$ y $p_1, p_2, \ldots$ La operación de la
ecuación (4) se llama **transformación de Legendre**. Quizá ya la viste en
termodinámica: con ella se pasa de la energía interna a la entalpía o a la
energía libre.

### De qué variables depende

Comprueba que $H$ es de verdad una función de $q_i$ y $p_i$. Calcula su
diferencial:

$$
dH = \sum_i \left[ p_i \, d\dot q_i + \dot q_i \, dp_i \right] - d\mathcal{L}. \tag{5}
$$

El del lagrangiano es

$$
\begin{aligned}
d\mathcal{L} &= \sum_i \left\{ \frac{\partial \mathcal{L}}{\partial q_i} dq_i + \frac{\partial \mathcal{L}}{\partial \dot q_i} d\dot q_i \right\} \\
&= \sum_i \left\{ \dot p_i \, dq_i + p_i \, d\dot q_i \right\}.
\end{aligned} \tag{6}
$$

En el segundo término usaste la definición (2). En el primero, las ecuaciones de
Euler-Lagrange:

$$
\dot p_i = \frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot q_i} \right) = \frac{\partial \mathcal{L}}{\partial q_i}. \tag{7}
$$

Al reemplazar (6) en (5), los términos con $d\dot q_i$ se cancelan:

$$
dH = \sum_i \left\{ {-\dot p_i} \, dq_i + \dot q_i \, dp_i \right\}. \tag{8}
$$

Solo quedan $dq_i$ y $dp_i$, así que $H$ depende solo de $q_i$ y $p_i$. Para
saber de qué variables depende una función, mira los diferenciales y no los
coeficientes que los multiplican.

### Las ecuaciones canónicas

Para cualquier función $H(q_i, p_i)$ se cumple

$$
dH = \sum_i \left\{ \frac{\partial H}{\partial q_i} dq_i + \frac{\partial H}{\partial p_i} dp_i \right\}. \tag{9}
$$

Compara (8) con (9), término a término:

$$
\boxed{
\begin{aligned}
\dot q_i &= \frac{\partial H}{\partial p_i}, \\
\dot p_i &= -\frac{\partial H}{\partial q_i}.
\end{aligned}
} \tag{10}
$$

Son las **ecuaciones de Hamilton**, también llamadas **ecuaciones canónicas**.
Equivalen a las de Euler-Lagrange, pero son $2N$ ecuaciones de primer orden en
lugar de $N$ de segundo orden.

El procedimiento completo tiene cuatro pasos:

1. Escribe $\mathcal{L}$ en función de $q_i$ y $\dot q_i$.
2. Calcula $p_i = \partial \mathcal{L} / \partial \dot q_i$ y despeja $\dot q_i$
   en función de las $q$ y las $p$.
3. Calcula $H = \sum_i \dot q_i p_i - \mathcal{L}$ y elimina todas las $\dot
   q_i$.
4. Escribe las ecuaciones canónicas (10).

## Ejemplo: coordenadas cartesianas

El lagrangiano y los momentos son

$$
\begin{aligned}
\mathcal{L} &= \frac{1}{2} m (\dot x^2 + \dot y^2 + \dot z^2) - U(x, y, z), \\
p_i &= \frac{\partial \mathcal{L}}{\partial \dot x_i} = m \dot x_i \quad \Rightarrow \quad \dot x_i = \frac{p_i}{m}.
\end{aligned}
$$

Con $p^2 = p_x^2 + p_y^2 + p_z^2$, el hamiltoniano es

$$
\begin{aligned}
H &= \sum_i \dot x_i p_i - \mathcal{L} \\
&= \frac{p^2}{m} - \frac{1}{2} m \frac{p^2}{m^2} + U.
\end{aligned}
$$

Es decir,

$$
\boxed{H = \frac{p^2}{2m} + U.} \tag{11}
$$

Las ecuaciones canónicas dan

$$
\begin{aligned}
\dot x_i &= \frac{\partial H}{\partial p_i} = \frac{p_i}{m}, \\
\dot p_i &= -\frac{\partial H}{\partial x_i} = -\frac{\partial U}{\partial x_i} = F_i.
\end{aligned} \tag{12}
$$

La primera es la definición del momento y la segunda es la ley de Newton.

## Ejemplo: coordenadas esféricas

Ahora el lagrangiano es

$$
\mathcal{L} = \frac{1}{2} m (\dot r^2 + r^2 \dot\theta^2 + r^2 \dot\phi^2 \sin^2\theta) - U(r, \theta, \phi). \tag{13}
$$

Calcula los tres momentos y despeja las velocidades:

$$
\begin{aligned}
p_r &= m \dot r & &\Rightarrow & \dot r &= \frac{p_r}{m}, \\
p_\theta &= m r^2 \dot\theta & &\Rightarrow & \dot\theta &= \frac{p_\theta}{m r^2}, \\
p_\phi &= m r^2 \dot\phi \sin^2\theta & &\Rightarrow & \dot\phi &= \frac{p_\phi}{m r^2 \sin^2\theta}.
\end{aligned} \tag{14}
$$

Hay un atajo. La energía cinética es cuadrática en las velocidades, así que ya
sabes que la energía es

$$
E = \frac{1}{2} m (\dot r^2 + r^2 \dot\theta^2 + r^2 \dot\phi^2 \sin^2\theta) + U. \tag{15}
$$

Reemplaza (14) y tienes el hamiltoniano:

$$
H = \frac{1}{2m} \left\{ p_r^2 + \frac{p_\theta^2}{r^2} + \frac{p_\phi^2}{r^2 \sin^2\theta} \right\} + U. \tag{16}
$$

Las ecuaciones para $\dot r$, $\dot\theta$ y $\dot\phi$ repiten (14), como debe
ser. Las otras tres son

$$
\begin{aligned}
\dot p_r &= -\frac{\partial H}{\partial r} = \frac{p_\theta^2}{m r^3} + \frac{p_\phi^2}{m r^3 \sin^2\theta} - \frac{\partial U}{\partial r}, \\
\dot p_\theta &= -\frac{\partial H}{\partial \theta} = \frac{p_\phi^2 \cos\theta}{m r^2 \sin^3\theta} - \frac{\partial U}{\partial \theta}, \\
\dot p_\phi &= -\frac{\partial H}{\partial \phi} = -\frac{\partial U}{\partial \phi}.
\end{aligned} \tag{17}
$$

Las coordenadas cíclicas también se reconocen a simple vista:

$$
\boxed{\text{si } q_i \text{ no aparece en } H \ \Rightarrow \ p_i = \text{constante}.} \tag{18}
$$

En (16), $\phi$ es cíclica cuando $U$ no depende de $\phi$. Entonces $p_\phi$ se
conserva, y eso mismo dice la última línea de (17).

## El espacio de fases

Un sistema con $N$ grados de libertad tiene $N$ coordenadas y $N$ momentos.
Conocer su movimiento es conocer $2N$ funciones del tiempo. Puedes verlas como
una sola trayectoria en un espacio de $2N$ dimensiones, el **espacio de fases**.

Con $N = 1$ el espacio de fases es un plano. La trayectoria de un oscilador
armónico es una elipse, porque la energía

$$
E = \frac{p^2}{2m} + \frac{1}{2} m \omega^2 q^2
$$

es constante.

{{< svg
  src="oscilador.typ"
  alt="Tres elipses concéntricas en el plano con q en el eje horizontal y p en el vertical, recorridas en sentido horario"
  caption="El oscilador armónico en el espacio de fases. Cada elipse corresponde a una energía." >}}

Con $N = 2$ ya son cuatro dimensiones y no hay forma sencilla de dibujarlo, pero
la idea es la misma. Un punto del espacio de fases es un vector de $2N$
componentes:

$$
\vec z(t) = (q_1, \ldots, q_N, p_1, \ldots, p_N). \tag{19}
$$

En mecánica estadística se llama **microestado**, porque contiene la información
de todos los grados de libertad.

### Las trayectorias no se cruzan

Las ecuaciones de Hamilton son de primer orden. Si sabes dónde está el sistema
en el espacio de fases, sabes a dónde irá después: a $\vec z(t)$ le corresponde
un único $\vec z(t + \Delta t)$.

Si dos trayectorias se cruzaran, desde ese punto habría dos caminos posibles.
Por eso, cuando $H$ no depende explícitamente del tiempo, dos trayectorias
distintas nunca se cruzan.

Esto vale en el espacio de fases. En el espacio físico las trayectorias sí
pueden cruzarse: dos pelotas pueden pasar por el mismo punto con velocidades
distintas.

### El teorema de Liouville

Imagina que resuelves las ecuaciones de movimiento para muchas condiciones
iniciales cercanas. Tienes una nube de puntos en el espacio de fases, y cada
punto sigue su propia trayectoria.

**Teorema de Liouville.** La nube se mueve como un fluido incompresible: puede
deformarse, pero el volumen que ocupa en el espacio de fases no cambia. Con $N =
1$, ese volumen es un área.

{{< svg
  src="liouville.typ"
  alt="Una región circular del plano q p en t = 0 que se mueve alrededor del origen y se estira en dos instantes posteriores"
  caption="Una nube de péndulos en tres instantes. La región se estira, pero su área es siempre la misma." >}}

La demostración es corta. Un fluido con velocidad $\vec v$ es incompresible si
$\nabla \cdot \vec v = 0$. Aquí el espacio tiene $2N$ dimensiones y la velocidad
es $\dot{\vec z}$, así que hay que calcular

$$
\sum_{a=1}^{2N} \frac{\partial \dot z_a}{\partial z_a} = \sum_{i=1}^{N} \left\{ \frac{\partial \dot q_i}{\partial q_i} + \frac{\partial \dot p_i}{\partial p_i} \right\}.
$$

Usa las ecuaciones de Hamilton (10):

$$
\sum_{a=1}^{2N} \frac{\partial \dot z_a}{\partial z_a} = \sum_{i=1}^{N} \left\{ \frac{\partial^2 H}{\partial q_i \partial p_i} - \frac{\partial^2 H}{\partial p_i \partial q_i} \right\} = 0.
$$

Las derivadas cruzadas son iguales y todo se cancela.

El teorema dice más que la propiedad anterior. En un oscilador con fricción las
trayectorias tampoco se cruzan, pero todas caen en espiral hacia el origen y el
área de la nube se encoge. Ese sistema no obedece las ecuaciones de Hamilton con
$p = m\dot q$.

En el [capítulo
5]({{< relref "/apuntes/mecánica-analítica/5-movimiento-en-una-dimensión" >}})
viste que el método de Verlet con velocidades es **simpléctico**. Con un grado
de libertad, eso significa que conserva las áreas del espacio de fases, igual
que el movimiento real. No conserva la energía de forma exacta, pero su error se
mantiene acotado, y por eso sirve para simulaciones largas.

## Los corchetes de Poisson

Sea $f(q_i, p_i, t)$ una función de las coordenadas, los momentos y el tiempo.
Su derivada total es

$$
\frac{df}{dt} = \frac{\partial f}{\partial t} + \sum_i \left\{ \frac{\partial f}{\partial q_i} \dot q_i + \frac{\partial f}{\partial p_i} \dot p_i \right\}. \tag{20}
$$

Reemplaza $\dot q_i$ y $\dot p_i$ por las ecuaciones de Hamilton:

$$
\frac{df}{dt} = \frac{\partial f}{\partial t} + \sum_i \left\{ \frac{\partial f}{\partial q_i} \frac{\partial H}{\partial p_i} - \frac{\partial f}{\partial p_i} \frac{\partial H}{\partial q_i} \right\}. \tag{21}
$$

La suma se llama **corchete de Poisson** de $f$ y $H$:

$$
\boxed{[f, H] = \sum_i \left\{ \frac{\partial f}{\partial q_i} \frac{\partial H}{\partial p_i} - \frac{\partial f}{\partial p_i} \frac{\partial H}{\partial q_i} \right\}.} \tag{22}
$$

Con esta notación,

$$
\boxed{\frac{df}{dt} = \frac{\partial f}{\partial t} + [f, H].} \tag{23}
$$

### Cómo reconocer una cantidad conservada

Una cantidad $f$ es una **integral de movimiento** si $df/dt = 0$, es decir, si

$$
\frac{\partial f}{\partial t} + [f, H] = 0. \tag{24}
$$

Cuando $f$ no depende explícitamente del tiempo, la condición es

$$
\boxed{[f, H] = 0.} \tag{25}
$$

Es una prueba sistemática. Aplícala al momento angular de una partícula en el
plano, $J = x p_y - y p_x$, con $H = p^2/2m + U$:

$$
\begin{aligned}
[J, H] &= \frac{p_y p_x}{m} + y \frac{\partial U}{\partial x} - \frac{p_x p_y}{m} - x \frac{\partial U}{\partial y} \\
&= y \frac{\partial U}{\partial x} - x \frac{\partial U}{\partial y}.
\end{aligned}
$$

Si $U$ solo depende de $r$, entonces $\partial U / \partial x = U'(r) \, x/r$ y
$\partial U / \partial y = U'(r) \, y/r$. El corchete es cero y $J$ se conserva,
como ya sabías.

### El corchete de dos funciones cualesquiera

La definición sirve para dos funciones $f$ y $g$ cualesquiera:

$$
\boxed{[f, g] = \sum_i \left\{ \frac{\partial f}{\partial q_i} \frac{\partial g}{\partial p_i} - \frac{\partial f}{\partial p_i} \frac{\partial g}{\partial q_i} \right\}.} \tag{26}
$$

Prueba con $g = q_j$. Como $\partial q_j / \partial p_i = 0$ y $\partial q_j /
\partial q_i = \delta_{ij}$, queda

$$
[f, q_j] = -\frac{\partial f}{\partial p_j}. \tag{27a}
$$

Del mismo modo,

$$
[f, p_j] = \frac{\partial f}{\partial q_j}. \tag{27b}
$$

Usa ahora $f = H$ en estas dos fórmulas:

$$
\begin{aligned}
\dot q_i &= -[H, q_i], \\
\dot p_i &= -[H, p_i].
\end{aligned} \tag{28}
$$

El signo se puede quitar, porque la definición (26) implica

$$
[f, g] = -[g, f]. \tag{29}
$$

Entonces

$$
\begin{aligned}
\dot q_i &= [q_i, H], \\
\dot p_i &= [p_i, H].
\end{aligned} \tag{30}
$$

Con el vector $\vec z$ de la ecuación (19), las dos caben en una sola línea:

$$
\boxed{\dot z_a = [z_a, H].} \tag{31}
$$

Quedan los corchetes entre las propias $q$ y $p$. Con $f = q_k$ en (27a),

$$
[q_k, q_j] = 0. \tag{32a}
$$

Con $f = p_k$ en (27b),

$$
[p_k, p_j] = 0. \tag{32b}
$$

Y con $f = q_k$ en (27b),

$$
\boxed{[q_k, p_j] = \delta_{kj}.} \tag{32c}
$$

Si ya estudiaste mecánica cuántica, esta última te resultará conocida.

## La acción como función de las coordenadas

La acción es

$$
S = \int_{t_1}^{t_2} \mathcal{L} \, dt. \tag{33}
$$

Recuerda cómo salieron las ecuaciones de Euler-Lagrange. Con un grado de
libertad, la variación de la acción es

$$
\delta S = \int_{t_1}^{t_2} \left\{ \frac{\partial \mathcal{L}}{\partial q} \delta q + \frac{\partial \mathcal{L}}{\partial \dot q} \delta \dot q \right\} dt.
$$

Integra por partes el segundo término:

$$
\delta S = \left[ \frac{\partial \mathcal{L}}{\partial \dot q} \delta q \right]_{t_1}^{t_2} + \int_{t_1}^{t_2} \left\{ \frac{\partial \mathcal{L}}{\partial q} - \frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot q} \right) \right\} \delta q \, dt.
$$

Antes descartabas el término de frontera porque los dos extremos estaban fijos.
Ahora haz otra pregunta: ¿cómo cambia la acción de la trayectoria real si mueves
el punto de llegada? Deja fijo el inicio, $\delta q(t_1) = 0$, y permite que
$\delta q(t_2)$ sea distinto de cero.

{{< svg
  src="extremo.typ"
  alt="Dos trayectorias que salen del mismo punto en t1 y llegan a posiciones separadas por delta q en t2"
  caption="Dos trayectorias reales con el mismo inicio y distinto punto de llegada." >}}

Las dos trayectorias son reales, así que cumplen las ecuaciones de
Euler-Lagrange y la integral es cero. Solo queda la frontera. Llama $t$ a $t_2$
y usa $p = \partial \mathcal{L} / \partial \dot q$:

$$
\delta S = p \, \delta q.
$$

Con varios grados de libertad,

$$
\delta S = \sum_i p_i \, \delta q_i. \tag{34}
$$

Si miras $S$ como una función del punto de llegada $q_i$ y del tiempo $t$,
entonces

$$
\boxed{\frac{\partial S}{\partial q_i} = p_i.} \tag{35}
$$

Falta la dependencia con el tiempo. A lo largo de la trayectoria,

$$
\frac{dS}{dt} = \frac{\partial S}{\partial t} + \sum_i \frac{\partial S}{\partial q_i} \dot q_i = \frac{\partial S}{\partial t} + \sum_i p_i \dot q_i.
$$

Por otro lado, la definición (33) dice que $dS/dt = \mathcal{L}$. Por lo tanto

$$
\frac{\partial S}{\partial t} = \mathcal{L} - \sum_i p_i \dot q_i = -H.
$$

En resumen,

$$
\boxed{\frac{\partial S}{\partial q_i} = p_i, \qquad \frac{\partial S}{\partial t} = -H.} \tag{36}
$$

Estas relaciones valen cuando $S$ es una función de las coordenadas y del
tiempo:

$$
S = S(q_1, \ldots, q_N, t). \tag{37}
$$

### La ecuación de Hamilton-Jacobi

La segunda relación de (36) dice

$$
\frac{\partial S}{\partial t} = -H(q_1, \ldots, q_N, p_1, \ldots, p_N). \tag{38}
$$

Reemplaza cada $p_i$ por $\partial S / \partial q_i$:

$$
\boxed{\frac{\partial S}{\partial t} + H\left( q_1, \ldots, q_N, \frac{\partial S}{\partial q_1}, \ldots, \frac{\partial S}{\partial q_N} \right) = 0.} \tag{39}
$$

Es la **ecuación de Hamilton-Jacobi**, otra manera de formular la mecánica. En
lugar de muchas ecuaciones ordinarias tienes una sola ecuación en derivadas
parciales para $S(q_1, \ldots, q_N, t)$. Si $H$ depende también del tiempo, la
ecuación es la misma con $t$ entre los argumentos de $H$.

Por ejemplo, si

$$
H = \frac{p^2}{2m} + U(x), \tag{40}
$$

la ecuación es

$$
\frac{\partial S}{\partial t} + \frac{1}{2m} \left( \frac{\partial S}{\partial x} \right)^2 + U(x) = 0. \tag{41}
$$

Es una ecuación no lineal. Compruébala con la partícula libre que sale de $x_0$
en $t = 0$ y llega a $x$ en el tiempo $t$. Su velocidad es $(x - x_0)/t$ y su
acción es

$$
S = \frac{m (x - x_0)^2}{2t}.
$$

Al derivar obtienes $\partial S / \partial x = m (x - x_0)/t = p$ y $\partial S
/ \partial t = -m (x - x_0)^2 / 2t^2 = -p^2/2m$, justo lo que pide (36).

### Cuando la energía se conserva

Si $H = E$ es constante, la dependencia de $S$ con el tiempo es sencilla:

$$
S(q, t) = S_0(q) - E t. \tag{42}
$$

La ecuación (39) queda

$$
\boxed{H\left( q_1, \ldots, q_N, \frac{\partial S_0}{\partial q_1}, \ldots, \frac{\partial S_0}{\partial q_N} \right) = E.} \tag{43}
$$

Para el hamiltoniano (40),

$$
\boxed{\frac{1}{2m} \left( \frac{\partial S_0}{\partial x} \right)^2 + U(x) = E.} \tag{44}
$$

## La ecuación de Schrödinger, según Schrödinger

La ecuación (44) fue el punto de partida de Schrödinger para llegar a la suya.
Estos son los pasos de su primer artículo de 1926, publicado en el volumen 79 de
_Annalen der Physik_.

Primero cambió $S_0$ por una función nueva $\psi$:

$$
S_0 = K \log\psi, \tag{45}
$$

donde $K$ es una constante. Al resolver el átomo de hidrógeno encontró que debía
ser $K = \hbar$:

$$
S_0 = \hbar \log\psi. \tag{46}
$$

Como $\partial S_0 / \partial x = (\hbar/\psi) \, \partial\psi / \partial x$, la
ecuación (44) se convierte en

$$
\frac{\hbar^2}{2m} \left( \frac{\partial \psi}{\partial x} \right)^2 + [U(x) - E] \psi^2 = 0. \tag{47}
$$

Hasta aquí no hay nada nuevo: sigue siendo la ecuación de Hamilton-Jacobi. Se
puede resolver para cualquier valor de $E$, y Schrödinger sabía que en los
átomos solo aparecen ciertas energías.

Su idea fue no resolver (47). En su lugar tomó el lado izquierdo, lo integró en
todo el espacio y pidió que esa integral fuera un extremo:

$$
J = \int_{-\infty}^{\infty} dx \left\{ \frac{\hbar^2}{2m} \left( \frac{\partial \psi}{\partial x} \right)^2 + [U(x) - E] \psi^2 \right\}. \tag{48}
$$

Es el mismo problema que el del [principio de mínima
acción]({{< relref "/apuntes/mecánica-analítica/1-principio-de-mínima-acción" >}}).
Haz una variación

$$
\psi(x) \to \psi(x) + \epsilon \phi(x), \tag{49}
$$

con $\phi(x)$ arbitraria y $\epsilon$ muy pequeño. A primer orden,

$$
\begin{aligned}
\psi^2 &\to \psi^2 + 2\epsilon \, \psi \phi, \\
(\partial_x \psi)^2 &\to (\partial_x \psi)^2 + 2\epsilon \, (\partial_x \psi)(\partial_x \phi).
\end{aligned}
$$

La integral cambia en

$$
\delta J = 2\epsilon \int_{-\infty}^{\infty} dx \left\{ \frac{\hbar^2}{2m} (\partial_x \psi)(\partial_x \phi) + [U(x) - E] \psi \phi \right\}.
$$

Integra por partes el primer término. El término de frontera se anula si $\phi
\to 0$ en $\pm\infty$, y queda

$$
\delta J = 2\epsilon \int_{-\infty}^{\infty} dx \, \phi \left\{ {-\frac{\hbar^2}{2m}} \partial_x^2 \psi + [U(x) - E] \psi \right\}. \tag{50}
$$

Para que $\delta J = 0$ con cualquier $\phi$, la llave debe ser cero:

$$
\boxed{-\frac{\hbar^2}{2m} \frac{\partial^2 \psi}{\partial x^2} + U(x) \psi = E \psi.} \tag{51}
$$

Es la **ecuación de Schrödinger**. A diferencia de (47), es lineal. Si además
pides que $\psi$ se anule en el infinito, un estado ligado solo existe para
ciertos valores de $E$.

Este camino es una pista histórica, no una deducción: nada en la mecánica
clásica obliga a pedir que $J$ sea un extremo. La justificación fue que las
energías del hidrógeno salían bien.

## La cuantización canónica

Hay una receta general para construir la teoría cuántica que corresponde a un
lagrangiano $\mathcal{L}(q_1, \ldots, q_N, \dot q_1, \ldots, \dot q_N)$. Se
llama **cuantización canónica**.

Obtén los momentos $p_i$ y el hamiltoniano $H(q_i, p_i)$. Después convierte
$q_i$ y $p_i$ en **operadores**, que se escriben con un sombrero: $\hat q_i$ y
$\hat p_i$. Con los operadores importa el orden en que los multiplicas:

$$
\hat q_i \hat p_i \neq \hat p_i \hat q_i. \tag{52}
$$

La diferencia entre los dos órdenes se mide con el **conmutador**:

$$
[\hat A, \hat B] = \hat A \hat B - \hat B \hat A. \tag{53}
$$

Se usa la misma notación que en los corchetes de Poisson, y no es casualidad.
Buena parte de la teoría cuántica se obtiene de la clásica al cambiar corchetes
de Poisson por conmutadores divididos entre $i\hbar$. Para las coordenadas y los
momentos,

$$
\boxed{[\hat q_j, \hat p_k] = i\hbar \, \delta_{jk}.} \tag{54}
$$

Compárala con (32c).

### Un grado de libertad

Empieza con el hamiltoniano

$$
H = \frac{p^2}{2m} + U(x) \tag{55}
$$

y convierte $x$ y $p$ en operadores que cumplan

$$
[\hat x, \hat p] = i\hbar. \tag{56}
$$

Puedes trabajar con operadores abstractos o elegir una **representación**. La
más conocida es la **representación de coordenadas**:

$$
\begin{aligned}
\hat x &\to x \quad \text{(multiplicar por } x\text{)}, \\
\hat p &\to -i\hbar \frac{\partial}{\partial x}.
\end{aligned} \tag{57}
$$

Para ver que cumple (56), aplica el conmutador a una función cualquiera $f(x)$:

$$
\begin{aligned}
[\hat x, \hat p] f &= -i\hbar x \frac{\partial f}{\partial x} + i\hbar \frac{\partial}{\partial x} (x f) \\
&= -i\hbar x \frac{\partial f}{\partial x} + i\hbar \left\{ f + x \frac{\partial f}{\partial x} \right\} \\
&= i\hbar f.
\end{aligned}
$$

Como vale para cualquier $f$, se cumple (56). El hamiltoniano (55) se convierte
en el operador

$$
\hat H = -\frac{\hbar^2}{2m} \frac{\partial^2}{\partial x^2} + U(x). \tag{58}
$$

Un operador necesita algo sobre qué actuar. Esa es la **función de onda**
$\psi$, y con ella

$$
\hat H \psi = \left[ {-\frac{\hbar^2}{2m}} \frac{\partial^2}{\partial x^2} + U(x) \right] \psi = E \psi. \tag{59}
$$

Es otra vez la ecuación de Schrödinger (51).
