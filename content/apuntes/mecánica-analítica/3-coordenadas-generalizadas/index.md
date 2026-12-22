---
title: "Coordenadas generalizadas"
description:
  "Cómo escribir el lagrangiano con las variables que más convienen: el péndulo,
  la hélice, las coordenadas cilíndricas y esféricas, y el péndulo doble."
lead:
  "Cómo escribir el lagrangiano con las variables que más convienen: el péndulo,
  la hélice, las coordenadas cilíndricas y esféricas, y el péndulo doble."
date: 2026-12-22T08:30:00-05:00
draft: false
weight: 30
toc: true
types: ["física"]
source: landi-mc-03
---

El lagrangiano $\mathcal{L}(x, \dot{x})$ caracteriza a un sistema físico, y sus
ecuaciones de movimiento salen de la ecuación de Euler-Lagrange:

$$
\boxed{\frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot{x}} \right) = \frac{\partial \mathcal{L}}{\partial x}.} \tag{1}
$$

Recuerda cómo la obtuviste en el [capítulo
1]({{< relref "/apuntes/mecánica-analítica/1-principio-de-mínima-acción" >}}).
Solo usaste que $\mathcal{L}$ depende de $x$ y de $\dot{x}$. Nunca hizo falta
decir de qué forma depende, ni tampoco qué **es** $x$. No tiene que ser una
posición: puede ser cualquier variable que describa al sistema.

Esta es una de las grandes ventajas del método. La ley de Newton, escrita por
componentes, toma la forma $m\ddot{x}_i = F_i$ solo en coordenadas cartesianas.
Las ecuaciones de Euler-Lagrange tienen la misma forma en cualquier sistema de
coordenadas.

En general, el lagrangiano depende de un conjunto de **coordenadas
generalizadas** $q_1, q_2, \ldots, q_N$. Pueden ser posiciones, ángulos o lo que
prefieras. La única condición es que juntas describan por completo al sistema.
El lagrangiano depende entonces de las $q_i$, de las $\dot{q}_i$ y a veces
también de $t$, y hay una ecuación por cada coordenada:

$$
\boxed{\frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot{q}_i} \right) = \frac{\partial \mathcal{L}}{\partial q_i}.} \tag{2}
$$

Con coordenadas cartesianas recuperas la ley de Newton. Con otras coordenadas
salen ecuaciones de aspecto distinto, que describen el mismo movimiento.

## El péndulo

Una masa $m$ cuelga del techo con una varilla de longitud $l$ y masa
despreciable.

{{< svg
  src="pendulo.typ"
  alt="Una masa m cuelga de un punto del techo con una varilla de longitud l que forma un ángulo theta con la vertical. El eje x va hacia la derecha y el eje y hacia abajo."
  caption="El péndulo. El eje y apunta hacia abajo." >}}

Podrías describir la masa con dos coordenadas, $x$ e $y$. Pero la longitud $l$
es fija, así que basta una: el ángulo $\theta$. Con los ejes de la figura,

$$
\begin{aligned}
x &= l \sin\theta, \\
y &= l \cos\theta.
\end{aligned} \tag{3}
$$

El peso $mg$ es positivo, porque $y$ crece hacia abajo. La energía potencial es
entonces

$$
U = -mgy, \tag{4}
$$

y el lagrangiano,

$$
\mathcal{L} = \frac{1}{2} m (\dot{x}^2 + \dot{y}^2) + mgy. \tag{5}
$$

Ahora escribe todo en función de $\theta$. Las velocidades son

$$
\begin{aligned}
\dot{x} &= l \dot{\theta} \cos\theta, \\
\dot{y} &= -l \dot{\theta} \sin\theta,
\end{aligned} \tag{6}
$$

y la suma de sus cuadrados se simplifica:

$$
\dot{x}^2 + \dot{y}^2 = l^2 \dot{\theta}^2 \cos^2\theta + l^2 \dot{\theta}^2 \sin^2\theta = l^2 \dot{\theta}^2.
$$

El **lagrangiano del péndulo** es

$$
\boxed{\mathcal{L} = \frac{1}{2} m l^2 \dot{\theta}^2 + mgl \cos\theta.} \tag{7}
$$

Para la ecuación de movimiento necesitas dos derivadas:

$$
\begin{aligned}
\frac{\partial \mathcal{L}}{\partial \theta} &= -mgl \sin\theta, \\
\frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot{\theta}} \right) &= \frac{d}{dt} (m l^2 \dot{\theta}) = m l^2 \ddot{\theta}.
\end{aligned}
$$

Al igualarlas, la masa se cancela:

$$
\boxed{\ddot{\theta} = -\frac{g}{l} \sin\theta.} \tag{8}
$$

Es la conocida ecuación del péndulo. Resolverla es otro paso, que verás en el
[capítulo 5]({{< relref "/apuntes/mecánica-analítica/5-movimiento-en-una-dimensión" >}}). Aquí interesa el procedimiento, que es siempre el mismo:

1. Elige las coordenadas generalizadas.
2. Escribe las coordenadas cartesianas en función de ellas.
3. Deriva, y sustituye en $\mathcal{L} = T - U$.
4. Usa la ecuación (2) con cada coordenada.

## Una partícula en una hélice

Los puntos de una hélice cumplen

$$
(x, y, z) = (a \cos\phi, \, a \sin\phi, \, b\phi). \tag{9}
$$

El radio es $a$, y en cada vuelta la hélice sube una distancia $2\pi b$, que se
llama **paso**. En el ADN, $a \approx 1$ nm y el paso es de unos 3.4 nm, así que
$b \approx 0.54$ nm.

{{< svg
  src="helice.typ"
  alt="Una hélice de radio a alrededor del eje z. Una partícula se mueve sobre ella, y la distancia vertical entre dos vueltas está marcada como 2 pi b."
  caption="Una hélice de radio a y paso 2πb." >}}

Supón que una partícula solo se puede mover sobre la hélice. Es un modelo muy
simple de un electrón que viaja por una cadena de ADN. La única coordenada
generalizada es $\phi$. Las velocidades son

$$
\begin{aligned}
\dot{x} &= -a \dot{\phi} \sin\phi, \\
\dot{y} &= a \dot{\phi} \cos\phi, \\
\dot{z} &= b \dot{\phi},
\end{aligned}
$$

y la energía cinética,

$$
\frac{1}{2} m (\dot{x}^2 + \dot{y}^2 + \dot{z}^2) = \frac{1}{2} m (a^2 + b^2) \dot{\phi}^2 = \frac{1}{2} \mu \dot{\phi}^2,
$$

con $\mu = m(a^2 + b^2)$. Fíjate en que $\mu$ no tiene unidades de masa, igual
que $\phi$ no tiene unidades de longitud. El lagrangiano queda

$$
\mathcal{L} = \frac{1}{2} \mu \dot{\phi}^2 - U(\phi). \tag{10}
$$

El potencial depende del problema. Hay dos casos interesantes.

**Un resorte a lo largo del eje.** Si $U = \frac{1}{2} k z^2$, la partícula
queda atrapada alrededor de $z = 0$. Como $z = b\phi$,

$$
\mathcal{L} = \frac{1}{2} \mu \dot{\phi}^2 - \frac{k b^2}{2} \phi^2.
$$

Es el lagrangiano de un oscilador armónico, con $\phi$ en el lugar de $x$.

**Una fuerza constante hacia un lado.** Si $U = -kx$, una fuerza constante
empuja a la partícula en la dirección $x$. Como $x = a \cos\phi$,

$$
\mathcal{L} = \frac{1}{2} \mu \dot{\phi}^2 + k a \cos\phi.
$$

Es el lagrangiano del péndulo de la ecuación (7). Una partícula en una hélice,
empujada hacia un lado, se mueve igual que un péndulo. Dos sistemas muy
distintos tienen la misma física porque tienen el mismo lagrangiano.

## Coordenadas cilíndricas

Las coordenadas cilíndricas son la distancia $r$ al eje $z$, el ángulo $\phi$
alrededor de ese eje y la altura $z$:

$$
\begin{aligned}
x &= r \cos\phi, \\
y &= r \sin\phi, \\
z &= z.
\end{aligned} \tag{11}
$$

{{< svg
  src="cilindricas.typ"
  alt="Ejes x, y, z y un punto a una altura z. Su proyección en el plano xy está a una distancia r del origen y forma un ángulo phi con el eje x."
  caption="Coordenadas cilíndricas." >}}

Para la energía cinética, deriva:

$$
\begin{aligned}
\dot{x} &= \dot{r} \cos\phi - r \dot{\phi} \sin\phi, \\
\dot{y} &= \dot{r} \sin\phi + r \dot{\phi} \cos\phi.
\end{aligned}
$$

