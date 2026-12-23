---
title: "Electromagnetismo II: examen final 2023-I"
layout: "exam"
exam: "Examen final"
semester: "2023-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1KSB1zD_8DVM_vmJkCuc4JZ5bx4oZDxa-/view"
date: 2026-12-22
draft: false
math: true
---

Resuelva cinco de las seis preguntas. Solo se permite el uso de calculadora y
tablas de integración.

## Problema 1

Considere un capacitor de placas paralelas circulares de radio $R$ y distancia
$d$ entre placas, como se muestra en la figura. El capacitor es alimentado por
hilos conductores conectados al centro de sus placas. La tensión de alimentación
varía en el tiempo en la forma

$$
V(t) = V_0\cos\omega t,
$$

donde $V_0$ es constante, $\omega$ es la frecuencia y $t$ el tiempo.

{{< svg src="capacitor.typ" alt="Capacitor de placas circulares de radio R separadas una distancia d, conectado por el centro de sus placas a una fuente V de t. El eje z es perpendicular a las placas." >}}

Los campos eléctrico y magnético generados entre las placas del capacitor pueden
ser escritos en coordenadas cilíndricas $(\rho,\varphi,z)$ como series en la
siguiente forma:

$$
\begin{aligned}
\vec{E} &= \left[E_0 + E_2(\rho,\omega) + \dots\right]\cos\omega t\;\hat{z} \\
\vec{B} &= \left[B_1(\rho,\omega) + B_3(\rho,\omega) + \dots\right]\sin\omega t\;\hat{\varphi}
\end{aligned}
$$

donde $E_n(\rho,\omega) = \omega^nE_n(\rho)$ y $B_n(\rho,\omega) =
\omega^nB_n(\rho)$, con $n = 1, 2, \dots$ Considerando los efectos de borde como
despreciables ($R \gg d$) y usando las ecuaciones de Maxwell:

1. Calcule $B_1(\rho)$, a partir de $E_0$, en función de $\rho$, $d$, $V_0$,
   $c$.
2. A partir de $B_1(\rho)$, obtenga $E_2(\rho)$ en función de $\rho$, $d$,
   $V_0$, $c$.
3. La solución analítica en el límite $R \gg d$ para el campo eléctrico en el
   interior del capacitor es $E =
   E_0J_0\!\left(\dfrac{\omega\rho}{c}\right)\cos\omega t$, donde $J_0(x)$ es la
   función de Bessel de primera especie y orden cero.
4. Explique, a la luz de las ecuaciones de Maxwell, el origen físico de los
   varios términos de las series para las soluciones de $\vec{E}$ y $\vec{B}$.

{{< details "Solución" >}}

El primer término es el campo del capacitor estático, $E_0 = V_0/d$, tomado en
la dirección $\hat{z}$.

**1.** Entre las placas no hay corriente de conducción. La ley de Ampère-Maxwell
en una circunferencia de radio $\rho$ da

$$
2\pi\rho\,B = \frac{1}{c^2}\,\pi\rho^2\,\frac{\partial}{\partial t}(E_0\cos\omega t)
= -\frac{\omega}{c^2}\,\pi\rho^2E_0\sin\omega t.
$$

El primer término de la serie es $B_1(\rho,\omega) = -\omega\rho V_0/(2c^2d)$,
es decir,

$$
B_1(\rho) = -\frac{\rho V_0}{2c^2d}.
$$

**2.** La componente $\varphi$ de la ley de Faraday es $\partial
E_z/\partial\rho = \partial B_\varphi/\partial t$. Entonces

$$
\frac{dE_2(\rho,\omega)}{d\rho} = \omega B_1(\rho,\omega) = -\frac{\omega^2\rho V_0}{2c^2d}.
$$

Fijamos la tensión en el centro de las placas, donde se conectan los hilos, así
que $E_2(0) = 0$:

$$
E_2(\rho) = -\frac{\rho^2V_0}{4c^2d}.
$$

**3.** El enunciado da la solución sin pedir un cálculo. Se puede comprobar que
coincide con la serie. Para $x$ pequeño, $J_0(x) = 1 - x^2/4 + x^4/64 - \dots$,
y con $x = \omega\rho/c$

$$
E_0J_0\!\left(\frac{\omega\rho}{c}\right)
= \frac{V_0}{d}\left(1 - \frac{\omega^2\rho^2}{4c^2} + \dots\right),
$$

cuyo segundo término es $\omega^2E_2(\rho)$. La función $J_0$ también es la
solución exacta de la ecuación de onda que resulta de combinar las leyes de
Faraday y Ampère-Maxwell:

$$
\frac{1}{\rho}\frac{d}{d\rho}\left(\rho\frac{dE}{d\rho}\right) + \frac{\omega^2}{c^2}E = 0.
$$

