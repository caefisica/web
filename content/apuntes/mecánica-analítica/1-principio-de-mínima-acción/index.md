---
title: "El principio de mínima acción"
description:
  "La segunda ley de Newton en una dimensión, el lagrangiano, la acción y la
  ecuación de Euler-Lagrange, con la caída libre y el oscilador armónico."
lead:
  "La segunda ley de Newton en una dimensión, el lagrangiano, la acción y la
  ecuación de Euler-Lagrange, con la caída libre y el oscilador armónico."
date: 2026-12-22T08:10:00-05:00
draft: false
weight: 10
toc: true
types: ["física"]
source: landi-mc-01
---

El principio de mínima acción es quizá el más importante de la física, porque
todas las grandes teorías se pueden escribir a partir de él: la mecánica
clásica, la relatividad, el electromagnetismo, la mecánica cuántica y la teoría
cuántica de campos. Schrödinger partió de un principio de este tipo en el
artículo de 1926 donde presentó su ecuación, y Feynman reescribió toda la
mecánica cuántica con él.

Aquí lo estudias en el caso más simple: una partícula que se mueve en una
dimensión.

## Mecánica en una dimensión

Describes el movimiento de la partícula con su posición $x(t)$ en función del
tiempo. También necesitas su velocidad:

$$
v(t) = \frac{dx}{dt} = \dot{x}. \tag{1}
$$

Si en cada instante conoces dónde está la partícula, $x$, y hacia dónde va, $v$,
conoces todo sobre su movimiento. Eso es la cinemática.

La dinámica pide además una **ecuación de movimiento**, que es la segunda ley de
Newton:

$$
F = ma, \tag{2}
$$

donde $F$ es la fuerza sobre la partícula, $m$ su masa y $a$ su aceleración,

$$
a = \frac{dv}{dt} = \dot{v} = \ddot{x}. \tag{3}
$$

La fórmula se suele escribir así, pero el orden confunde: la fuerza causa la
aceleración, y no al revés. Se lee mejor de esta forma:

$$
a = \frac{F}{m}. \tag{4}
$$

Con el **momento lineal**

$$
p = mv, \tag{5}
$$

la segunda ley de Newton queda

$$
\boxed{\frac{dp}{dt} = m\frac{dv}{dt} = F.} \tag{6}
$$

Se llama ecuación de movimiento porque te dice cómo cambian $x(t)$ y $v(t)$ con
el tiempo.

Si sobre la partícula no actúa ninguna fuerza, $F = 0$ y

$$
m\frac{dv}{dt} = 0, \tag{7}
$$

de donde

$$
v(t) = v_0 = \text{constante}. \tag{8}
$$

Una **partícula libre** se mueve con velocidad constante. Esta es la ley de
inercia. Como $dx/dt = v_0$, la posición sigue un movimiento uniforme:

$$
x(t) = x_0 + v_0 t. \tag{9}
$$

El movimiento depende de dos constantes, $x_0$ y $v_0$, que salen de las
condiciones iniciales. Si das $x(0)$ y $v(0)$, la ley de Newton te dice dónde
estará la partícula en cualquier instante posterior.

### Ejemplo: fuerza constante

Cerca de la superficie de la Tierra, la fuerza de gravedad es casi constante. Si
$x$ es la altura,

$$
F = -mg, \tag{10}
$$

donde $g$ es una constante. ¿Por qué esta $m$ es la misma que aparece en la
ecuación (4)? No es nada obvio que deba serlo.

La ecuación (6) da

$$
m\dot{v} = -mg. \tag{11}
$$

Integras una vez para obtener la velocidad,

$$
v(t) = v_0 - gt, \tag{12}
$$

y otra vez para obtener la posición:

$$
x(t) = x_0 + v_0 t - \frac{gt^2}{2}. \tag{13}
$$

Si la partícula parte del reposo, $v_0 = 0$ y la posición es una parábola:

$$
x(t) = x_0 - \frac{gt^2}{2}. \tag{14}
$$

{{< svg src="caida.typ" alt="Gráfico de la posición contra el tiempo: media parábola que empieza horizontal en x₀ y baja cada vez más rápido hasta el eje t." caption="Caída desde el reposo. La pendiente es la velocidad: vale cero al inicio y crece en valor absoluto con el tiempo." >}}

### Ejemplo: oscilador armónico

