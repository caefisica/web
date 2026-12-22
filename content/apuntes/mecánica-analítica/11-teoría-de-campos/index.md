---
title: "Introducción a la teoría de campos"
description:
  "El principio de mínima acción para campos: la ecuación de Klein-Gordon, la de
  Schrödinger, el teorema de Noether y la energía y el momento de un campo."
lead:
  "El principio de mínima acción para campos: la ecuación de Klein-Gordon, la de
  Schrödinger, el teorema de Noether y la energía y el momento de un campo."
date: 2026-12-22T09:50:00-05:00
draft: false
weight: 110
toc: true
types: ["física"]
source: landi-mc-11
---

En mecánica, los grados de libertad son las posiciones $q_i(t)$ de las
partículas, y lo que buscamos es cómo cambian con el tiempo.

Ahora veremos otro tipo de sistema. Sus grados de libertad son **campos**
$\phi_i(t, \vec r)$, es decir, cantidades que dependen del tiempo y también del
espacio.

El ejemplo más simple es la temperatura de una habitación, $T(t, \vec r)$.
Cambia con la hora y cambia de un rincón a otro. Otro ejemplo son los campos
eléctrico y magnético, $\vec E$ y $\vec B$. Cada uno es un vector, así que en
total son seis campos: $E_i(t, \vec r)$ y $B_i(t, \vec r)$.

En principio, los campos no tienen nada que ver con la mecánica. Pero la
formulación de Lagrange es tan útil que vale la pena extenderla a ellos.

## La acción de un campo

El paso es directo. Definimos la acción como

$$
S = \int d^4 x \, \mathcal{L}, \tag{1}
$$

donde $d^4 x = dt \, dx \, dy \, dz$. Como ahora se integra también sobre el
espacio, $\mathcal{L}$ es una **densidad lagrangiana**: un lagrangiano por
unidad de volumen. Casi siempre se le dice simplemente lagrangiano. Después
buscamos el $\mathcal{L}$ para el que la condición $\delta S = 0$ da las
ecuaciones del campo. En el caso electromagnético, por ejemplo, serían las
ecuaciones de Maxwell.

### Una barra de hierro

Imagina que pateas el extremo de una barra larga de hierro. El golpe desplaza el
material, y ese desplazamiento viaja por la barra como una onda.

{{< svg
  src="barra.typ"
  alt="Una barra horizontal golpeada en su extremo izquierdo. Debajo, la gráfica del desplazamiento contra la posición muestra el mismo pulso en dos instantes: el segundo está más a la derecha, a una distancia v por la diferencia de tiempos."
  caption="El campo $\phi(t, x)$ dice cuánto se desplazó el material que está en $x$. El pulso avanza con la velocidad del sonido en la barra." >}}

La vibración se describe con un campo $\phi(t, x)$, que mide cuánto se desplazó
el material en la posición $x$ y en el instante $t$. Para simplificar, tomamos
una sola dimensión. El campo cumple la **ecuación de onda**:

$$
\partial_t^2 \phi = v^2 \, \partial_x^2 \phi, \tag{2}
$$

donde $\partial_t = \partial / \partial t$, $\partial_x = \partial / \partial x$
y $v$ es la velocidad del sonido en el material. En una barra de hierro es de
unos 5130 m/s.

Buscamos un lagrangiano que dé la ecuación (2). Al comienzo cuesta encontrarlo,
pero con la práctica te acostumbras. En este caso es

$$
\mathcal{L} = (\partial_t \phi)^2 - v^2 (\partial_x \phi)^2. \tag{3}
$$

Comprobemos que funciona. Hacemos una variación del campo:

$$
\phi'(t, x) = \phi(t, x) + \eta(t, x), \tag{4}
$$

donde $\eta$ es un campo muy pequeño. Es lo mismo que hicimos con $q(t)$ en el
[primer capítulo]({{< relref
"/apuntes/mecánica-analítica/1-principio-de-mínima-acción" >}}), solo que ahora
la variación depende de $t$ y de $x$. A primer orden en $\eta$, la acción cambia
en

$$
\delta S = 2 \int d^4 x \left[ (\partial_t \phi)(\partial_t \eta) - v^2 (\partial_x \phi)(\partial_x \eta) \right]. \tag{5}
$$

Integramos por partes. Los términos de frontera se anulan, porque pedimos que
$\eta = 0$ en los bordes:

$$
\begin{aligned}
\int d^4 x \, (\partial_t \phi)(\partial_t \eta) &= -\int d^4 x \, (\partial_t^2 \phi) \, \eta, \\
\int d^4 x \, (\partial_x \phi)(\partial_x \eta) &= -\int d^4 x \, (\partial_x^2 \phi) \, \eta.
\end{aligned}
$$

Entonces

$$
\delta S = -2 \int d^4 x \left[ \partial_t^2 \phi - v^2 \, \partial_x^2 \phi \right] \eta.
$$

Como $\eta$ es arbitrario, $\delta S = 0$ exige que el corchete sea cero, y esa
es la ecuación (2).

Partimos de una ecuación conocida y construimos un lagrangiano para ella. En
mecánica empezamos igual, con la ley de Newton. Luego vimos la ventaja de ese
camino: el lagrangiano permite aprovechar las simetrías del problema. Con los
campos pasará lo mismo.

## Campos relativistas