Al elevar al cuadrado y sumar, los términos cruzados se cancelan:

$$
\dot{x}^2 + \dot{y}^2 = \dot{r}^2 + r^2 \dot{\phi}^2.
$$

El lagrangiano de una partícula en coordenadas cilíndricas es

$$
\boxed{\mathcal{L} = \frac{1}{2} m (\dot{r}^2 + r^2 \dot{\phi}^2 + \dot{z}^2) - U(r, \phi, z).} \tag{12}
$$

Aquí no hay ninguna restricción sobre el movimiento, a diferencia de la hélice.
Solo cambiaste tres grados de libertad, $x$, $y$, $z$, por otros tres, $r$,
$\phi$, $z$. Si el problema trae una restricción, la agregas después:

- Si la partícula se mueve en el plano $xy$, entonces $\dot{z} = 0$.
- Si se mueve sobre la superficie de un cilindro, entonces $\dot{r} = 0$.

### Un atajo con el elemento de línea

Hay un camino más corto hasta la ecuación (12). Por definición,

$$
v^2 = \left( \frac{d\vec r}{dt} \right)^2 = \frac{(d\vec r)^2}{(dt)^2}. \tag{13}
$$

En coordenadas cartesianas, $(d\vec r)^2 = dx^2 + dy^2 + dz^2$, y de ahí sale
$v^2 = \dot{x}^2 + \dot{y}^2 + \dot{z}^2$. En coordenadas cilíndricas, un
desplazamiento pequeño tiene tres partes perpendiculares: $dr$ hacia afuera, $r
\, d\phi$ alrededor del eje y $dz$ hacia arriba. Por eso

$$
(d\vec r)^2 = dr^2 + r^2 d\phi^2 + dz^2. \tag{14}
$$

Divide entre $dt^2$ y obtienes $v^2 = \dot{r}^2 + r^2 \dot{\phi}^2 + \dot{z}^2$,
sin derivar ningún coseno.

## Coordenadas esféricas

Las coordenadas esféricas son la distancia $r$ al origen, el ángulo $\theta$
desde el eje $z$ y el ángulo $\phi$ alrededor de ese eje:

$$
\begin{aligned}
x &= r \sin\theta \cos\phi, \\
y &= r \sin\theta \sin\phi, \\
z &= r \cos\theta.
\end{aligned} \tag{15}
$$

{{< svg
  src="esfericas.typ"
  alt="Ejes x, y, z y un vector de longitud r. El ángulo theta va del eje z al vector, y el ángulo phi va del eje x a la proyección del vector en el plano xy."
  caption="Coordenadas esféricas." >}}

Empieza por las dos primeras velocidades:

$$
\begin{aligned}
\dot{x} &= \dot{r} \sin\theta \cos\phi + r (\dot{\theta} \cos\theta \cos\phi - \dot{\phi} \sin\theta \sin\phi), \\
\dot{y} &= \dot{r} \sin\theta \sin\phi + r (\dot{\theta} \cos\theta \sin\phi + \dot{\phi} \sin\theta \cos\phi).
\end{aligned}
$$

Al sumar los cuadrados se cancelan los términos con $\dot{\theta}\dot{\phi}$ y
con $\dot{r}\dot{\phi}$. Queda

$$
\dot{x}^2 + \dot{y}^2 = \dot{r}^2 \sin^2\theta + r^2 \dot{\theta}^2 \cos^2\theta + r^2 \dot{\phi}^2 \sin^2\theta + 2 r \dot{r} \dot{\theta} \sin\theta \cos\theta.
$$

La tercera velocidad es $\dot{z} = \dot{r} \cos\theta - r \dot{\theta}
\sin\theta$, y su cuadrado,

$$
\dot{z}^2 = \dot{r}^2 \cos^2\theta + r^2 \dot{\theta}^2 \sin^2\theta - 2 r \dot{r} \dot{\theta} \sin\theta \cos\theta.
$$

Al sumar todo desaparece el término cruzado que faltaba:

$$
\dot{x}^2 + \dot{y}^2 + \dot{z}^2 = \dot{r}^2 + r^2 \dot{\theta}^2 + r^2 \dot{\phi}^2 \sin^2\theta. \tag{16}
$$

