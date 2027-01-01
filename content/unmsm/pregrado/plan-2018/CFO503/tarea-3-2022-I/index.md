---
title: "Mecánica Clásica II: tarea 3, 2022-I"
layout: "exam"
exam: "Tarea 3"
semester: "2022-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1PUdf5zSmv4G21TeU8AaCsKjwO3uNYGqW/view"
date: 2027-01-01
draft: false
math: true
---

Movimiento sobre superficies, cantidades conservadas y el potencial efectivo.
Asignada con diez días de plazo.

## Problema 1

Considere una partícula de masa $m$ moviéndose en la parte interna de una
superficie cónica, sin rozamiento. Identifique las cantidades conservadas y haga
un estudio del movimiento a través de las curvas de potencial.

{{< details "Solución" >}}

Sea $\alpha$ el semi-ángulo del cono, con el vértice abajo y el eje vertical. En
cilíndricas la ligadura es $\rho=z\tan\alpha$ y quedan dos grados de libertad,
$z$ y $\varphi$:

$$
L=\frac12m\left[\left(1+\tan^2\alpha\right)\dot z^2+z^2\tan^2\alpha\,\dot\varphi^2\right]-mgz
$$

El lagrangiano no depende de $\varphi$ ni del tiempo: se conservan el momento
angular vertical y la energía,

$$
J=mz^2\tan^2\alpha\,\dot\varphi,
\qquad
E=\frac12m\left(1+\tan^2\alpha\right)\dot z^2+\frac{J^2}{2mz^2\tan^2\alpha}+mgz
$$

El problema radial es el de una partícula unidimensional en el potencial
efectivo

$$
V_{\text{ef}}(z)=\frac{J^2}{2m\tan^2\alpha}\,\frac{1}{z^2}+mgz
$$

una barrera centrifugal que diverge en el vértice más un término gravitatorio
que crece linealmente. La suma tiene exactamente un mínimo, en

$$
z_0=\left(\frac{J^2}{m^2g\tan^2\alpha}\right)^{1/3}
$$

que corresponde a la órbita circular horizontal. Para energías mayores la
partícula oscila en altura entre dos puntos de retorno —la curva de potencial es
un pozo asimétrico, empinado hacia el vértice y suave hacia arriba— mientras el
eje gira con velocidad angular variable $\dot\varphi=J/(mz^2\tan^2\alpha)$, más
rápida cuanto más baja la órbita. Ninguna órbita cae al vértice: la barrera
centrifuga lo impide mientras $J\neq0$. Si $J=0$ la partícula simplemente oscila
a lo largo de una generatriz, pasando por el vértice si la energía lo permite.

{{< /details >}}

## Problema 2

Demuestre que si existe una función $G_i$ tal que

$$
\frac{\partial L}{\partial q_i}=\frac{dG_i}{dt}
$$

para una coordenada generalizada $q_i$, entonces $p_i-G_i$ es una constante de
movimiento, siendo $p_i$ el momento canónicamente conjugado a $q_i$. Si $G_i$
existe, ¿es única?

{{< details "Solución" >}}

La ecuación de Lagrange para $q_i$ es

$$
\frac{dp_i}{dt}=\frac{\partial L}{\partial q_i}=\frac{dG_i}{dt}
$$

de donde $d(p_i-G_i)/dt=0$: la combinación $p_i-G_i$ no cambia con el tiempo. El
teorema de Noether para coordenadas cíclicas es el caso $G_i=0$: si la
coordenada no aparece en el lagrangiano, su momento se conserva a secas.

La función no es única: a $G_i$ se le puede sumar cualquier constante sin
cambiar su derivada temporal, y la constante de movimiento cambia por esa misma
constante —lo que se conserva es lo mismo, solo renombrado. La condición es
además muy restrictiva: exige que $\partial L/\partial q_i$ sea una derivada
total del tiempo, lo cual solo ocurre para simetrías o casos especiales.

{{< /details >}}

## Problema 3

Una partícula de masa $m$ se mueve bajo la acción de la gravedad sobre la
superficie interna lisa del paraboloide de revolución $x^2+y^2=\rho^2=kz$.

**(a)** Determine el lagrangiano del sistema.

**(b)** Haciendo uso del método de multiplicadores de Lagrange obtenga las
ecuaciones de movimiento.

**(c)** Identifique las magnitudes que se conservan durante el movimiento.

**(d)** Hállese el potencial efectivo para el problema unidimensional
equivalente y discútase el tipo de órbitas.

**(e)** ¿Qué velocidad inicial debe imprimirse a la partícula para que la órbita
sea circular?