Casi todo lo que sigue trata de campos que cambian de una manera conocida bajo
las transformaciones de Lorentz. Recuerda, del capítulo de [relatividad
especial]({{< relref "/apuntes/mecánica-analítica/10-relatividad-especial" >}}),
que un cuadrivector cambia así:

$$
x^\mu \to x'^\mu = \Lambda^\mu{}_\nu \, x^\nu. \tag{6}
$$

El caso más simple es el **campo escalar** $\phi(x)$. Aquí $x$ abrevia las
cuatro coordenadas: $\phi(x) = \phi(x^0, x^1, x^2, x^3)$. Un campo es escalar si
cumple

$$
\phi(x) \to \phi'(x') = \phi(x). \tag{7}
$$

Es decir, los dos observadores le dan coordenadas distintas al mismo evento,
pero miden en él el mismo valor del campo.

El campo escalar es el lugar ideal para aprender las técnicas, y además aparece
en la naturaleza: el bosón de Higgs se describe con campos escalares.

### La derivada de un campo

El lagrangiano tiene que ser un invariante de Lorentz, para que la acción
también lo sea. Eso limita mucho las opciones. Las potencias $\phi, \phi^2,
\phi^3, \ldots$ son invariantes, pero solas no producen ninguna dinámica. Hacen
falta derivadas.

La diferencial de $\phi$ es

$$
d\phi = \frac{\partial \phi}{\partial x^\mu} \, dx^\mu. \tag{8}
$$

Como $d\phi$ es un escalar y $dx^\mu$ es un cuadrivector contravariante, la
derivada tiene que ser un cuadrivector covariante. Por eso se escribe con el
índice abajo:

$$
\partial_\mu \phi = \frac{\partial \phi}{\partial x^\mu}. \tag{9}
$$

Sus componentes son

$$
\partial_\mu \phi = \left( \frac{1}{c} \frac{\partial \phi}{\partial t}, \; \frac{\partial \phi}{\partial x}, \; \frac{\partial \phi}{\partial y}, \; \frac{\partial \phi}{\partial z} \right). \tag{10}
$$

Al subir el índice con la métrica, las componentes espaciales cambian de signo:

$$
\partial^\mu \phi = \left( \frac{1}{c} \frac{\partial \phi}{\partial t}, \; {-\frac{\partial \phi}{\partial x}}, \; {-\frac{\partial \phi}{\partial y}}, \; {-\frac{\partial \phi}{\partial z}} \right). \tag{11}
$$

Con la posición es al revés: $x^\mu$ tiene todos los signos positivos y $x_\mu$
lleva los negativos. Si te confundes, vuelve a la ecuación (8).

### El lagrangiano más general

Las derivadas deben aparecer en una combinación escalar. Para eso hay que
contraer $\partial_\mu \phi$ con otro cuadrivector, y el único disponible es él
mismo. Queda

$$
(\partial_\mu \phi)(\partial^\mu \phi).
$$

También podríamos usar el cuadrado de esta combinación, pero daría ecuaciones no
lineales. Y si pusiéramos segundas derivadas al cuadrado, como $(\partial_\mu
\partial^\mu \phi)^2$, la ecuación de movimiento tendría derivadas de cuarto
orden. Sin esos términos, el lagrangiano de un campo escalar tiene la forma

$$
\mathcal{L} = \alpha (\partial_\mu \phi)(\partial^\mu \phi) + c_1 \phi + c_2 \phi^2 + c_3 \phi^3 + \cdots, \tag{12}
$$

donde $\alpha, c_1, c_2, \ldots$ son constantes.

Los términos $\phi$ y $\phi^2$ dan ecuaciones lineales. Un campo con ecuaciones
lineales se llama **campo libre**. Los términos $\phi^3$, $\phi^4$, etc. dan
ecuaciones no lineales, mucho más difíciles. Son muy importantes, porque
describen las interacciones, pero suelen tratarse después, como perturbaciones
del campo libre. Aquí los dejamos de lado.

Completando cuadrados y redefiniendo $\phi$, el término lineal desaparece. La
constante $\alpha$ se fija por convención, así que solo queda una constante
libre:

$$
\boxed{\mathcal{L} = \frac{1}{2} (\partial_\mu \phi)(\partial^\mu \phi) - \frac{m^2}{2} \phi^2.} \tag{13}
$$

El signo menos se elige así porque $m$ resultará ser una masa.

Los pasos que llevan a (13) son muy firmes. Salvo derivadas totales, que no
cambian las ecuaciones de movimiento, es el lagrangiano más general de un campo
escalar real que cumple tres condiciones:

1. Es invariante de Lorentz.
2. Sus ecuaciones de movimiento no tienen derivadas de orden mayor que dos.
3. Sus ecuaciones de movimiento son lineales en $\phi$.

## Unidades naturales

En teoría de campos casi todos usan las **unidades naturales**, en las que

$$
\boxed{c = \hbar = 1.} \tag{14}
$$

Con $c = 1$, el tiempo y el espacio tienen la misma dimensión, y la energía
tiene la misma dimensión que la masa. Como $\hbar$ se mide en $\text{J} \cdot
\text{s} = \text{kg} \, \text{m}^2 / \text{s}$, al poner también $\hbar = 1$
resulta

$$
[\text{masa}] = \frac{1}{[\text{longitud}]}. \tag{15}
$$

Todo se puede medir entonces en potencias de una sola unidad. Se suele usar el
$\text{GeV} = 10^9 \, \text{eV}$:

$$
\begin{aligned}
\text{longitud:} \quad 1 \, \text{GeV}^{-1} &= 1{,}97 \times 10^{-14} \, \text{cm}, \\
\text{tiempo:} \quad 1 \, \text{GeV}^{-1} &= 6{,}58 \times 10^{-25} \, \text{s}, \\
\text{masa:} \quad 1 \, \text{GeV} &= 1{,}78 \times 10^{-24} \, \text{g}.
\end{aligned} \tag{16}
$$

La acción tiene las unidades de $\hbar$, así que no tiene dimensiones:

$$
[S] = \text{GeV}^0. \tag{17}
$$

Como $d^4 x$ se mide en $\text{GeV}^{-4}$, el lagrangiano cumple

$$
[\mathcal{L}] = \text{GeV}^4. \tag{18}
$$

Apliquemos esto a (13). Cada derivada aporta un GeV, así que el primer término
exige $[\phi] = \text{GeV}$. Para que el segundo también tenga unidades de
$\text{GeV}^4$ hace falta $[m] = \text{GeV}$, que es justo la unidad de una
masa.

De aquí en adelante, $c = \hbar = 1$.

## La ecuación de Klein-Gordon

La acción del lagrangiano (13) es

$$
S = \int d^4 x \left\{ \frac{1}{2} (\partial_\mu \phi)(\partial^\mu \phi) - \frac{1}{2} m^2 \phi^2 \right\}. \tag{19}
$$

Hacemos la variación $\phi \to \phi + \eta$ y nos quedamos con el primer orden.
Los dos términos cruzados de las derivadas son iguales, porque da lo mismo cuál
de los dos índices está arriba:

$$
\delta S = \int d^4 x \left\{ (\partial_\mu \eta)(\partial^\mu \phi) - m^2 \phi \, \eta \right\}.
$$

Integramos por partes el primer término:

$$
\delta S = -\int d^4 x \; \eta \left[ \partial_\mu \partial^\mu \phi + m^2 \phi \right]. \tag{20}
$$

La ecuación de movimiento es

$$
\boxed{\partial_\mu \partial^\mu \phi + m^2 \phi = 0.} \tag{21}
$$

Es la **ecuación de Klein-Gordon**, que en el capítulo anterior salió de $E^2 =
p^2 + m^2$. Aquí salió solo de pedir la simetría de Lorentz.

El operador $\partial_\mu \partial^\mu$ se llama **d'alembertiano** y tiene su
propio símbolo. De (10) y (11), con $c = 1$,

$$
\Box \phi = \partial_\mu \partial^\mu \phi = \partial_t^2 \phi - \nabla^2 \phi. \tag{22}
$$

Entonces (21) queda

$$
\boxed{(\Box + m^2) \phi = 0.} \tag{23}
$$

Es una ecuación de onda con un término más, el de la masa.

### Por qué m es una masa

Prueba una onda plana, $\phi = \cos(\vec k \cdot \vec r - \omega t)$. Cada
derivada temporal doble da $-\omega^2$, y el laplaciano da $-k^2$. La ecuación
(23) se cumple si

$$
\omega^2 = k^2 + m^2.
$$

En unidades naturales, la energía de un cuanto es $E = \omega$ y su momento es
$\vec p = \vec k$. La condición es entonces $E^2 = p^2 + m^2$, la relación entre
la energía y el momento de una partícula de masa $m$.

{{< svg
  src="dispersion.typ"
  alt="Gráfica de la frecuencia contra el número de onda. La curva del campo con masa empieza en m y se acerca por arriba a la recta del campo sin masa, que sale del origen."
  caption="Un campo con masa no oscila con frecuencias menores que $m$. Para $k$ grande, su curva se acerca a la recta $\omega = k$ de una onda sin masa." >}}

### El hamiltoniano

Igual que en mecánica, definimos el **campo conjugado** de $\phi$:

$$
\pi = \frac{\partial \mathcal{L}}{\partial (\partial_0 \phi)}.
$$

Para calcularlo, separamos el tiempo y el espacio en el lagrangiano:

$$
\mathcal{L} = \frac{1}{2} (\partial_0 \phi)^2 - \frac{1}{2} (\nabla \phi)^2 - \frac{m^2}{2} \phi^2.
$$

Entonces

$$
\boxed{\pi = \partial_0 \phi.} \tag{24}
$$

Con $\pi$ se define la **densidad hamiltoniana**: $\mathcal{H} = \pi \,
(\partial_0 \phi) - \mathcal{L}$. Es la misma receta de la [mecánica
hamiltoniana]({{< relref
"/apuntes/mecánica-analítica/9-mecánica-hamiltoniana" >}}). El resultado es

$$
\boxed{\mathcal{H} = \frac{1}{2} \left[ \pi^2 + (\nabla \phi)^2 + m^2 \phi^2 \right].} \tag{25}
$$

El lagrangiano trata igual al tiempo y al espacio, así que es más cómodo en
relatividad. El hamiltoniano separa el tiempo. En la teoría clásica de campos
casi todo se hace con lagrangianos. El hamiltoniano cobra importancia cuando la
teoría se cuantiza.

## Las ecuaciones de Euler-Lagrange

Ahora hagamos el cálculo en general. Tenemos varios campos $\phi_n$, con $n = 1,
2, \ldots$, y solo suponemos que el lagrangiano depende de los campos y de sus
primeras derivadas:

$$
\mathcal{L} = \mathcal{L}(\phi_n, \partial_\mu \phi_n).
$$