Con el atajo de la ecuación (13) llegas en una línea: las tres partes del
desplazamiento son $dr$, $r \, d\theta$ y $r \sin\theta \, d\phi$.

El lagrangiano en coordenadas esféricas es

$$
\boxed{\mathcal{L} = \frac{1}{2} m (\dot{r}^2 + r^2 \dot{\theta}^2 + r^2 \dot{\phi}^2 \sin^2\theta) - U(r, \theta, \phi).} \tag{17}
$$

Tampoco aquí hay restricciones. Si la partícula se mueve sobre una esfera,
entonces $\dot{r} = 0$. Si además $\dot{\theta} = 0$, se mueve por un paralelo,
y si $\dot{\phi} = 0$, por un meridiano.

## El péndulo doble

Este problema sería muy engorroso con las leyes de Newton, porque habría que
calcular las tensiones. De la masa $m_1$ de un péndulo cuelga otro péndulo, con
masa $m_2$.

{{< svg
  src="pendulo-doble.typ"
  alt="Una masa m1 cuelga del techo con una varilla de longitud l1 a un ángulo theta 1 de la vertical. De m1 cuelga otra masa m2 con una varilla de longitud l2 a un ángulo theta 2 de la vertical."
  caption="El péndulo doble. Los dos ángulos se miden desde la vertical." >}}

Es un sistema importante porque muestra **caos**: dos movimientos que empiezan
casi iguales terminan muy distintos. Hay cuatro coordenadas cartesianas, $x_1$,
$y_1$, $x_2$ e $y_2$. Las varillas tienen longitud fija, y por eso bastan los
dos ángulos, $\theta_1$ y $\theta_2$.

El lagrangiano es

$$
\mathcal{L} = \frac{1}{2} m_1 (\dot{x}_1^2 + \dot{y}_1^2) + \frac{1}{2} m_2 (\dot{x}_2^2 + \dot{y}_2^2) + m_1 g y_1 + m_2 g y_2.
$$

La primera masa es un péndulo simple:

$$
\begin{aligned}
x_1 &= l_1 \sin\theta_1, \\
y_1 &= l_1 \cos\theta_1.
\end{aligned}
$$

La segunda se mide desde la primera:

$$
\begin{aligned}
x_2 &= l_1 \sin\theta_1 + l_2 \sin\theta_2, \\
y_2 &= l_1 \cos\theta_1 + l_2 \cos\theta_2.
\end{aligned}
$$

Ya conoces la rapidez de la primera masa:

$$
\dot{x}_1^2 + \dot{y}_1^2 = l_1^2 \dot{\theta}_1^2.
$$

Para la segunda, deriva

$$
\begin{aligned}
\dot{x}_2 &= l_1 \dot{\theta}_1 \cos\theta_1 + l_2 \dot{\theta}_2 \cos\theta_2, \\
\dot{y}_2 &= -l_1 \dot{\theta}_1 \sin\theta_1 - l_2 \dot{\theta}_2 \sin\theta_2,
\end{aligned}
$$

y suma los cuadrados. El término cruzado trae $\cos\theta_1 \cos\theta_2 +
\sin\theta_1 \sin\theta_2$, que es $\cos(\theta_1 - \theta_2)$:

$$
\dot{x}_2^2 + \dot{y}_2^2 = l_1^2 \dot{\theta}_1^2 + l_2^2 \dot{\theta}_2^2 + 2 l_1 l_2 \dot{\theta}_1 \dot{\theta}_2 \cos(\theta_1 - \theta_2).
$$

El **lagrangiano del péndulo doble** es

$$
\boxed{\begin{aligned}
\mathcal{L} = {} & \frac{1}{2} (m_1 + m_2) l_1^2 \dot{\theta}_1^2 + \frac{1}{2} m_2 l_2^2 \dot{\theta}_2^2 \\
& {} + m_2 l_1 l_2 \dot{\theta}_1 \dot{\theta}_2 \cos(\theta_1 - \theta_2) \\
& {} + (m_1 + m_2) g l_1 \cos\theta_1 + m_2 g l_2 \cos\theta_2.
\end{aligned}}
$$

La primera línea y la segunda son la energía cinética. La tercera es la
interacción con la gravedad.

La complicación viene de la segunda línea, que **acopla** los dos péndulos: la
velocidad de cada uno influye en el otro. El acoplamiento es más fuerte cuando
las varillas están alineadas, y se anula cuando son perpendiculares.
