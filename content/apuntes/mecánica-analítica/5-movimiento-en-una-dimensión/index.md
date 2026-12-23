---
title: "Movimiento en una dimensión"
description:
  "Los puntos de retorno, el periodo de una oscilación, el péndulo exacto, la
  integración numérica, la velocidad de escape y los cohetes por etapas."
lead:
  "Los puntos de retorno, el periodo de una oscilación, el péndulo exacto, la
  integración numérica, la velocidad de escape y los cohetes por etapas."
date: 2026-12-22T08:50:00-05:00
draft: false
weight: 50
toc: true
types: ["física"]
source: landi-mc-05
---

En este capítulo estudias el movimiento que se describe con una sola coordenada
$x$. A eso se le llama movimiento en una dimensión, pero $x$ no tiene que ser
una coordenada cartesiana. El péndulo se mueve en un plano y le basta un ángulo.

## La energía resuelve el problema

Toma el lagrangiano general

$$
\mathcal{L} = \frac{1}{2} m \dot{x}^2 - U(x). \tag{1}
$$

Con algunas coordenadas generalizadas $m$ puede depender de $x$. Aquí la supones
constante. La ecuación de movimiento es la ley de Newton:

$$
m \ddot{x} = F = -\frac{\partial U}{\partial x}. \tag{2}
$$

Solo tiene solución exacta en unos pocos casos. En los demás se resuelve con
métodos numéricos, que para sistemas tan simples dan la respuesta casi al
instante.

En una dimensión hay un camino más corto. La energía se conserva:

$$
\boxed{E = \frac{1}{2} m v^2 + U(x).} \tag{3}
$$

Las condiciones iniciales $x(0)$ y $v(0)$ fijan el valor de $E$, y ese valor ya
no cambia. Despeja la velocidad, para un tramo en el que la partícula avanza
hacia $x$ crecientes:

$$
v = \frac{dx}{dt} = \sqrt{\frac{2}{m} (E - U)}.
$$

Separa las variables e integra desde $t = 0$:

$$
\boxed{\int_{x_0}^{x} \frac{dx'}{\sqrt{\frac{2}{m} [E - U(x')]}} = t.} \tag{4}
$$

Esta es una solución formal. Si puedes calcular la integral, obtienes $t$ en
función de $x$, y luego la inviertes para hallar $x(t)$. Las condiciones
iniciales son ahora $x_0$ y $E$ en lugar de $x_0$ y $v_0$. Es una ventaja,
porque muchas veces es más fácil conocer la energía que la velocidad.

### Los puntos de retorno

La energía cinética nunca es negativa. Por la ecuación (3), eso exige

$$
U(x) \leq E. \tag{5}
$$

Dibuja entonces $E$ como una recta horizontal sobre la gráfica de $U(x)$. El
movimiento solo ocurre donde la curva queda por debajo de la recta.

{{< svg
  src="potencial.typ"
  alt="Gráfica de U contra x con un pozo y un segundo máximo más bajo. La recta horizontal E corta la curva en A y B, a los lados del pozo, y en C, a la derecha del segundo máximo."
  caption="Con esta energía la partícula se mueve entre A y B, o a la derecha de C." >}}

En la figura hay dos posibilidades: el intervalo $[A, B]$ o el intervalo $[C,
\infty)$. Los puntos $A$, $B$ y $C$ cumplen

$$
U(x^\ast) = E, \tag{6}
$$

así que en ellos la velocidad es cero. Se llaman **puntos de retorno**: la
partícula se detiene y empieza a moverse en sentido contrario.

Si el movimiento está entre dos puntos de retorno, la región es finita y la
partícula oscila de uno a otro. Si no, se va al infinito. Una partícula que
parte a la derecha de $C$ y va hacia la izquierda llega a $C$, se detiene y
regresa para no volver.

### El periodo

La ecuación (4) da también el **periodo** de la oscilación, que es el tiempo de
ir de $x_1^\ast$ a $x_2^\ast$ y volver. La ida y la vuelta duran lo mismo:

$$
\boxed{T(E) = 2 \int_{x_1^\ast}^{x_2^\ast} \frac{dx}{\sqrt{\frac{2}{m} [E - U(x)]}}.} \tag{7}
$$

A veces conviene partir la integral en varios tramos, por ejemplo cuando un
cambio de variable no es uno a uno en todo el intervalo.

## El oscilador armónico

El potencial del **oscilador armónico** es

$$
U(x) = \frac{1}{2} k x^2, \tag{8}
$$

y la ley de Newton da $m \ddot{x} = -k x$, es decir,