Variamos cada campo por separado, $\phi_n \to \phi_n + \eta_n$, donde los
$\eta_n$ son pequeños e independientes. La acción cambia en

$$
\delta S = \sum_n \int d^4 x \left\{ \frac{\partial \mathcal{L}}{\partial \phi_n} \eta_n + \frac{\partial \mathcal{L}}{\partial (\partial_\mu \phi_n)} \partial_\mu \eta_n \right\}.
$$

En el último término hay una suma sobre $\mu$. Lo integramos por partes, con
$\eta_n = 0$ en la frontera:

$$
\delta S = \sum_n \int d^4 x \; \eta_n \left\{ \frac{\partial \mathcal{L}}{\partial \phi_n} - \partial_\mu \left( \frac{\partial \mathcal{L}}{\partial (\partial_\mu \phi_n)} \right) \right\}. \tag{26}
$$

Como los $\eta_n$ son independientes, cada llave tiene que ser cero:

$$
\boxed{\frac{\partial \mathcal{L}}{\partial \phi_n} - \partial_\mu \left( \frac{\partial \mathcal{L}}{\partial (\partial_\mu \phi_n)} \right) = 0.} \tag{27}
$$

Son las **ecuaciones de Euler-Lagrange** para campos, una por cada $\phi_n$. En
mecánica había una sola derivada, $d/dt$. Ahora hay cuatro, una por cada
coordenada del espacio-tiempo.

La ecuación (27) vale para cualquier lagrangiano que dependa a lo más de las
primeras derivadas. Aun así, muchas veces es más fácil calcular $\delta S$
directamente, como hicimos para llegar a (21).

### El lagrangiano de Schrödinger

La ecuación de Schrödinger, con $\hbar = 1$, es

$$
i \, \partial_t \psi = -\frac{1}{2m} \nabla^2 \psi + V \psi. \tag{28}
$$

La función de onda $\psi(t, \vec r)$ depende del tiempo y del espacio, así que
también es un campo. Podemos buscarle un lagrangiano.

Como $\psi$ es compleja, tiene dos grados de libertad. Se tratan tomando $\psi$
y $\psi^\ast$ como campos independientes. El lagrangiano es

$$
\mathcal{L} = \frac{i}{2} \left[ \psi^\ast \partial_t \psi - (\partial_t \psi^\ast) \psi \right] - \frac{1}{2m} \nabla \psi^\ast \cdot \nabla \psi - V \psi^\ast \psi. \tag{29}
$$

Para comprobarlo, aplicamos (27) a $\psi^\ast$. Necesitamos tres derivadas:

$$
\begin{aligned}
\frac{\partial \mathcal{L}}{\partial \psi^\ast} &= \frac{i}{2} \partial_t \psi - V \psi, \\
\partial_t \frac{\partial \mathcal{L}}{\partial (\partial_t \psi^\ast)} &= -\frac{i}{2} \partial_t \psi, \\
\partial_i \frac{\partial \mathcal{L}}{\partial (\partial_i \psi^\ast)} &= -\frac{1}{2m} \nabla^2 \psi.
\end{aligned}
$$

La ecuación (27) da

$$
\frac{i}{2} \partial_t \psi - V \psi + \frac{i}{2} \partial_t \psi + \frac{1}{2m} \nabla^2 \psi = 0,
$$

que es la ecuación (28). Si aplicas (27) a $\psi$, obtienes la ecuación de
$\psi^\ast$, que es la conjugada de (28).

### Un lagrangiano que no es real

El lagrangiano (29) es real, como se espera. Pero lo que importa es la acción, y
a veces conviene un lagrangiano que solo es real después de integrar por partes.
Si integramos por partes el segundo término y el de los gradientes, llegamos a

$$
\mathcal{L} = i \psi^\ast \partial_t \psi + \frac{1}{2m} \psi^\ast \nabla^2 \psi - V \psi^\ast \psi. \tag{30}
$$

Aquí no hay derivadas de $\psi^\ast$, así que la ecuación de movimiento sale en
un paso:

$$
\frac{\partial \mathcal{L}}{\partial \psi^\ast} = i \, \partial_t \psi + \frac{1}{2m} \nabla^2 \psi - V \psi = 0.
$$

Ten cuidado, sin embargo: un lagrangiano que no es real puede dar problemas al
estudiar las simetrías.

## El teorema de Noether

El **teorema de Noether** asocia una cantidad conservada a cada simetría
continua del sistema. Ya viste casos particulares en [momento y
energía]({{< relref
"/apuntes/mecánica-analítica/4-momento-y-energía" >}}): si el lagrangiano no
depende del tiempo, la energía se conserva.

Un campo también lleva energía. La simetría ante traslaciones en el tiempo nos
dirá cuál es. Las traslaciones en el espacio darán el momento del campo, y las
rotaciones darán su momento angular.

Basta estudiar transformaciones infinitesimales, de la forma

$$
\begin{aligned}
x^\mu &\to x'^\mu = x^\mu + \epsilon^a A_a^\mu(x), \\
\phi_n(x) &\to \phi_n'(x') = \phi_n(x) + \epsilon^a F_{na}(\phi),
\end{aligned} \tag{31}
$$

donde los $\epsilon^a$ son parámetros pequeños y constantes. $A_a^\mu$ dice cómo
cambian las coordenadas y $F_{na}$ dice cómo cambian los campos. Por ejemplo,
una traslación en el espacio-tiempo es