Tienes un patito de goma flotando en la bañera. Si lo hundes un poco, el agua lo
empuja hacia arriba, y al soltarlo sube y baja. Cuando el empujón es suave, la
fuerza que lo devuelve a su sitio es proporcional al desplazamiento. Eso es un
**oscilador armónico**:

$$
F = -kx. \tag{15}
$$

La ley de Newton da $m\dot{v} = -kx$, es decir,

$$
\ddot{x} = -\omega^2 x, \tag{16}
$$

donde

$$
\omega^2 = k/m. \tag{17}
$$

La solución de la ecuación (16) es

$$
x(t) = A\cos(\omega t - \phi), \tag{18}
$$

y las condiciones iniciales fijan $A$ y $\phi$. También puedes desarrollar el
coseno y escribir

$$
x(t) = a\cos\omega t + b\sin\omega t, \tag{19}
$$

donde

$$
\begin{aligned}
a &= A\cos\phi, \\
b &= A\sin\phi.
\end{aligned} \tag{20}
$$

De las dos formas necesitas dos condiciones iniciales, como siempre.

### Fuerzas conservativas

Una fuerza es **conservativa** si se puede escribir como

$$
F = -\frac{\partial U}{\partial x}. \tag{21}
$$

La función $U$ es la **energía potencial**, o simplemente el potencial. Para la
gravedad,

$$
U = mgx, \tag{22}
$$

y para la fuerza armónica,

$$
U = \frac{1}{2}kx^2. \tag{23}
$$

La fricción es un ejemplo de fuerza no conservativa. Este tipo de fuerzas suele
venir de la interacción con otro cuerpo, y hay que añadirlas a mano a la teoría.
Eso deja menos espacio para explorar las simetrías del sistema, que son lo que
más interesa en este curso. Por eso casi todas las fuerzas que verás son
conservativas.

Con las ecuaciones (6) y (21), la ley de Newton queda

$$
\boxed{m\frac{dv}{dt} = -\frac{\partial U}{\partial x}.} \tag{24}
$$

Es la misma $F = ma$, escrita de otra manera.

## Lagrangiano y acción

Ahora cambia por completo la forma de plantear la mecánica. El primer objeto
nuevo es el **lagrangiano**:

$$
\boxed{\mathcal{L} = \frac{1}{2}mv^2 - U(x).} \tag{25}
$$

Es la energía cinética **menos** la energía potencial. Como verás pronto, el
lagrangiano especifica por completo el sistema. Es una función de $x$ y de $v =
\dot{x}$, justo lo que hace falta para describir la partícula. En general,

$$
\mathcal{L} = \mathcal{L}(x, \dot{x}) = \mathcal{L}(x, v). \tag{26}
$$

El segundo objeto es la **acción**. Toma un camino $x(t)$ que la partícula
podría seguir entre los instantes $t_1$ y $t_2$, e integra el lagrangiano a lo
largo de él:

$$
\boxed{S[x(t)] = \int_{t_1}^{t_2} \mathcal{L}(x, v)\, dt.} \tag{27}
$$

El resultado es un número. Una función $f(x)$ depende de un número $x$. La
acción depende de una función completa, $x(t)$, y por eso se llama
**funcional**. Los corchetes de $S[x(t)]$ te lo recuerdan.

## El principio

Considera ahora varios caminos que empiezan en el mismo punto y terminan en el
mismo punto, en los mismos instantes:

$$
\begin{aligned}
x(t_1) &= x_1, \\
x(t_2) &= x_2.
\end{aligned} \tag{28}
$$

{{< svg src="caminos.typ" alt="Gráfico de x contra t con cinco curvas que van del punto (t₁, x₁) al punto (t₂, x₂). Una está resaltada." caption="Varios caminos con los mismos extremos. Cada uno tiene su valor de S. La partícula sigue solo uno, el resaltado." >}}

El **principio de mínima acción** dice lo siguiente:

> De todos los caminos $x(t)$ con $x(t_1) = x_1$ y $x(t_2) = x_2$, el que cumple
> la ley de Newton es el que minimiza la acción.

Podrías calcular $S$ para muchos caminos, y el verdadero sería el de menor
valor.

El nombre exagera un poco. Lo que la demostración pide es que la acción no
cambie, a primer orden, cuando deformas un poco el camino. Eso ocurre en un
mínimo, pero también en otros puntos estacionarios. Para intervalos de tiempo
cortos sí es un mínimo.

Antes de demostrarlo hace falta un repaso de matemáticas.

## Series de Taylor, máximos y mínimos