$$
\ddot{x} = -\omega^2 x, \qquad \omega^2 = \frac{k}{m}. \tag{9}
$$

Tanto $\cos(\omega t)$ como $\sin(\omega t)$ la resuelven. La solución general
es una combinación lineal:

$$
x(t) = a \cos(\omega t) + b \sin(\omega t). \tag{10}
$$

Las condiciones iniciales fijan $a$ y $b$. También puedes escribirla así:

$$
x(t) = A \cos(\omega t - \phi). \tag{10'}
$$

Las dos formas dicen lo mismo. Si expandes el coseno y comparas, encuentras

$$
a = A \cos\phi, \qquad b = A \sin\phi.
$$

La energía es

$$
E = \frac{1}{2} m v^2 + \frac{1}{2} k x^2. \tag{11}
$$

Reemplaza (10') y su derivada $v = -A \omega \sin(\omega t - \phi)$. Como $k = m
\omega^2$, los dos términos llevan el mismo factor y $\sin^2 + \cos^2 = 1$:

$$
E = \frac{1}{2} m \omega^2 A^2 = \frac{1}{2} k A^2. \tag{12}
$$

La constante $A$ es la **amplitud**, o sea, hasta dónde llega $x$. Los puntos de
retorno son justamente $\pm A$. El periodo se lee en la ecuación (10):

$$
T = \frac{2\pi}{\omega}. \tag{13}
$$

No depende de la energía. Eso es muy particular del oscilador armónico.

### El mismo periodo con la integral

Comprueba que la ecuación (7) da lo mismo. Los puntos de retorno son $\pm
x^\ast$, con $E = \frac{1}{2} k (x^\ast)^2$. Por simetría basta integrar de $0$
a $x^\ast$ y duplicar:

$$
T = 4 \int_0^{x^\ast} \frac{dx}{\sqrt{\frac{2}{m} \left[ \frac{1}{2} k (x^\ast)^2 - \frac{1}{2} k x^2 \right]}} = \frac{4}{\omega} \int_0^{x^\ast} \frac{dx}{\sqrt{(x^\ast)^2 - x^2}}.
$$

Con el cambio $y = x / x^\ast$ queda

$$
T = \frac{4}{\omega} \int_0^1 \frac{dy}{\sqrt{1 - y^2}}.
$$

La primitiva es el arcoseno:

$$
\int \frac{dy}{\sqrt{1 - y^2}} = \arcsin(y). \tag{14}
$$

Para verlo, deriva la identidad $\arcsin(\sin x) = x$ con la regla de la cadena:

$$
\arcsin'(\sin x) \cos x = 1 \quad \Rightarrow \quad \arcsin'(\sin x) = \frac{1}{\sqrt{1 - \sin^2 x}},
$$

y llama $y$ a $\sin x$. Entonces

$$
T = \frac{4}{\omega} \left[ \frac{\pi}{2} - 0 \right] = \frac{2\pi}{\omega},
$$

como debía ser.

## El péndulo

El lagrangiano del péndulo es

$$
\mathcal{L} = \frac{1}{2} m \ell^2 \dot{\theta}^2 + m g \ell \cos\theta. \tag{15}
$$

Tiene la forma de la ecuación (1), con $m \ell^2$ en el lugar de $m$. La energía
es

$$
E = \frac{1}{2} m \ell^2 \dot{\theta}^2 - m g \ell \cos\theta, \tag{16}
$$

y los puntos de retorno son $\pm \theta^\ast$, con

$$
E = -m g \ell \cos\theta^\ast. \tag{17}
$$

Hay dos regímenes. Si $|E| < m g \ell$, el péndulo sube, se detiene y baja: el
ángulo oscila. Si $E > m g \ell$, no hay ningún $\theta^\ast$ real que cumpla
(17). El péndulo da vueltas completas y $\theta$ crece sin límite.

{{< svg
  src="pendulo.typ"
  alt="Gráfica de U contra theta, una curva periódica con máximos en menos pi y pi. Una recta de energía baja va de menos theta asterisco a theta asterisco dentro del pozo central. Otra recta, con E mayor que m g l, pasa por encima de los máximos."
  caption="Con poca energía el péndulo oscila entre dos ángulos. Con más de mgℓ da vueltas completas." >}}

### El periodo exacto

Usa la ecuación (7) en el intervalo $[0, \theta^\ast]$ y define $\omega^2 = g /
\ell$:

$$
T = \frac{4}{\omega \sqrt{2}} \int_0^{\theta^\ast} \frac{d\theta}{\sqrt{\cos\theta - \cos\theta^\ast}}. \tag{18}
$$

Esta integral no se puede expresar con funciones elementales. Puedes calcularla
con un método numérico o llevarla a una función especial. Lo segundo no siempre
se puede, pero cuando se puede vale la pena. Aquí sale una integral elíptica.

Parte de $\cos\theta = 1 - 2 \sin^2(\theta/2)$. Entonces

$$
\cos\theta - \cos\theta^\ast = 2 \sin^2\frac{\theta^\ast}{2} \left[ 1 - \frac{\sin^2(\theta/2)}{\sin^2(\theta^\ast/2)} \right].
$$

El corchete sugiere el cambio de variable

$$
\sin y = \frac{\sin(\theta/2)}{\sin(\theta^\ast/2)},
$$

que lleva $\theta = 0$ a $y = 0$ y $\theta = \theta^\ast$ a $y = \pi/2$. La raíz
de (18) pasa a ser $\sqrt{2} \, \sin(\theta^\ast/2) \cos y$. Para el
diferencial, deriva el cambio de variable:

$$
\cos y \, dy = \frac{1}{2} \frac{\cos(\theta/2)}{\sin(\theta^\ast/2)} \, d\theta.
$$

Define

$$
\lambda = \sin^2(\theta^\ast/2), \tag{19}
$$

de modo que $\cos(\theta/2) = \sqrt{1 - \lambda \sin^2 y}$, y despeja:

$$
\frac{d\theta}{\sin(\theta^\ast/2)} = \frac{2 \cos y \, dy}{\sqrt{1 - \lambda \sin^2 y}}.
$$

El factor $\cos y$ se cancela con el de la raíz y queda

$$
\boxed{T = \frac{4}{\omega} \int_0^{\pi/2} \frac{dy}{\sqrt{1 - \lambda \sin^2 y}}.} \tag{20}
$$

Esta es la **integral elíptica completa de primera especie**:

$$
K(\lambda) = \int_0^{\pi/2} \frac{dy}{\sqrt{1 - \lambda \sin^2 y}}. \tag{21}
$$

Está en cualquier biblioteca numérica. Ten cuidado con una cosa: algunas
bibliotecas reciben $\lambda$ y otras reciben $k = \sqrt{\lambda}$, con $k^2
\sin^2 y$ dentro de la raíz. Revisa cuál usa la tuya.

El periodo es, entonces,

$$
\boxed{T = \frac{4}{\omega} K\!\left( \sin^2\frac{\theta^\ast}{2} \right).} \tag{22}
$$

Con la ecuación (17) lo puedes escribir en función de la energía:

$$
\sin^2\frac{\theta^\ast}{2} = \frac{1}{2} \left( 1 + \frac{E}{m g \ell} \right). \tag{23}
$$

{{< svg
  src="periodo-pendulo.typ"
  alt="Gráfica del periodo T contra la amplitud theta asterisco. La curva empieza en dos pi sobre omega, sube despacio y diverge en pi."
  caption="El periodo del péndulo crece con la amplitud y diverge en π." >}}

Para amplitudes pequeñas $T$ vale $2\pi/\omega$, igual que en el oscilador
armónico. Esa es la aproximación de ángulos pequeños. En $\theta^\ast = \pi$ el
periodo diverge: el péndulo queda parado de cabeza y no baja.

La tabla muestra cuánto más largo es el periodo exacto que $2\pi/\omega$.

| $\theta^\ast$ | Diferencia |
| ------------- | ---------- |
| 15°           | 0,43 %     |
| 30°           | 1,74 %     |
| 45°           | 4,00 %     |

## Potenciales que son potencias de la distancia

Mira ahora toda una familia de potenciales:

$$
U(x) = \frac{k}{n!} |x|^n.
$$

Para $n = 1$ es una V, para $n = 2$ es la parábola del oscilador y para $n = 3$
el fondo es más plano y las paredes más empinadas. Los puntos de retorno son
$\pm x^\ast$, con

$$
E = \frac{k}{n!} |x^\ast|^n. \tag{24}
$$

Otra vez basta el intervalo $[0, x^\ast]$. La ecuación (7) da

$$
T = 4 \sqrt{\frac{m \, n!}{2 k}} \int_0^{x^\ast} \frac{dx}{\sqrt{(x^\ast)^n - x^n}}.
$$

Con $y = x / x^\ast$ sale fuera toda la dependencia de $x^\ast$:

$$
T = 2 \sqrt{\frac{2 m \, n!}{k}} \, (x^\ast)^{1 - n/2} \int_0^1 \frac{dy}{\sqrt{1 - y^n}}.
$$

Usa (24) para escribir $x^\ast$ en función de la energía:

$$
T = 2 \sqrt{2m} \left( \frac{n!}{k} \right)^{1/n} E^{\frac{1}{n} - \frac{1}{2}} \int_0^1 \frac{dy}{\sqrt{1 - y^n}}.
$$

La integral que queda es un número que solo depende de $n$:

$$
\int_0^1 \frac{dy}{\sqrt{1 - y^n}} = \sqrt{\pi} \, \frac{\Gamma\left(1 + \frac{1}{n}\right)}{\Gamma\left(\frac{1}{2} + \frac{1}{n}\right)}. \tag{25}
$$

Aquí aparece la **función gamma**,

$$
\Gamma(z) = \int_0^\infty t^{z-1} e^{-t} \, dt, \tag{26}
$$

que generaliza el factorial, $n! = \Gamma(n + 1)$, a números que no son enteros.
El periodo es

$$
\boxed{T(E) = 2 \sqrt{2 \pi m} \left( \frac{n!}{k} \right)^{1/n} \frac{\Gamma\left(1 + \frac{1}{n}\right)}{\Gamma\left(\frac{1}{2} + \frac{1}{n}\right)} \, E^{\frac{1}{n} - \frac{1}{2}}.} \tag{27}
$$

Compruébalo con $n = 2$. Como $\Gamma(3/2) = \sqrt{\pi}/2$ y $\Gamma(1) = 1$, se
recupera $T = 2\pi \sqrt{m/k}$.

{{< svg
  src="potencias.typ"
  alt="Dos gráficas. A la izquierda, U contra x para n igual a 1, 2 y 3: una V, una parábola y una curva más plana en el fondo. A la derecha, T contra E: para n igual a 1 el periodo crece desde cero, para n igual a 2 es constante y para n igual a 3 decrece y diverge en cero."
  caption="El exponente del potencial decide cómo cambia el periodo con la energía." >}}

Para $n = 1$ el periodo crece como $\sqrt{E}$ y tiende a cero cuando $E \to 0$.
Para $n = 3$ va como $E^{-1/6}$ y tiende a infinito. Lo mismo pasa con cualquier
$n \geq 3$: cerca de $x = 0$ el potencial es tan plano que casi no hay fuerza
que devuelva a la partícula.

## Integración numérica

Antes podías decir que un problema de mecánica no se estudiaba porque no tenía
solución exacta. Hoy una computadora lo resuelve en microsegundos. Una buena
costumbre es resolverlo primero con un método numérico, para saber qué esperar
antes de intentar la solución analítica.

La ecuación de movimiento es de segundo orden en el tiempo y los métodos
numéricos trabajan con ecuaciones de primer orden. Siempre puedes convertir una
en dos:

$$
\boxed{\begin{aligned}
\dot{q} &= v, \\
m \dot{v} &= F(q).
\end{aligned}} \tag{28}
$$

Luego se avanza el tiempo en pasos $\Delta t$ que tú eliges. Lo más directo es
usar la definición de derivada:

$$
\dot{q}(t) \simeq \frac{q(t + \Delta t) - q(t)}{\Delta t}. \tag{29}
$$

Si haces lo mismo con $v$, obtienes el **método de Euler**:

$$
\begin{aligned}
q(t + \Delta t) &= q(t) + v(t) \, \Delta t, \\
v(t + \Delta t) &= v(t) + \frac{F(q(t))}{m} \, \Delta t.
\end{aligned} \tag{30}
$$

No lo uses. Es muy malo, y enseguida verás por qué. Mucho mejor es el método de
**Verlet con velocidades**:

$$
\boxed{\begin{aligned}
q(t + \Delta t) &= q(t) + v(t) \, \Delta t + \frac{F(q(t))}{2m} \, \Delta t^2, \\
v(t + \Delta t) &= v(t) + \frac{F(q(t)) + F(q(t + \Delta t))}{2m} \, \Delta t.
\end{aligned}} \tag{31}
$$

El orden importa. Primero calculas la nueva posición. Después usas la fuerza
vieja y la fuerza nueva, las dos, para calcular la nueva velocidad.

Es equivalente al método del salto de rana (_leapfrog_), escrito de otro modo.
Sirve para casi todo. Si vas a hacer un trabajo más técnico, consulta la
literatura, porque hay muchas mejoras posibles.

El método de Verlet es **simpléctico**: conserva los elementos de área $dq \,
dp$. Eso le da estabilidad a largo plazo, que es lo que necesitas para seguir,
por ejemplo, el movimiento de los planetas. Además, la ecuación (31) se extiende
sin cambios a muchas partículas. Así funciona la **dinámica molecular**.

### Prueba con el oscilador armónico

La frecuencia $\omega$ solo fija la escala de tiempo, así que toma $\omega = 1$:

$$
\ddot{q} = -q, \tag{32}
$$

o, en dos ecuaciones de primer orden,

$$
\dot{q} = v, \qquad \dot{v} = -q. \tag{33}
$$

La receta de Euler da

$$
\begin{aligned}
q(t + \Delta t) &= q(t) + v(t) \, \Delta t, \\
v(t + \Delta t) &= v(t) - q(t) \, \Delta t,
\end{aligned} \tag{34}
$$

y la de Verlet,

$$
\begin{aligned}
q(t + \Delta t) &= q(t) + v(t) \, \Delta t - \frac{q(t)}{2} \, \Delta t^2, \\
v(t + \Delta t) &= v(t) - \frac{q(t) + q(t + \Delta t)}{2} \, \Delta t.
\end{aligned} \tag{35}
$$

Para compararlas, mira la energía. Con todas las constantes iguales a 1,

$$
E = \frac{1}{2} (v^2 + q^2). \tag{36}
$$

Reemplaza (34) en (36). Los términos con $q v \, \Delta t$ se cancelan y queda,
para el método de Euler,

$$
E(t + \Delta t) = E(t) \, (1 + \Delta t^2). \tag{37}
$$

La energía crece en cada paso, siempre. La solución exacta, en cambio, es

$$
\begin{aligned}
q(t) &= A \cos(t + \phi), \\
v(t) &= -A \sin(t + \phi),
\end{aligned} \tag{38}
$$

un círculo en el plano $(q, v)$ cuyo radio fija la energía. Con Euler los puntos
se salen del círculo en espiral. Puedes reducir el daño con un $\Delta t$ muy
pequeño, pero si quieres seguir el movimiento durante muchos periodos el cálculo
se vuelve muy caro.

Con Verlet, si reemplazas (35) en (36), encuentras

$$
E(t + \Delta t) = E(t) + \frac{q(t) \, v(t)}{4} \, \Delta t^3 + \mathcal{O}(\Delta t^4). \tag{39}
$$

El error por paso es de orden $\Delta t^3$ en lugar de $\Delta t^2$. Y hay algo
más importante: el producto $q v$ cambia de signo a lo largo del movimiento, así
que el error sube y baja en vez de acumularse.

{{< svg
  src="euler-verlet.typ"
  alt="Dos planos con q en el eje horizontal y v en el vertical, cada uno con un círculo punteado. A la izquierda, los puntos del método de Euler salen en espiral. A la derecha, los del método de Verlet siguen sobre el círculo."
  caption="Un oscilador armónico durante un periodo, con el mismo paso en los dos métodos." >}}

Con Verlet los puntos siguen junto al círculo. Queda un pequeño desfase: después
de un periodo no vuelves exactamente al punto de partida.

## La fuerza gravitacional

Dos cuerpos de masas $M$ y $m$, separados una distancia $x$, se atraen con la
fuerza

$$
F = -\frac{G M m}{x^2}, \tag{40}
$$

donde $G$ es la **constante de gravitación**:

$$
G = 6{,}674 \times 10^{-11} \ \mathrm{m^3 \, kg^{-1} \, s^{-2}}. \tag{41}
$$

La ecuación (40) también vale en la superficie de la Tierra, como si toda la
masa estuviera en el centro. Es una propiedad de las fuerzas que van como el
inverso del cuadrado de la distancia. En ese caso $x$ es el radio $R$. Con

$$
\begin{aligned}
M &= 5{,}972 \times 10^{24} \ \mathrm{kg}, \\
R &= 6{,}371 \times 10^{6} \ \mathrm{m},
\end{aligned} \tag{42}
$$

se obtiene

$$
g = \frac{G M}{R^2} \simeq 9{,}82 \ \mathrm{m/s^2}.
$$

No busques más decimales. La Tierra no es una esfera perfecta ni tiene densidad
uniforme. Y este $g$ solo sirve cerca de la superficie. Lejos de ella hay que
usar (40).

Para hallar la energía potencial, integra $F = -dU/dx$:

$$
U = G M m \int \frac{dx}{x^2} + \text{constante} = -\frac{G M m}{x} + \text{constante}.
$$

Lo usual es tomar la constante igual a cero, para que $U$ tienda a cero en el
infinito. Este es el **potencial gravitacional**:

$$
\boxed{U = -\frac{G M m}{x}.} \tag{43}
$$

Aquí lo usas solo para $x \geq R$, porque dentro de la Tierra la fuerza es
distinta. La energía total es

$$
E = \frac{1}{2} m v^2 - \frac{G M m}{x}. \tag{44}
$$

### La velocidad de escape

Lanza una partícula hacia arriba desde la superficie con velocidad $v_0$. Su
energía es

$$
E = \frac{1}{2} m v_0^2 - \frac{G M m}{R}. \tag{45}
$$

{{< svg
  src="gravedad.typ"
  alt="Gráfica del potencial gravitacional contra x, desde x igual a R. La recta E mayor que cero nunca toca la curva. La recta E menor que cero la corta en x asterisco."
  caption="Con energía positiva la partícula se va al infinito. Con energía negativa regresa desde x*." >}}

Si $E > 0$, la partícula se va al espacio. Muy lejos, cuando $x \to \infty$, le
queda la velocidad

$$
v_\infty = \sqrt{\frac{2E}{m}}. \tag{46}
$$

Si $E < 0$, la partícula sube, se detiene y cae. El punto de retorno sale de
(44) con $v = 0$:

$$
x^\ast = -\frac{G M m}{E}, \tag{47}
$$

que es positivo porque $E$ es negativa.

El caso $E = 0$ separa los dos. Es la energía mínima para escapar: la partícula
llega al infinito con velocidad cero. La velocidad inicial que le corresponde es
la **velocidad de escape**:

$$
\boxed{v_e = \sqrt{\frac{2 G M}{R}}.} \tag{48}
$$

No depende de la masa del cuerpo que lanzas. Para la Tierra,

$$
v_e \simeq 11{,}2 \ \mathrm{km/s} \simeq 40\,000 \ \mathrm{km/h}. \tag{49}
$$

Para el Sol es de 617,7 km/s y para Plutón, de 1,2 km/s.

Esta cuenta supone un solo impulso inicial y ninguna fuerza más, ni siquiera el
aire. Un cohete no funciona así, porque acelera de forma continua. Aun así, la
velocidad de escape da una idea de qué tan rápido hay que ir.

La rotación de la Tierra también ayuda. En el ecuador, el suelo se mueve hacia
el este a 0,465 km/s. Respecto del suelo, basta entonces con unos 10,7 km/s si
lanzas hacia el este, y hacen falta unos 11,7 km/s si lanzas hacia el oeste. Por
eso muchas bases de lanzamiento están cerca del ecuador, como la de Alcântara,
en Brasil.

### El radio de Schwarzschild

Un agujero es negro cuando ni la luz puede salir de él. Pregúntate qué radio
debería tener un cuerpo de masa $M$ para que su velocidad de escape fuera $c$.
Pon $v_e = c$ en (48) y despeja $R$:

$$
\boxed{R_s = \frac{2 G M}{c^2}.} \tag{50}
$$

Este es el **radio de Schwarzschild**. La deducción no es válida, porque usa la
mecánica de Newton donde no se aplica, pero por coincidencia la relatividad
general da la misma fórmula. Un cuerpo comprimido dentro de su $R_s$ es un
**agujero negro**, y $R_s$ marca su **horizonte de eventos**: quien lo cruza no
puede volver.

El radio de Schwarzschild de la Tierra es de unos 9 mm, y el del Sol, de unos 3
km.

### El tiempo de subida

Vuelve al lanzamiento con $E < 0$. Mientras la partícula sube, $v > 0$ y

$$
\frac{dx}{dt} = \sqrt{\frac{2}{m} \left( E + \frac{G M m}{x} \right)}, \tag{51}
$$

de donde

$$
t = \int_R^x \frac{dx'}{\sqrt{\frac{2}{m} \left( E + \frac{G M m}{x'} \right)}}. \tag{52}
$$