{{< details "Solución" >}}

**(a)** En cilíndricas, sin imponer todavía la ligadura,

$$
L=\frac12m\left(\dot\rho^2+\rho^2\dot\varphi^2+\dot z^2\right)-mgz
$$

con la condición $\rho^2-kz=0$.

**(b)** La ligadura en forma diferencial es $2\rho\,d\rho-k\,dz=0$, así que las
ecuaciones con multiplicador son

$$
\frac{d}{dt}\frac{\partial L}{\partial\dot q_i}-\frac{\partial L}{\partial q_i}=2\lambda\rho\,\delta_{i\rho}-\lambda k\,\delta_{iz}
$$

es decir

$$
m\ddot\rho-m\rho\dot\varphi^2=2\lambda\rho,
\qquad
\frac{d}{dt}\left(m\rho^2\dot\varphi\right)=0,
\qquad
m\ddot z=-mg-\lambda k
$$

El multiplicador $\lambda$ mide la fuerza de ligadura que la superficie ejerce
para mantener a la partícula sobre ella.

**(c)** La segunda ecuación ya lo dice: el momento angular vertical
$J=m\rho^2\dot\varphi$ se conserva porque $\varphi$ es cíclica, y la energía se
conserva porque la ligadura no depende del tiempo ni hace trabajo.

**(d)** Eliminando $z=\rho^2/k$ en la energía, con $\dot z=2\rho\dot\rho/k$:

$$
E=\frac12m\left(1+\frac{4\rho^2}{k^2}\right)\dot\rho^2+\frac{J^2}{2m\rho^2}+\frac{mg}{k}\rho^2
$$

El problema radial es unidimensional en el potencial efectivo

$$
V_{\text{ef}}(\rho)=\frac{J^2}{2m\rho^2}+\frac{mg}{k}\rho^2
$$

barrera centrifugal en el fondo del tazón más un término cuadrático creciente
—la geometría del paraboloide hace que la gravedad actúe como un resorte. El
pozo tiene un único mínimo: la órbita circular. Toda órbita con $J\neq0$ oscila
en radio entre dos puntos de retorno sin tocar jamás el fondo, y el plano de la
órbita gira alrededor del eje —son las rosetas típicas del movimiento central
confinado.

**(e)** La órbita circular tiene $\ddot\rho=0$: la fuerza centrípeta la provee
la componente normal de la reacción. Del mínimo del potencial efectivo,
$-J^2/(m\rho_0^3)+2mg\rho_0/k=0$, y la velocidad tangencial
$v_0=\rho_0\dot\varphi=J/(m\rho_0)$ resulta

$$
v_0^2=\frac{2g\rho_0^2}{k}
\quad\Rightarrow\quad
v_0=\rho_0\sqrt{\frac{2g}{k}}
$$

tangente a la horizontal. Es la misma condición del péndulo cónico: la
resultante de gravedad y reacción apunta al centro del círculo.

{{< /details >}}

## Problema 4

Dos masas puntuales $m_1$ y $m_2$ están conectadas por una cuerda de largo
constante $l$, la cual pasa por un agujero que se encuentra en la superficie de
una mesa. La masa $m_1$ se encuentra apoyada sobre la mesa y la masa $m_2$
cuelga desde el agujero. No hay rozamiento entre la cuerda y el agujero ni entre
la masa $m_1$ y la superficie de la mesa. Además, la masa $m_2$ desciende
moviéndose en un plano vertical. Las masas no pueden pasar por el agujero ni la
masa $m_1$ salirse de la mesa.

**(a)** ¿Cuántas coordenadas independientes tiene este sistema? ¿Cuáles son las
coordenadas generalizadas?

**(b)** Escriba el lagrangiano del sistema y deduzca las ecuaciones de
movimiento.

**(c)** ¿Cuáles son las cantidades conservadas? Justifique desde la mecánica de
Lagrange. Compruebe sus resultados considerando, como caso particular, que la
masa $m_2$ solo desciende y no oscila en un plano vertical.

**(d)** Obtenga una ecuación diferencial de segundo orden para una de las
coordenadas generalizadas. Interprete cada término.

**(e)** Ahora suponga que la masa $m_2$ no está restringida a moverse en un
plano vertical. ¿Cuáles son las coordenadas generalizadas en este caso? ¿Qué
cantidad conservada adicional aparece en el problema?

{{< details "Solución" >}}

**(a)** Tres grados de libertad: la distancia $r$ de $m_1$ al agujero (el tramo
colgante mide $l-r$), el ángulo acimutal $\varphi$ de la cuerda sobre la mesa y
el ángulo $\theta$ que el péndulo colgante forma con la vertical, oscilando en
el plano vertical que contiene a la cuerda.