Sea $f(x)$ una función cualquiera, como $\sin x$ o $e^x$. Su serie de Taylor es

$$
f(x + \Delta x) = f(x) + f'(x)\Delta x + \frac{f''(x)}{2}\Delta x^2 + \frac{f'''(x)}{3!}\Delta x^3 + \cdots \tag{29}
$$

Quizá la conoces escrita de otra forma:

$$
f(x) = f(x_0) + f'(x_0)(x - x_0) + \frac{f''(x_0)}{2}(x - x_0)^2 + \cdots \tag{30}
$$

Las dos son la misma. Pon $x = x_0 + \Delta x$ en la ecuación (30) y obtienes la
(29).

Para demostrar la ecuación (29), supón que $f(x + \Delta x)$ se puede escribir
como una serie de potencias de $\Delta x$:

$$
f(x + \Delta x) = a_0(x) + a_1(x)\Delta x + a_2(x)\Delta x^2 + \cdots \tag{31}
$$

Hay que hallar las funciones $a_i(x)$. Con $\Delta x = 0$ sale $a_0(x) = f(x)$.
Para hallar $a_1$, deriva respecto de $\Delta x$ con $x$ constante:

$$
f'(x + \Delta x) = a_1(x) + 2a_2(x)\Delta x + \cdots
$$

Otra vez con $\Delta x = 0$ sale $a_1(x) = f'(x)$. Si derivas de nuevo obtienes
$a_2$, y así con todos los demás.

Para una función de dos variables, $f(x, y)$, el desarrollo es muy parecido. Los
términos lineales son

$$
f(x + \Delta x, y + \Delta y) \simeq f(x, y) + \frac{\partial f}{\partial x}\Delta x + \frac{\partial f}{\partial y}\Delta y, \tag{32}
$$

y los de segundo orden ya combinan $\Delta x$ con $\Delta y$:

$$
\frac{1}{2}\left\{\frac{\partial^2 f}{\partial x^2}\Delta x^2 + 2\frac{\partial^2 f}{\partial x \partial y}\Delta x \Delta y + \frac{\partial^2 f}{\partial y^2}\Delta y^2\right\}. \tag{33}
$$

Casi siempre te bastará con los términos lineales.

### Qué es un extremo

La serie de Taylor explica qué son un máximo y un mínimo. Un punto $x^\ast$ es
un mínimo de $f(x)$ si en todos los puntos cercanos la función vale más.

{{< svg src="minimo.typ" alt="Una curva f(x) con un mínimo en x*. Un segmento horizontal toca la curva en ese punto." caption="En el mínimo x* la recta tangente es horizontal." >}}

Usa la ecuación (29) con $x = x^\ast$:

$$
f(x^\ast + \Delta x) = f(x^\ast) + f'(x^\ast)\Delta x + \frac{f''(x^\ast)}{2}\Delta x^2 + \cdots \tag{34}
$$

Piensa en $\Delta x$ como un cambio muy pequeño, de cualquier signo. Si
$f'(x^\ast)$ no fuera cero, podrías elegir el signo de $\Delta x$ para que
$f(x^\ast + \Delta x) < f(x^\ast)$, y entonces $x^\ast$ no sería un mínimo. Por
tanto, en un mínimo

$$
f'(x^\ast) = 0. \tag{35}
$$

El mismo razonamiento vale para un máximo. Lo que los distingue es la segunda
derivada. Con $f'(x^\ast) = 0$, la ecuación (34) queda

$$
f(x^\ast + \Delta x) \simeq f(x^\ast) + \frac{f''(x^\ast)}{2}\Delta x^2. \tag{36}
$$

Como $\Delta x^2 > 0$, si $f''(x^\ast) > 0$ la función crece hacia los dos lados
y el punto es un mínimo. Si $f''(x^\ast) < 0$, es un máximo.

Más adelante los objetos serán más complicados, y no importará si se trata de un
máximo o de un mínimo. Solo buscarás un **extremo**. Define el cambio de la
función como

$$
\Delta f = f(x + \Delta x) - f(x). \tag{37}
$$

A primer orden en $\Delta x$,

$$
\Delta f \approx f'(x)\Delta x. \tag{38}
$$

Una perturbación $\Delta x$ causa una respuesta $\Delta f$. En un extremo, la
perturbación no cambia $f$ a primer orden. Esta idea es más general que la
derivada: **un extremo es un punto insensible a los cambios pequeños**. Con ella
se demuestra el principio de mínima acción.

## Primera demostración