Reemplaza $E = -G M m / x^\ast$, que es la ecuación (47):

$$
t = \sqrt{\frac{x^\ast}{2 G M}} \int_R^x \frac{dx'}{\sqrt{\frac{x^\ast}{x'} - 1}}.
$$

El cambio de variable que sirve es $x' = x^\ast \cos^2\theta'$, porque la raíz
se vuelve $\tan\theta'$:

$$
t = -2 x^\ast \sqrt{\frac{x^\ast}{2 G M}} \int_{\theta_0}^{\theta} \cos^2\theta' \, d\theta'.
$$

Los límites cumplen

$$
x = x^\ast \cos^2\theta, \qquad R = x^\ast \cos^2\theta_0.
$$

Como $\cos^2\theta' = (1 + \cos 2\theta')/2$, la integral es inmediata:

$$
\boxed{t = x^\ast \sqrt{\frac{x^\ast}{2 G M}} \left\{ \theta_0 + \frac{1}{2} \sin 2\theta_0 - \theta - \frac{1}{2} \sin 2\theta \right\}.} \tag{53}
$$

Esta es la solución implícita del movimiento de subida, con $R \leq x \leq
x^\ast$. Para hallar $x(t)$ la inviertes con un método numérico.

El tiempo $t^\ast$ que tarda en llegar al punto de retorno sale con $x =
x^\ast$, es decir, $\theta = 0$:

$$
\boxed{\begin{aligned}
t^\ast &= x^\ast \sqrt{\frac{x^\ast}{2 G M}} \left( \theta_0 + \frac{1}{2} \sin 2\theta_0 \right), \\
\theta_0 &= \arccos \sqrt{R / x^\ast}.
\end{aligned}} \tag{54}
$$

Falta relacionar $x^\ast$ con la velocidad inicial. Reemplaza (45) en (47) y usa
$v_e^2 = 2 G M / R$:

$$
\boxed{x^\ast = \frac{R}{1 - (v_0 / v_e)^2}.} \tag{55}
$$

{{< svg
  src="retorno.typ"
  alt="Gráfica de x asterisco sobre R contra v cero sobre v e. La curva empieza en 1, casi no crece hasta la mitad y diverge cuando el cociente de velocidades llega a 1."
  caption="El punto de retorno se aleja al infinito cuando la velocidad inicial se acerca a la de escape." >}}

El punto de retorno diverge cuando $v_0 \to v_e$. Tiene sentido, porque entonces
la partícula ya no regresa. Para la Tierra:

| $v_0 / v_e$ | Altura $x^\ast - R$ (km) | Tiempo $t^\ast$ (min) |
| ----------- | ------------------------ | --------------------- |
| 0,2         | 265                      | 4,0                   |
| 0,5         | 2124                     | 14,0                  |
| 0,9         | 27 161                   | 173,3                 |
| 0,99        | 313 780                  | 5305,3                |