**(b)** La masa de la mesa lleva la velocidad polar $v_1^2=\dot
r^2+r^2\dot\varphi^2$. La colgante se mueve sobre la esfera de radio $l-r$ en su
plano vertical, y su velocidad tiene tres piezas: la del cambio de longitud
$\dot r$, la de oscilación $(l-r)\dot\theta$ y la del arrastre acimutal
$(l-r)\sin\theta\,\dot\varphi$, que son mutuamente perpendiculares:

$$
L=\frac12m_1\left(\dot r^2+r^2\dot\varphi^2\right)
+\frac12m_2\left[\dot r^2+(l-r)^2\dot\theta^2+(l-r)^2\sin^2\theta\,\dot\varphi^2\right]
+m_2g(l-r)\cos\theta
$$

Las ecuaciones de Lagrange son

$$
\begin{aligned}
(m_1+m_2)\ddot r-m_1r\dot\varphi^2+m_2(l-r)\left(\dot\theta^2+\sin^2\theta\,\dot\varphi^2\right)+m_2g\cos\theta&=0\\
\frac{d}{dt}\left[m_2(l-r)^2\dot\theta\right]-m_2(l-r)^2\sin\theta\cos\theta\,\dot\varphi^2+m_2g(l-r)\sin\theta&=0\\
\frac{d}{dt}\left[m_1r^2\dot\varphi+m_2(l-r)^2\sin^2\theta\,\dot\varphi\right]&=0
\end{aligned}
$$

**(c)** Dos cantidades conservadas. La energía, porque el lagrangiano no depende
explícitamente del tiempo y las ligaduras son ideales:

$$
E=T-m_2g(l-r)\cos\theta
$$

y la cantidad entre corchetes de la tercera ecuación, el momento angular total
alrededor del eje vertical del agujero, porque $\varphi$ es cíclica:

$$
J_z=\left[m_1r^2+m_2(l-r)^2\sin^2\theta\right]\dot\varphi
$$

Nótese que no es la suma de dos momentos conservados por separado: solo el total
lo es, porque el giro acimutal es compartido. En el caso particular en que $m_2$
no oscila ($\theta=0$), el péndulo no tiene momento angular propio y la
conservación se reduce a $m_1r^2\dot\varphi=J_z$, la de la masa de la mesa sola
—la colgante cuelga del eje y no tiene brazo de palanca.

**(d)** Eliminando $\dot\varphi$ y $\theta$ por aproximación sucesiva no es
posible en general, pero para la coordenada radial la primera ecuación ya es la
ecuación de segundo orden pedida:

$$
(m_1+m_2)\ddot r=\underbrace{m_1r\dot\varphi^2}_{\text{centrífuga de la mesa}}-\underbrace{m_2(l-r)\left(\dot\theta^2+\sin^2\theta\,\dot\varphi^2\right)}_{\text{tensión extra del péndulo}}-\underbrace{m_2g\cos\theta\vphantom{\dot\varphi^2}}_{\text{peso proyectado}}
$$

El lado izquierdo es la masa total que la cuerda arrastra en la dirección
radial, medida hacia afuera del agujero. El primer término del lado derecho es
la fuerza centrífuga de $m_1$ girando sobre la mesa, la única que empuja hacia
afuera. Los otros dos tiran hacia adentro: el peso proyectado de la colgante y
la tensión extra que exige su movimiento pendular —cuanto más rápido oscila o
gira $m_2$, más tensión arrastra a $m_1$ hacia el agujero. La dinámica radial es
el balance de ese tira y afloja.

**(e)** Si $m_2$ no está obligada a un plano vertical, su oscilación tiene su
propio acimut $\psi$ independiente del $\varphi$ de la mesa: el sistema pasa a
cuatro grados de libertad $(r,\varphi,\theta,\psi)$. En el agujero ideal sin
rozamiento la cuerda no transmite ningún torque acimutal, así que los dos giros
ni siquiera se acoplan —la única interacción entre las masas es radial. La
cantidad conservada adicional es el momento angular de la masa colgante
alrededor del eje vertical,

$$
J_z^{(2)}=m_2(l-r)^2\sin^2\theta\,\dot\psi
$$

y por la misma razón el de la mesa, $m_1r^2\dot\varphi$, se conserva por
separado también. El péndulo esférico colgante precesa con su momento angular
propio, como si la otra masa no existiera —solo la longitud variable $l-r$ los
mantiene hablando.

{{< /details >}}