**4.** La tensión crea el campo $E_0$. Al variar en el tiempo, $E_0$ equivale a
una corriente de desplazamiento que produce $B_1$ (ley de Ampère-Maxwell). Ese
campo magnético variable induce $E_2$ (ley de Faraday). A su vez, $E_2$ produce
$B_3$, y así sucesivamente. Cada paso agrega una derivada en el tiempo, por eso
cada término tiene un factor $\omega$ más que el anterior. A frecuencias bajas,
$\omega\rho/c \ll 1$, basta el primer término de cada serie.

{{< /details >}}

## Problema 2

En el Sistema Internacional, las ecuaciones de Maxwell pueden ser escritas como

$$
\begin{aligned}
\text{(I)}\;& \nabla\cdot\vec{E} = \frac{\rho}{\epsilon_0} &
\text{(II)}\;& \nabla\cdot\vec{B} = 0 \\
\text{(III)}\;& \nabla\times\vec{E} = -\frac{\partial\vec{B}}{\partial t} &
\text{(IV)}\;& \nabla\times\vec{B} = \mu_0\vec{J} + \mu_0\epsilon_0\frac{\partial\vec{E}}{\partial t}
\end{aligned}
$$

1. A partir de las ecuaciones anteriores, deduzca las dos ecuaciones
   diferenciales acopladas para el potencial eléctrico $\phi(\vec{r},t)$ y para
   el vector potencial magnético $\vec{A}(\vec{r},t)$.
2. Sean $\square^2 = \nabla^2 - \mu_0\epsilon_0\dfrac{\partial^2}{\partial t^2}$
   y $\psi = \nabla\cdot\vec{A} + \mu_0\epsilon_0\dfrac{\partial\phi}{\partial
   t}$. Encuentre las expresiones para $K(\vec{r},t) = \square^2\phi +
   \dfrac{\partial\psi}{\partial t}$ y $\vec{\Gamma}(\vec{r},t) =
   \square^2\vec{A} - \nabla\psi$ en términos de $\rho$ y $\vec{J}$.
3. Demuestre que los potenciales $(\phi_1,\vec{A}_1)$ y $(\phi_2,\vec{A}_2)$
   producen los mismos campos $\vec{E}$ y $\vec{B}$ si $\phi_2 = \phi_1 -
   \dfrac{\partial f}{\partial t}$ y $\vec{A}_2 = \vec{A}_1 + \nabla f$, donde
   $f(\vec{r},t)$ es una función escalar arbitraria.

El examen original dice $\partial\phi/\partial t$ en la definición de $K$ y
"$\vec{E}$ y $\vec{E}$" en la parte 3. Aquí se corrigieron ambas erratas.

{{< details "Solución" >}}

**1.** De (II), $\vec{B} = \nabla\times\vec{A}$. Al reemplazar en (III), el
rotacional de $\vec{E} + \partial\vec{A}/\partial t$ es cero, así que

$$
\vec{E} = -\nabla\phi - \frac{\partial\vec{A}}{\partial t}.
$$

Reemplazando en (I):

$$
\nabla^2\phi + \frac{\partial}{\partial t}(\nabla\cdot\vec{A}) = -\frac{\rho}{\epsilon_0}.
$$

Reemplazando en (IV), con $\nabla\times(\nabla\times\vec{A}) =
\nabla(\nabla\cdot\vec{A}) - \nabla^2\vec{A}$:

$$
\nabla^2\vec{A} - \mu_0\epsilon_0\frac{\partial^2\vec{A}}{\partial t^2} - \nabla\left(\nabla\cdot\vec{A} + \mu_0\epsilon_0\frac{\partial\phi}{\partial t}\right)
= -\mu_0\vec{J}.
$$

**2.** Desarrollamos $K$. Los términos con $\partial^2\phi/\partial t^2$ se
cancelan:

$$
K = \nabla^2\phi - \mu_0\epsilon_0\frac{\partial^2\phi}{\partial t^2}
\;{+}\;\frac{\partial}{\partial t}(\nabla\cdot\vec{A})
\;{+}\;\mu_0\epsilon_0\frac{\partial^2\phi}{\partial t^2}
= -\frac{\rho}{\epsilon_0}.
$$

La segunda ecuación de la parte 1 es directamente $\vec{\Gamma} =
\square^2\vec{A} - \nabla\psi = -\mu_0\vec{J}$.

**3.** Para el campo magnético, el rotacional de un gradiente es cero:

$$
\vec{B}_2 = \nabla\times\vec{A}_1 + \nabla\times\nabla f = \vec{B}_1.
$$

Para el campo eléctrico, los términos con $f$ se cancelan:

$$
\vec{E}_2 = -\nabla\phi_1 + \nabla\frac{\partial f}{\partial t} - \frac{\partial\vec{A}_1}{\partial t} - \frac{\partial}{\partial t}\nabla f = \vec{E}_1.
$$