La acción es

$$
S[x(t)] = \int_{t_1}^{t_2} \left[\frac{1}{2}mv^2 - U(x)\right] dt. \tag{39}
$$

Compara dos caminos, $x(t)$ y $x(t) + \eta(t)$, donde $\eta(t)$ es una variación
muy pequeña. Los dos empiezan y terminan en los mismos puntos, así que

$$
\eta(t_1) = \eta(t_2) = 0. \tag{40}
$$

{{< svg src="variacion.typ" alt="Dos curvas cercanas que comparten los extremos en t₁ y t₂. La separación vertical entre ellas es η(t)." caption="El camino original y el variado. La separación η(t) se anula en los dos extremos." >}}

La acción del camino modificado es

$$
S[x(t) + \eta(t)] = \int_{t_1}^{t_2} \left[\frac{1}{2}m(v + \dot{\eta})^2 - U(x + \eta)\right] dt. \tag{41}
$$

Como $\eta$ es muy pequeña, usa la serie de Taylor de la ecuación (29):

$$
U(x + \eta) \simeq U(x) + U'(x)\eta, \tag{42}
$$

y

$$
(v + \dot{\eta})^2 = v^2 + 2v\dot{\eta} + \dot{\eta}^2 \approx v^2 + 2v\dot{\eta}, \tag{43}
$$

porque $\dot{\eta}^2$ es de segundo orden. Entonces