$$
\begin{aligned}
x^\mu &\to x'^\mu = x^\mu + \epsilon^\mu, \\
\phi_n(x) &\to \phi_n'(x') = \phi_n(x).
\end{aligned} \tag{32}
$$

En ese caso el índice $a$ es un índice de Lorentz, $A_a^\mu = \delta_a^\mu$ y
$F_{na} = 0$.

Vamos a demostrar el teorema una sola vez, en general, y después lo aplicaremos
cuantas veces haga falta. El plan es mostrar que la acción cambia así:

$$
\delta S = -\epsilon^a \int d^4 x \; \partial_\mu \theta_a^\mu, \tag{33}
$$

donde las $\theta_a^\mu$ son cantidades que vamos a encontrar. Si la
transformación es una simetría, $\delta S = 0$ en cualquier región de
integración, y entonces

$$
\partial_\mu \theta_a^\mu = 0. \tag{34}
$$

Las $\theta_a^\mu$ se llaman **corrientes de Noether**.

## Demostración del teorema

La demostración es larga, pero cada paso es sencillo. Si prefieres ver primero
para qué sirve, salta a la ecuación (45) y al ejemplo que la sigue.

La variación de la acción es

$$
\delta S = \int d^4 x' \, \mathcal{L}' - \int d^4 x \, \mathcal{L}, \tag{35}
$$