{{< /details >}}

## Problema 3

Considerando una onda electromagnética en el vacío

$$
\begin{aligned}
\vec{E}(x,y,z,t) &= \vec{E}_0(x,y)\,e^{i(kz-\omega t)} \\
\vec{B}(x,y,z,t) &= \vec{B}_0(x,y)\,e^{i(kz-\omega t)}
\end{aligned}
$$

determine una relación entre $\vec{E}_0$ y $\vec{B}_0$.

{{< details "Solución" >}}

Sobre estos campos, $\partial/\partial t \to -i\omega$ y $\nabla \to \nabla_t +
ik\,\hat{z}$, donde $\nabla_t = \hat{x}\,\partial_x + \hat{y}\,\partial_y$. La
ley de Faraday, $\nabla\times\vec{E} = -\partial\vec{B}/\partial t$, queda

$$
\nabla_t\times\vec{E}_0 + ik\,\hat{z}\times\vec{E}_0 = i\omega\vec{B}_0.
$$

Despejando:

$$
\vec{B}_0 = \frac{k}{\omega}\,\hat{z}\times\vec{E}_0 - \frac{i}{\omega}\,\nabla_t\times\vec{E}_0.
$$

De la misma forma, la ley de Ampère-Maxwell sin corrientes da la relación
inversa:

$$
\vec{E}_0 = -\frac{c^2k}{\omega}\,\hat{z}\times\vec{B}_0 + \frac{ic^2}{\omega}\,\nabla_t\times\vec{B}_0.
$$

Si la onda es plana, $\vec{E}_0$ no depende de $x$ ni de $y$ y es transversal.
Entonces $\omega = ck$ y queda la relación conocida $\vec{B}_0 =
\hat{z}\times\vec{E}_0/c$: los campos son perpendiculares entre sí y a la
dirección de propagación.

{{< /details >}}

## Problema 4

Un carrito de masa $m$ se desplaza con velocidad $v_0\,\hat{x}$ hasta llegar a
una región en que existe un campo magnético uniforme, que empieza en $x = 0$.

1. Si el carrito posee solamente una resistencia $R$ (figura a), encuentre la
   velocidad del carrito como función del tiempo.
2. Si el carrito posee una resistencia $R$ y un condensador $C$ inicialmente
   descargado (figura b), encuentre la velocidad del carrito como función del
   tiempo y la carga del condensador en el tiempo.

{{< svg src="../examen-final-2022-I/carrito-r.typ" alt="Figura a: carrito con un circuito de altura a y resistencia R que entra a una región con campo magnético uniforme B0 en la dirección z." >}}

{{< svg src="../examen-final-2022-I/carrito-rc.typ" alt="Figura b: el mismo carrito con una resistencia R en el lado superior y un condensador C en el lado izquierdo." >}}

En ninguno de los dos casos considere el campo magnético producido por la
corriente en el circuito, por ser mucho menor al campo externo constante.
Suponga que el carrito es muy largo, por lo que no debe preocuparse de lo que
ocurre una vez que entra entero al campo.

Este problema se repite del
[examen final 2022-I](../examen-final-2022-i/#problema-1), donde está resuelto.

## Problema 5

Un cable coaxial, como se muestra en la figura, está formado por un núcleo
conductor macizo de radio $a$ y una cubierta metálica de radio $b$ ($a < b$).
Por el cilindro interno circula una corriente total $I$ distribuida
uniformemente por todo el volumen, en tanto que por la cubierta externa circula
una corriente $-I$. El dieléctrico entre los metales es ideal.

{{< svg src="../examen-final-2022-I/coaxial.typ" alt="Cable coaxial de longitud h: el núcleo lleva una densidad de corriente J y la cubierta una corriente superficial K en sentido opuesto." >}}

1. Determine la energía magnética almacenada por unidad de longitud.
2. Determine el coeficiente de autoinducción por unidad de longitud del cable
   coaxial.

Este problema se repite del
[examen final 2022-I](../examen-final-2022-i/#problema-4), donde está resuelto.

## Problema 6

Considere un sistema cuyos vectores campo eléctrico y magnético son dados por

$$
\vec{E} = (hx + pxyt,\; 0,\; 0),
\qquad
\vec{B} = (ay,\; 0,\; bxt^2),
$$

donde $h$, $p$, $a$, $b$ son constantes y $(x,y,z)$ denotan coordenadas
cartesianas. Usando las ecuaciones de Maxwell, determine:

1. La densidad de carga del sistema.
2. El vector densidad de corriente $\vec{J}$ del sistema.

Este problema se repite del
[examen final 2022-I](../examen-final-2022-i/#problema-5), donde está resuelto.