## Cohetes

Un cohete avanza porque expulsa masa hacia atrás. Para estudiarlo conviene usar
la conservación del momento. Poner una masa $m(t)$ en la ley de Newton sin más
cuidado lleva a errores.

Al inicio, el cohete tiene masa $m$ y velocidad $v$:

$$
p_i = m v. \tag{56a}
$$

Un instante después expulsa una masa $\Delta m'$ hacia atrás, con velocidad $u$
respecto del cohete. El valor de $u$ depende del diseño y del combustible, y lo
supones conocido. La velocidad del cohete sube a $v + \Delta v$, y el momento
total es

$$
p_f = (m - \Delta m')(v + \Delta v) + \Delta m' (v - u). \tag{56b}
$$

{{< svg
  src="cohete.typ"
  alt="Arriba, un cohete de masa m con velocidad v hacia la derecha. Abajo, el cohete con masa m menos delta m prima y velocidad v más delta v, y detrás la masa expulsada delta m prima, que se aleja hacia la izquierda con velocidad u."
  caption="El cohete antes y después de expulsar una masa pequeña. La velocidad u se mide desde el cohete." >}}

Fíjate en el último término. Desde el suelo, la masa expulsada no se ve salir
con velocidad $u$, sino con $v - u$, porque el cohete ya se movía. Quédate con
los términos de primer orden:

$$
\boxed{\Delta p = m \, \Delta v - u \, \Delta m'.} \tag{57}
$$

El cohete pierde la masa que expulsa, $\Delta m = -\Delta m' < 0$, así que

$$
\boxed{\Delta p = m \, \Delta v + u \, \Delta m.} \tag{57'}
$$

Por la ley de Newton, el momento total solo cambia por las fuerzas externas,
como la gravedad:

$$
F_\mathrm{ext} = \frac{\Delta p}{\Delta t}. \tag{58}
$$

Entonces

$$
F_\mathrm{ext} = m \frac{\Delta v}{\Delta t} + u \frac{\Delta m}{\Delta t}, \tag{59}
$$

y en el límite $\Delta t \to 0$,

$$
\boxed{m(t) \frac{dv}{dt} = F_\mathrm{ext} - u \frac{dm}{dt}.} \tag{60}
$$

Esta es la ley de Newton para un sistema que expulsa masa. Como $\dot{m} < 0$,
el segundo término es positivo y acelera el cohete. Se llama **empuje**:

$$
\text{empuje} = -u \frac{dm}{dt}. \tag{61}
$$

### La ecuación del cohete

En el espacio libre no hay fuerzas externas y (60) se reduce a

$$
dv = -u \frac{dm}{m}.
$$

Si $u$ es constante, al integrar obtienes la **ecuación de Tsiolkovski**:

$$
\boxed{v = v_0 + u \ln\left( \frac{m_0}{m} \right).} \tag{62}
$$

Da la velocidad en función de la masa que queda. Para conocerla en función del
tiempo tienes que decir cómo se quema el combustible. Por ejemplo,

$$
m(t) = m_0 - \alpha t \tag{63}
$$

significa que se quema a ritmo constante. Esto vale solo mientras quede
combustible. La masa nunca llega a cero, porque el fuselaje no se quema.

Si además hay una gravedad constante, $F_\mathrm{ext} = -m g$ y

$$
v(t) = v_0 - g t + u \ln\left( \frac{m_0}{m(t)} \right). \tag{64}
$$

Separa ahora la masa inicial en fuselaje y combustible, $m_0 = m_r + m_f$, con
un ritmo de consumo constante:

$$
\frac{dm}{dt} = -\alpha. \tag{65}
$$

El combustible se acaba en el tiempo

$$
t_b = \frac{m_f}{\alpha}. \tag{66}
$$

La primera etapa del Saturno V llevaba unas 2100 toneladas y quemaba cerca de 14
toneladas por segundo. Se acababa en unos 150 s. Ese cohete voló trece veces
entre 1967 y 1973 y llevó a los astronautas a la Luna.

Si el cohete parte del reposo, su velocidad al acabarse el combustible es

$$
v_b = -g t_b + u \ln\left( \frac{m_r + m_f}{m_r} \right).
$$

### Cohetes por etapas

En la práctica, quemar combustible no basta para llegar al espacio. El cohete
también se deshace de los recipientes vacíos durante el ascenso, y así queda más
liviano.

{{< svg
  src="etapas.typ"
  alt="Un cohete acostado con tres partes: la etapa 1, un recipiente grande lleno de combustible; la etapa 2, otro más pequeño; y la punta, de masa m r. Cada etapa lleva la masa de su combustible y la de su recipiente."
  caption="Dos etapas de combustible y la punta, donde van los astronautas." >}}

La punta tiene masa $m_r$. La etapa 1 lleva una masa $m_{f,1}$ de combustible en
un recipiente de masa $m_{c,1}$, que incluye los motores. La etapa 2 lleva
$m_{f,2}$ y $m_{c,2}$. Al despegar, la masa es

$$
m_0 = m_r + m_{f,2} + m_{c,2} + m_{f,1} + m_{c,1}. \tag{67}
$$

Cuando se quema $m_{f,1}$ quedan

$$
m_1 = m_r + m_{f,2} + m_{c,2} + m_{c,1}, \tag{68}
$$

y la velocidad, por la ecuación (64), es

$$
v_1 = -g t_1 + u \ln\left( \frac{m_0}{m_1} \right), \tag{69}
$$

con

$$
t_1 = \frac{m_{f,1}}{\alpha_1}. \tag{70}
$$

En ese momento el cohete suelta el primer recipiente. No es como expulsar
combustible: el recipiente se separa casi sin velocidad respecto del cohete, así
que no lo impulsa. Lo que cambia es la masa que falta mover:

$$
m_1' = m_1 - m_{c,1} = m_r + m_{f,2} + m_{c,2}. \tag{71}
$$

Luego se quema la etapa 2, y al final queda

$$
m_2' = m_r + m_{c,2}. \tag{72}
$$

La velocidad es entonces

$$
v_2 = v_1 - g t_2 + u \ln\left( \frac{m_1'}{m_2'} \right), \tag{73}
$$

con

$$
t_2 = \frac{m_{f,2}}{\alpha_2}. \tag{74}
$$

Reemplaza $v_1$ y junta los logaritmos:

$$
v_2 = -g (t_1 + t_2) + u \ln\left( \frac{m_0 \, m_1'}{m_1 \, m_2'} \right). \tag{75}
$$

Si no soltaras el primer recipiente, el argumento del logaritmo sería $m_0 /
(m_2' + m_{c,1})$, que es menor. La diferencia es grande porque los recipientes,
con sus motores, pesan mucho.

Las etapas hacen que el cohete sea más complejo, y la separación y el nuevo
encendido son causas frecuentes de fallas. Aun así, el ahorro es tan grande que
los cohetes que ponen satélites en órbita desde la Tierra usan alguna forma de
etapas.