$$
S[x(t) + \eta(t)] \approx \int_{t_1}^{t_2} \left\{\frac{1}{2}mv^2 - U(x) + mv\dot{\eta} - U'(x)\eta\right\} dt.
$$

La variación de la acción es

$$
\begin{aligned}
\delta S &= S[x(t) + \eta(t)] - S[x(t)] \\
&= \int_{t_1}^{t_2} \left\{mv\dot{\eta} - U'(x)\eta\right\} dt.
\end{aligned} \tag{44}
$$

Buscas algo con la forma de la ecuación (38), donde $\eta$ hace de $\Delta x$ y
$\delta S$ hace de $\Delta f$. El segundo término ya es algo multiplicado por
$\eta$. El primero no, porque depende de $\dot{\eta}$.

Para arreglarlo, integra por partes. La regla del producto dice que

$$
\frac{d}{dt}(v\eta) = \frac{dv}{dt}\eta + v\frac{d\eta}{dt},
$$

así que

$$
m\int_{t_1}^{t_2} v\frac{d\eta}{dt}\, dt = m\int_{t_1}^{t_2} \left\{\frac{d}{dt}(v\eta) - \frac{dv}{dt}\eta\right\} dt.
$$

La primera integral es inmediata:

$$
\int_{t_1}^{t_2} \frac{d}{dt}(v\eta)\, dt = v(t_2)\eta(t_2) - v(t_1)\eta(t_1) = 0.
$$

Vale cero por la ecuación (40), porque $\eta$ se anula en los extremos. Queda

$$
m\int_{t_1}^{t_2} v\frac{d\eta}{dt}\, dt = -m\int_{t_1}^{t_2} \frac{dv}{dt}\eta\, dt. \tag{45}
$$

Integrar por partes pasa la derivada de un factor al otro y cambia el signo. Los
términos de los extremos desaparecen siempre que los extremos estén fijos.

Pon la ecuación (45) en la (44):

$$
\delta S = -\int_{t_1}^{t_2} \left\{m\frac{dv}{dt} + U'(x)\right\}\eta(t)\, dt. \tag{46}
$$

Ahora sí tienes una respuesta proporcional al estímulo, como en la ecuación
(38). El principio de mínima acción pide que la respuesta sea cero:

$$
\boxed{\delta S = 0.} \tag{47}
$$

Como debe cumplirse para **cualquier** $\eta(t)$, la única posibilidad es que la
llave sea cero en todo instante:

$$
m\frac{dv}{dt} + U'(x) = 0. \tag{48}
$$

Como $F = -U'(x)$, esta es la ley de Newton. El camino que hace extrema la
acción es el que obedece la segunda ley.

## Segunda demostración

Estas matemáticas no son muy intuitivas la primera vez, así que conviene repetir
la cuenta de otra forma. Ahora el lagrangiano es una función $\mathcal{L}(x,
\dot{x})$ cualquiera. Pronto aparecerán lagrangianos que no son
$\frac{1}{2}mv^2 - U$, y el resultado servirá también para ellos.

Los pasos son los mismos:

$$
\begin{aligned}
\delta S &= S[x(t) + \eta(t)] - S[x(t)] \\
&= \int_{t_1}^{t_2} \mathcal{L}(x + \eta, \dot{x} + \dot{\eta})\, dt - \int_{t_1}^{t_2} \mathcal{L}(x, \dot{x})\, dt.
\end{aligned} \tag{49}
$$

Desarrolla $\mathcal{L}$ en serie de Taylor como función de dos variables
independientes, $x$ y $\dot{x}$, con la ecuación (32):

$$
\mathcal{L}(x + \eta, \dot{x} + \dot{\eta}) \simeq \mathcal{L}(x, \dot{x}) + \frac{\partial \mathcal{L}}{\partial x}\eta + \frac{\partial \mathcal{L}}{\partial \dot{x}}\dot{\eta}. \tag{50}
$$

La derivada $\partial \mathcal{L}/\partial \dot{x}$ no tiene ningún misterio:
como $\dot{x} = v$, es la derivada respecto de la velocidad. Entonces

$$
\delta S = \int_{t_1}^{t_2} \left\{\frac{\partial \mathcal{L}}{\partial x}\eta + \frac{\partial \mathcal{L}}{\partial \dot{x}}\dot{\eta}\right\} dt. \tag{51}
$$

Integra por partes el término con $\dot{\eta}$:

$$
\int_{t_1}^{t_2} \frac{\partial \mathcal{L}}{\partial \dot{x}} \frac{d\eta}{dt}\, dt = -\int_{t_1}^{t_2} \frac{d}{dt}\left(\frac{\partial \mathcal{L}}{\partial \dot{x}}\right)\eta\, dt. \tag{52}
$$

Queda

$$
\delta S = \int_{t_1}^{t_2} \left\{\frac{\partial \mathcal{L}}{\partial x} - \frac{d}{dt}\left(\frac{\partial \mathcal{L}}{\partial \dot{x}}\right)\right\}\eta(t)\, dt. \tag{53}
$$

Con $\delta S = 0$ para cualquier $\eta(t)$ obtienes la **ecuación de
Euler-Lagrange**:

$$
\boxed{\frac{\partial \mathcal{L}}{\partial x} - \frac{d}{dt}\left(\frac{\partial \mathcal{L}}{\partial \dot{x}}\right) = 0.} \tag{54}
$$

Vale para cualquier lagrangiano que dependa solo de $x$ y de $\dot{x}$.

Para recuperar la ley de Newton, usa $\mathcal{L} = \frac{1}{2}m\dot{x}^2 -
U(x)$:

$$
\begin{aligned}
\frac{\partial \mathcal{L}}{\partial x} &= -U'(x) = F, \\
\frac{\partial \mathcal{L}}{\partial \dot{x}} &= m\dot{x} = mv, \\
\frac{d}{dt}\left(\frac{\partial \mathcal{L}}{\partial \dot{x}}\right) &= m\frac{dv}{dt}.
\end{aligned}
$$

La ecuación (54) da $F - m\,dv/dt = 0$, que es la ley de Newton.

### La derivada funcional

La serie de Taylor $f(x + \Delta x) = f(x) + f'(x)\Delta x + \cdots$ tiene una
versión para funcionales:

$$
S[x(t) + \eta(t)] = S[x(t)] + \int_{t_1}^{t_2} \frac{\delta S}{\delta x(t)}\eta(t)\, dt + \cdots \tag{55}
$$

El objeto $\delta S/\delta x(t)$ se llama **derivada funcional**. No es una
derivada común, porque $S$ depende de una función completa, pero cumple el mismo
papel. Si comparas con la ecuación (53), ya sabes cuánto vale:

$$
\boxed{\frac{\delta S}{\delta x(t)} = \frac{\partial \mathcal{L}}{\partial x} - \frac{d}{dt}\left(\frac{\partial \mathcal{L}}{\partial \dot{x}}\right).} \tag{56}
$$

## El oscilador armónico con el lagrangiano

La energía potencial de un oscilador armónico es

$$
U(x) = \frac{1}{2}kx^2, \tag{57}
$$

donde $k$ es la constante del resorte. La fuerza sigue la **ley de Hooke**:

$$
F = -\frac{\partial U}{\partial x} = -kx. \tag{58}
$$

Con

$$
\omega^2 = \frac{k}{m}, \tag{59}
$$

la ecuación de Newton queda

$$
\ddot{x} = -\omega^2 x. \tag{60}
$$

Ahora hazlo con el lagrangiano:

$$
\mathcal{L} = \frac{1}{2}m\dot{x}^2 - \frac{1}{2}kx^2. \tag{61}
$$

La ecuación de Euler-Lagrange se escribe también así:

$$
\frac{d}{dt}\left(\frac{\partial \mathcal{L}}{\partial \dot{x}}\right) = \frac{\partial \mathcal{L}}{\partial x}. \tag{62}
$$

Las derivadas son

$$
\frac{\partial \mathcal{L}}{\partial x} = -kx, \qquad \frac{\partial \mathcal{L}}{\partial \dot{x}} = m\dot{x}, \qquad \frac{d}{dt}\left(\frac{\partial \mathcal{L}}{\partial \dot{x}}\right) = m\ddot{x},
$$

y la ecuación (62) da $m\ddot{x} = -kx$, igual que la ecuación (60).

### Lo que el lagrangiano dice sin resolver nada

El lagrangiano contiene la ley de Newton, y además muestra las simetrías del
sistema. Toma dos lagrangianos tales que

$$
\mathcal{L}' = \alpha\mathcal{L}, \tag{63}
$$

donde $\alpha$ es una constante distinta de cero. En la ecuación (62) para
$\mathcal{L}'$, la constante $\alpha$ aparece en los dos lados y se cancela. Los
dos tienen las mismas ecuaciones de movimiento:

> Dos lagrangianos que solo se diferencian en una constante multiplicativa son
> físicamente equivalentes.

Aplícalo al oscilador. Con $k = m\omega^2$,

$$
\mathcal{L} = \frac{1}{2}m\left(\dot{x}^2 - \omega^2 x^2\right). \tag{64}
$$

El factor $\frac{1}{2}m$ no afecta al movimiento. Sin escribir las ecuaciones de
movimiento ya sabes que $m$ y $k$ solo pueden aparecer en el cociente
$\omega^2 = k/m$.

El oscilador tiene otra propiedad peculiar. Si cambias la escala de $x$,

$$
x \to \lambda x,
$$

con $\lambda$ constante, la ecuación (64) solo gana una constante:

$$
\mathcal{L} = \frac{1}{2}m\lambda^2\left(\dot{x}^2 - \omega^2 x^2\right). \tag{65}
$$

La física no cambia. Si estiras el resorte el doble, la amplitud se duplica y la
frecuencia sigue igual.

En un resorte real esto solo vale para desplazamientos pequeños. Si lo estiras
demasiado, se deforma. Un potencial más realista no tiene esta propiedad.

## La mecánica cuántica de Feynman

A cada camino $x(t)$ le corresponde una acción $S[x(t)]$, pero solo observas
uno, el que obedece la ley de Newton. Llámalo $x_c$, con $c$ de clásico.

A finales de la década de 1940, Richard Feynman planteó la mecánica cuántica a
partir de la acción. Su resultado es

$$
\boxed{\langle x_2, t_2 \mid x_1, t_1 \rangle = \sum_{\text{caminos}} e^{iS/\hbar},} \tag{66}
$$

donde $\hbar$ es la constante de Planck dividida entre $2\pi$, y falta un factor
de normalización.

La cantidad $\langle \alpha \mid \beta \rangle$ es una **amplitud de
probabilidad**: un número complejo cuyo módulo al cuadrado da una probabilidad,
igual que $|\psi|^2$ con la función de onda. En la ecuación (66) es la amplitud
de encontrar la partícula en $x_2$ en el instante $t_2$, si estaba en $x_1$ en
el instante $t_1$.

Para calcularla debes considerar **todos** los caminos que unen los dos puntos,
que son infinitos, y sumar $e^{iS/\hbar}$ para cada uno. Son los mismos caminos
de la figura de arriba, solo que ahora todos cuentan.

La constante $\hbar$ dice qué significa «pequeño». En un sistema macroscópico,
$S \gg \hbar$. Entonces la fase $S/\hbar$ cambia muchísimo de un camino al
siguiente y las contribuciones se cancelan entre sí: hay interferencia
destructiva. La excepción son los caminos cercanos a $x_c$. Ahí $\delta S = 0$,
la fase casi no cambia y las contribuciones se suman.

Por eso un sistema clásico sigue el camino $x_c(t)$. Cuando la acción es
comparable con $\hbar$, otros caminos también contribuyen, y de ahí salen los
fenómenos ondulatorios, como la difracción de electrones.