donde $\mathcal{L}'$ es el lagrangiano evaluado en $\phi_n'(x')$ y
$\partial_\mu' \phi_n'(x')$. Hay que ver cómo cambian dos cosas: $d^4 x'$ y
$\mathcal{L}'$.

### El elemento de volumen

Al cambiar de coordenadas aparece el determinante del jacobiano:

$$
d^4 x' = \left| \frac{\partial x'}{\partial x} \right| d^4 x. \tag{36}
$$

De (31),

$$
\frac{\partial x'^\mu}{\partial x^\nu} = \delta_\nu^\mu + \epsilon^a \partial_\nu A_a^\mu. \tag{37}
$$

Es la identidad más una matriz pequeña. Cada elemento fuera de la diagonal es de
orden $\epsilon$, y en el determinante siempre aparecen multiplicados al menos
de dos en dos. A primer orden solo queda el producto de la diagonal:

$$
(1 + \epsilon^a \partial_0 A_a^0)(1 + \epsilon^a \partial_1 A_a^1) \cdots \simeq 1 + \epsilon^a \partial_\mu A_a^\mu.
$$

Por lo tanto,

$$
d^4 x' = (1 + \epsilon^a \partial_\mu A_a^\mu) \, d^4 x. \tag{38}
$$

### Las derivadas de los campos

En $\mathcal{L}'$ aparecen derivadas respecto de $x'$. Con la regla de la
cadena,

$$
\partial_\mu' \phi_n'(x') = \frac{\partial x^\nu}{\partial x'^\mu} \, \partial_\nu \left[ \phi_n + \epsilon^a F_{na} \right]. \tag{39}
$$

El primer factor es la inversa de (37). A primer orden, la inversa de $1 +
\epsilon M$ es $1 - \epsilon M$, porque su producto es $1$ más términos de orden
$\epsilon^2$. Así que basta con cambiar un signo:

$$
\frac{\partial x^\nu}{\partial x'^\mu} = \delta_\mu^\nu - \epsilon^a \partial_\mu A_a^\nu. \tag{40}
$$

Al reemplazarla en (39) queda

$$
\partial_\mu' \phi_n' = \partial_\mu \phi_n + \epsilon^a \left[ \partial_\mu F_{na} - (\partial_\nu \phi_n) \, \partial_\mu A_a^\nu \right].
$$

### El cambio del lagrangiano

Tanto los campos como sus derivadas cambian un poco. Un desarrollo de Taylor a
primer orden da $\mathcal{L}' = \mathcal{L} + \delta \mathcal{L}$. Para escribir
menos, definimos

$$
\Pi_n^\mu = \frac{\partial \mathcal{L}}{\partial (\partial_\mu \phi_n)}.
$$

Entonces

$$
\delta \mathcal{L} = \epsilon^a \sum_n \left\{ \frac{\partial \mathcal{L}}{\partial \phi_n} F_{na} + \Pi_n^\mu \left[ \partial_\mu F_{na} - (\partial_\nu \phi_n) \, \partial_\mu A_a^\nu \right] \right\}. \tag{41}
$$

Con esta notación, las ecuaciones de Euler-Lagrange dicen que $\partial
\mathcal{L} / \partial \phi_n = \partial_\mu \Pi_n^\mu$. Los dos primeros
términos de (41) se juntan en la derivada de un producto:

$$
(\partial_\mu \Pi_n^\mu) F_{na} + \Pi_n^\mu \, \partial_\mu F_{na} = \partial_\mu (\Pi_n^\mu F_{na}).
$$

Queda

$$
\delta \mathcal{L} = \epsilon^a \sum_n \left\{ \partial_\mu (\Pi_n^\mu F_{na}) - \Pi_n^\mu (\partial_\nu \phi_n) \, \partial_\mu A_a^\nu \right\}. \tag{42}
$$

### Todo junto

Reemplazamos (38) en (35). Como $\delta \mathcal{L}$ ya es de orden $\epsilon$,
su producto con $\epsilon^a \partial_\mu A_a^\mu$ se descarta:

$$
\delta S = \int d^4 x \left[ \epsilon^a (\partial_\mu A_a^\mu) \mathcal{L} + \delta \mathcal{L} \right]. \tag{43}
$$

Queremos que todo tenga la forma $\partial_\mu(\cdots)$. El término con $F_{na}$
ya la tiene. Los otros dos los escribimos con la regla del producto:

$$
(\partial_\mu A_a^\mu) \mathcal{L} = \partial_\mu (A_a^\mu \mathcal{L}) - A_a^\mu \, \partial_\mu \mathcal{L}, \tag{44}
$$

$$
\Pi_n^\mu (\partial_\nu \phi_n) \, \partial_\mu A_a^\nu = \partial_\mu \left[ \Pi_n^\mu (\partial_\nu \phi_n) A_a^\nu \right] - A_a^\nu \, \partial_\mu \left[ \Pi_n^\mu \, \partial_\nu \phi_n \right]. \tag{44'}
$$

El primer término de cada una tiene la forma que buscamos. Los que sobran se
cancelan entre sí. Para verlo, calculamos la derivada del lagrangiano:

$$
\partial_\nu \mathcal{L} = \sum_n \left\{ \frac{\partial \mathcal{L}}{\partial \phi_n} \partial_\nu \phi_n + \Pi_n^\mu \, \partial_\nu \partial_\mu \phi_n \right\}.
$$

Usamos otra vez las ecuaciones de Euler-Lagrange y volvemos a juntar un
producto:

$$
\partial_\nu \mathcal{L} = \sum_n \partial_\mu \left[ \Pi_n^\mu \, \partial_\nu \phi_n \right].
$$

Al sumar sobre $n$, lo que sobra en (44') es entonces $A_a^\nu \, \partial_\nu
\mathcal{L}$, igual a lo que sobra en (44). En (43) entran con signos opuestos y
se cancelan. Solo quedan derivadas totales:

$$
\delta S = \epsilon^a \int d^4 x \; \partial_\mu \left\{ \mathcal{L} A_a^\mu + \sum_n \Pi_n^\mu \left[ F_{na} - (\partial_\nu \phi_n) A_a^\nu \right] \right\}.
$$

Definimos la corriente de Noether como la llave con el signo cambiado:

$$
\boxed{\theta_a^\mu = \sum_n \frac{\partial \mathcal{L}}{\partial (\partial_\mu \phi_n)} \left[ (\partial_\nu \phi_n) A_a^\nu - F_{na} \right] - \mathcal{L} A_a^\mu.} \tag{45}
$$

Con ella,

$$
\delta S = -\epsilon^a \int d^4 x \; \partial_\mu \theta_a^\mu. \tag{46}
$$

Si la transformación es una simetría del sistema, entonces

$$
\partial_\mu \theta_a^\mu = 0 \quad \text{para cada } a. \tag{47}
$$

Esto termina la demostración. Si llegaste hasta aquí, te ganaste un café.

En dos pasos usamos las ecuaciones de Euler-Lagrange. Por eso la corriente se
conserva solo para los campos que cumplen las ecuaciones de movimiento.

## La corriente de probabilidad

Un ejemplo ayuda a entender qué significa (47). El lagrangiano de Schrödinger
(29) no cambia si multiplicamos la función de onda por una fase constante:

$$
\psi \to e^{i\theta} \psi, \qquad \psi^\ast \to e^{-i\theta} \psi^\ast. \tag{48}
$$

La versión infinitesimal es

$$
\psi \to \psi + i\theta \psi, \qquad \psi^\ast \to \psi^\ast - i\theta \psi^\ast. \tag{49}
$$

Hay un solo parámetro, $\epsilon = \theta$. Las coordenadas no cambian, así que
$A^\mu = 0$. Con $\phi_1 = \psi$ y $\phi_2 = \psi^\ast$,

$$
F_1 = i\psi, \qquad F_2 = -i\psi^\ast.
$$

La corriente (45) es

$$
\theta^\mu = -i \left\{ \frac{\partial \mathcal{L}}{\partial (\partial_\mu \psi)} \psi - \frac{\partial \mathcal{L}}{\partial (\partial_\mu \psi^\ast)} \psi^\ast \right\}.
$$

Para $\mu = 0$, las derivadas son $\frac{i}{2} \psi^\ast$ y $-\frac{i}{2} \psi$,
y resulta la densidad de probabilidad:

$$
\theta^0 = |\psi|^2. \tag{50}
$$

Para $\mu = i$ son $-\frac{1}{2m} \partial_i \psi^\ast$ y $-\frac{1}{2m}
\partial_i \psi$. Las tres componentes forman el vector

$$
\vec J = \frac{i}{2m} \left[ (\nabla \psi^\ast) \psi - \psi^\ast \nabla \psi \right]. \tag{51}
$$

Es la **corriente de probabilidad** de la mecánica cuántica. La ecuación (47)
dice que

$$
\partial_0 \theta^0 + \partial_i \theta^i = 0, \tag{52}
$$

o, con otras letras,

$$
\frac{\partial}{\partial t} |\psi|^2 + \nabla \cdot \vec J = 0. \tag{53}
$$

### Qué dice una ecuación de continuidad

La ecuación (53) es una **ecuación de continuidad**. Para entenderla, la
integramos en un volumen $V$ del espacio y usamos el teorema de la divergencia:

$$
\int_V d^3 x \; \nabla \cdot \vec J = \int_{\partial V} d\vec \sigma \cdot \vec J,
$$

donde $\partial V$ es la superficie que encierra el volumen.

{{< svg
  src="volumen.typ"
  alt="Un volumen V encerrado por una superficie. Las flechas de la corriente J entran por la izquierda y salen por la derecha. En un punto de la superficie, el vector dσ apunta hacia afuera."
  caption="El vector $d\vec \sigma$ apunta hacia afuera del volumen. Si sale más corriente de la que entra, la probabilidad dentro de $V$ disminuye." >}}

Obtenemos

$$
\boxed{\frac{d}{dt} \int_V d^3 x \, |\psi|^2 = -\int_{\partial V} d\vec \sigma \cdot \vec J.} \tag{54}
$$

A la izquierda está el cambio de la probabilidad de encontrar la partícula en
$V$. A la derecha está la probabilidad que cruza la superficie. Es decir, la
probabilidad dentro de $V$ solo cambia si algo entra o sale por el borde.

Si $V$ es todo el espacio y $\psi \to 0$ con suficiente rapidez en el infinito,
no sale nada:

$$
\frac{dP}{dt} = 0, \qquad P = \int d^3 x \, |\psi|^2. \tag{55}
$$

La probabilidad de encontrar el electrón en algún lugar es constante: el
electrón nunca desaparece. Y todo esto salió de una simetría, la de cambiar la
fase de $\psi$.

### La carga conservada

El mismo razonamiento vale para cualquier corriente de Noether. La ecuación (47)
es

$$
\frac{\partial \theta_a^0}{\partial t} + \nabla \cdot \vec \theta_a = 0. \tag{56}
$$

Para cada $a$ definimos la **carga conservada**

$$
q_a = \int d^3 x \; \theta_a^0. \tag{57}
$$

Si los campos se anulan en el infinito,

$$
\frac{dq_a}{dt} = 0. \tag{58}
$$

Así, $\theta_a^0$ es la densidad de la carga y $\theta_a^i$ es su flujo. El
nombre "carga" es general: puede ser la carga eléctrica, pero también la energía
o el momento.

En resumen:

$$
\boxed{\begin{aligned}
x^\mu &\to x^\mu + \epsilon^a A_a^\mu \\
\phi_n &\to \phi_n + \epsilon^a F_{na} \\
\theta_a^\mu &= \sum_n \frac{\partial \mathcal{L}}{\partial (\partial_\mu \phi_n)} \left[ (\partial_\nu \phi_n) A_a^\nu - F_{na} \right] - \mathcal{L} A_a^\mu \\
\partial_\mu \theta_a^\mu &= 0 \\
q_a &= \int d^3 x \; \theta_a^0, \qquad \dot q_a = 0
\end{aligned}} \tag{59}
$$

## El tensor de energía-momento

Veamos ahora las traslaciones en el espacio-tiempo:

$$
x^\mu \to x^\mu + \epsilon^\mu, \qquad \phi_n(x) \to \phi_n(x). \tag{60}
$$

Aquí $F_{na} = 0$ y $A_a^\mu = \delta_a^\mu$. El índice $a$ es un índice de
Lorentz, así que lo llamamos $\nu$. La corriente de Noether es el **tensor de
energía-momento**:

$$
\boxed{T^\mu{}_\nu = \sum_n \frac{\partial \mathcal{L}}{\partial (\partial_\mu \phi_n)} \partial_\nu \phi_n - \delta^\mu_\nu \, \mathcal{L}.} \tag{61}
$$

Se suele escribir con los dos índices arriba. Al subir $\nu$ con la métrica,
$\delta^\mu_\nu$ se convierte en $\eta^{\mu\nu}$:

$$
\boxed{T^{\mu\nu} = \sum_n \frac{\partial \mathcal{L}}{\partial (\partial_\mu \phi_n)} \partial^\nu \phi_n - \eta^{\mu\nu} \mathcal{L}.} \tag{62}
$$

Los dos índices significan cosas distintas:

- $\mu$ separa la carga del flujo: $\mu = 0$ es la densidad y $\mu = i$ es la
  corriente.
- $\nu$ dice qué traslación se hizo: $\nu = 0$ es en el tiempo y $\nu = i$ es en
  el espacio.

### La energía

La carga de las traslaciones en el tiempo es la energía. Su densidad es

$$
T^{00} = \sum_n \frac{\partial \mathcal{L}}{\partial (\partial_0 \phi_n)} \partial^0 \phi_n - \mathcal{L}. \tag{63}
$$

El primer factor es el campo conjugado de $\phi_n$:

$$
\pi_n = \frac{\partial \mathcal{L}}{\partial (\partial_0 \phi_n)}. \tag{64}
$$

Queda la misma fórmula del hamiltoniano que ya conoces de la mecánica:

$$
T^{00} = \sum_n \pi_n \, \partial_0 \phi_n - \mathcal{L}. \tag{65}
$$

La energía total es

$$
E = \int d^3 x \; T^{00}, \tag{66}
$$

y es constante: $dE/dt = 0$. Las componentes $T^{i0}$ son el flujo de energía.

### El momento

Las componentes $T^{0i}$ son la densidad de momento:

$$
\wp^i = T^{0i} = \sum_n \pi_n \, \partial^i \phi_n. \tag{67}
$$

El momento total del campo es

$$
P^i = \int d^3 x \; \wp^i, \tag{68}
$$

y también es constante. Escribimos la densidad con $\wp$ para no confundirla con
el momento $p$ de una partícula.

### Ejemplo: el campo escalar

El lagrangiano es

$$
\mathcal{L} = \frac{1}{2} (\partial_\mu \phi)(\partial^\mu \phi) - \frac{m^2}{2} \phi^2. \tag{69}
$$

La densidad de energía es $T^{00} = (\partial_0 \phi)^2 - \mathcal{L}$, es
decir,

$$
T^{00} = \frac{1}{2} (\partial_0 \phi)^2 + \frac{1}{2} (\nabla \phi)^2 + \frac{m^2}{2} \phi^2. \tag{70}
$$

La energía total es

$$
E = \int d^3 x \left[ \frac{1}{2} (\partial_0 \phi)^2 + \frac{1}{2} (\nabla \phi)^2 + \frac{m^2}{2} \phi^2 \right]. \tag{71}
$$

Los tres términos son positivos: cuesta energía que el campo cambie en el
tiempo, que cambie en el espacio y que sea distinto de cero. Escrita con $\pi =
\partial_0 \phi$, es el hamiltoniano:

$$
H = \frac{1}{2} \int d^3 x \left[ \pi^2 + (\nabla \phi)^2 + m^2 \phi^2 \right]. \tag{72}
$$

Es la integral de (25), como debe ser.

La densidad de momento es

$$
\wp^i = \pi \, \partial^i \phi, \tag{73}
$$

y el momento total es

$$
P^i = \int d^3 x \; \pi \, \partial^i \phi. \tag{74}
$$

Como $\partial^i = -\partial_i$, en forma vectorial aparece un signo menos:

$$
\vec P = -\int d^3 x \; \pi \, \nabla \phi. \tag{74'}
$$

El signo tiene sentido. Un pulso que avanza hacia la derecha es $\phi = f(x -
t)$, si no tiene masa. Entonces $\pi = -f'$ y $\partial_x \phi = f'$, así que
$P_x = \int d^3 x \, (f')^2$. El momento es positivo: apunta hacia donde va el
pulso.

### Ejemplo: la ecuación de Schrödinger

Con el lagrangiano (29), los términos con derivadas temporales se cancelan en
$T^{00}$ y queda

$$
E = \int d^3 x \left[ \frac{1}{2m} \nabla \psi^\ast \cdot \nabla \psi + V \psi^\ast \psi \right]. \tag{75}
$$

Integramos por partes el primer término y aparece una expresión conocida:

$$
H = \int d^3 x \; \psi^\ast \left\{ -\frac{1}{2m} \nabla^2 + V \right\} \psi. \tag{76}
$$

La energía del campo es el valor esperado del hamiltoniano de la mecánica
cuántica. Solo se conserva si $V$ no depende del tiempo. Si depende, trasladar
el tiempo deja de ser una simetría.

La densidad de momento es

$$
\wp^i = \frac{i}{2} \left[ \psi^\ast \partial^i \psi - (\partial^i \psi^\ast) \psi \right].
$$

Integramos por partes para juntar los dos términos, y usamos $\partial^i =
-\partial_i$:

$$
\vec P = \int d^3 x \; \psi^\ast (-i \nabla) \psi. \tag{77}
$$

Es el valor esperado del operador de momento, $-i \nabla$. Solo se conserva si
$V$ no depende de $\vec r$.

## El momento angular

Falta la cantidad asociada a las rotaciones. Tomamos una rotación alrededor del
eje $z$ con un ángulo infinitesimal $\epsilon$. El tiempo y la coordenada $z$ no
cambian, y las otras dos quedan

$$
\begin{aligned}
x^1 &\to x^1 \cos \epsilon - x^2 \sin \epsilon \simeq x^1 - \epsilon \, x^2, \\
x^2 &\to x^1 \sin \epsilon + x^2 \cos \epsilon \simeq x^2 + \epsilon \, x^1.
\end{aligned} \tag{78}
$$

Al comparar con (59) vemos que hay un solo parámetro, y que

$$
A^0 = 0, \qquad A^1 = -x^2, \qquad A^2 = x^1, \qquad A^3 = 0. \tag{79}
$$

También hay que saber cómo cambia el campo al rotar, porque eso determina $F$.
Un campo escalar no cambia, así que $F = 0$.

Solo necesitamos la densidad de la carga, $\mu = 0$. Como $A^0 = 0$, el último
término de (45) desaparece:

$$
\theta^0 = \pi \left[ x^1 \, \partial_2 \phi - x^2 \, \partial_1 \phi \right].
$$

De (73), $\pi \, \partial_i \phi = -\wp^i$. Entonces

$$
\theta^0 = -(x^1 \wp^2 - x^2 \wp^1).
$$

En el paréntesis está la componente $z$ de $\vec r \times \vec \wp$. Si una
cantidad se conserva, también se conserva con el signo cambiado. Definimos
entonces el momento angular sin el signo menos, y lo mismo vale para los otros
dos ejes:

$$
\boxed{\vec M = \int d^3 x \; \vec r \times \vec \wp.} \tag{80}
$$

Es la misma fórmula de una partícula, $\vec r \times \vec p$, sumada sobre todo
el campo.

Este es el **momento angular orbital**, que depende del origen que elijas. Es el
único que tiene un campo escalar, porque $F = 0$. Por eso decimos que el campo
escalar **no tiene espín**.

Otros campos sí cambian al rotar. Las componentes de un campo vectorial, por
ejemplo, se mezclan entre sí. En ese caso $F \neq 0$, y a (80) se le suma otra
parte: el **espín**. El espín sale entonces de la estructura interna del campo,
de cómo se transforman sus componentes.
