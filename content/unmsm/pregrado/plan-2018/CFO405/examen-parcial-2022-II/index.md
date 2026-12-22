---
title: "Mecánica Clásica I: examen parcial 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1IdwAu6UOVZAmewwq2UMQA2gJ2OUtH3FS/view"
date: 2026-12-22
draft: false
math: true
---

Duración: 3 horas.

## Problema 1

Una partícula de masa $m$ está en reposo en el origen. A partir de $t=0$, se
aplica una fuerza $F(t)=F_0e^{\gamma t}\cos(\omega t+\theta)$ a dicha partícula.
Siendo $\omega$, $\gamma$ constantes positivas y $\theta$ constante, determine
$v(t)$ y $x(t)$. Discutir sus resultados. (4 puntos)

{{< details "Solución" >}}
Escribimos la fuerza como la parte real de
$F_0e^{i\theta}e^{(\gamma+i\omega)t}$, con $\gamma+i\omega = \Omega
e^{i\delta}$:

$$\Omega = \sqrt{\gamma^2+\omega^2}, \qquad \delta = \arctan\frac{\omega}{\gamma}.$$

Integrar una vez divide por $\Omega e^{i\delta}$. Con $v(0)=0$:

$$v(t) = \frac{F_0}{m\Omega}\left[e^{\gamma t}\cos(\omega t+\theta-\delta) - \cos(\theta-\delta)\right].$$

Integramos otra vez, con $x(0)=0$:

$$x(t) = \frac{F_0}{m\Omega^2}\left[e^{\gamma t}\cos(\omega t+\theta-2\delta) - \cos(\theta-2\delta)\right] - \frac{F_0t}{m\Omega}\cos(\theta-\delta).$$

La velocidad y la posición oscilan con la frecuencia $\omega$ de la fuerza y su
amplitud crece como $e^{\gamma t}$. La velocidad va atrasada un ángulo $\delta$
respecto de la fuerza, y la posición $2\delta$. Para tiempos largos los términos
que vienen de las condiciones iniciales son despreciables.
{{< /details >}}

## Problema 2

Un paracaidista salta de un globo con una velocidad vertical $v_0>\sqrt{mg/b}$,
siendo $m$ la masa del paracaidista, $g$ la aceleración de la gravedad y $b$ el
coeficiente de proporcionalidad de la fuerza de resistencia del aire, supuesta
proporcional al cuadrado de la velocidad.

a) Determine la velocidad en función del tiempo. (2 puntos)

b) ¿Cuál es la velocidad terminal o límite? (1 punto)

c) Determine $x(t)$ a partir de la posición del salto. (1 punto)

{{< details "Solución" >}}
Medimos $x$ hacia abajo. Con $v_T=\sqrt{mg/b}$ la ecuación de movimiento es

$$\dot v = g\left(1-\frac{v^2}{v_T^2}\right).$$

**a)** Separamos variables e integramos desde $v_0$:

$$v(t) = v_T\,\frac{v_0+v_T\tanh(gt/v_T)}{v_T+v_0\tanh(gt/v_T)}.$$

Como $v_0>v_T$, el paracaidista frena desde el inicio.

**b)** Cuando $t\to\infty$ la tangente hiperbólica tiende a 1 y $v\to
v_T=\sqrt{mg/b}$.

**c)** Integramos la velocidad, con $x(0)=0$:

$$x(t) = \frac{m}{b}\ln\left[\cosh\frac{gt}{v_T}+\frac{v_0}{v_T}\sinh\frac{gt}{v_T}\right].$$
{{< /details >}}

## Problema 3

Una partícula de masa $m$ está sujeta a una fuerza cuya energía potencial es
$V(x)=ax^2-bx^3$, donde $a$ y $b$ son constantes positivas.

a) Determine la fuerza y esboce las gráficas de $F(x)$ y $V(x)$. (2 puntos)

b) La partícula inicia el movimiento en el origen con velocidad $v_0$. Demuestre
que si $|v_0|<v_c$, donde $v_c>0$ es una cierta velocidad crítica, la partícula
queda confinada en una región cerca del origen. Determine $v_c$. (2 puntos)

{{< details "Solución" >}}
**a)**

$$F(x) = -\frac{dV}{dx} = -2ax+3bx^2.$$

$F$ es una parábola que se abre hacia arriba y se anula en $x=0$ y en
$x_m=\dfrac{2a}{3b}$. $V$ tiene un mínimo en $x=0$ y un máximo en $x_m$. Vuelve
a ser cero en $x=a/b$ y después decrece sin límite. Para $x<0$ crece siempre.

**b)** La altura del máximo es

$$V(x_m) = \frac{4a^3}{27b^2}.$$

La energía es $E=\frac{1}{2}mv_0^2$, porque $V(0)=0$. Si $E<V(x_m)$, la
partícula no puede pasar el máximo por la derecha. Por la izquierda $V$ crece
sin límite y también hay un punto de retorno. La partícula oscila entre los dos.
La velocidad crítica cumple $\frac{1}{2}mv_c^2=V(x_m)$:

$$v_c = \sqrt{\frac{8a^3}{27mb^2}}.$$
{{< /details >}}

## Problema 4

Un oscilador armónico amortiguado, cuya frecuencia angular natural es
$\omega_0=15$ rad/s y cuyo coeficiente de amortiguamiento es $\gamma=9$ s⁻¹, se
encuentra inicialmente en reposo en la posición de equilibrio. En el instante
$t=0$ recibe un impulso que lo pone en movimiento con una velocidad inicial
$v_0=60$ cm/s. Para este sistema se pide:

a) Expresar la elongación del oscilador en función del tiempo. (2 puntos)

b) Calcular el máximo desplazamiento que experimenta el oscilador a partir de su
posición de equilibrio. (1 punto)

c) Calcular el tiempo que deberá transcurrir para que la amplitud de las
oscilaciones amortiguadas se reduzca a un 0,1 % del valor máximo anteriormente
calculado. (1 punto)

{{< details "Solución" >}}
Usamos la convención $\ddot x+2\gamma\dot x+\omega_0^2x=0$.

**a)** La frecuencia de las oscilaciones es
$\omega=\sqrt{\omega_0^2-\gamma^2}=\sqrt{225-81}=12$ rad/s. Con $x(0)=0$ y $\dot
x(0)=v_0$:

$$x(t) = \frac{v_0}{\omega}e^{-\gamma t}\sin\omega t = 5\,e^{-9t}\sin 12t\ \text{cm}.$$

**b)** El primer máximo cumple $\dot x=0$, es decir, $\tan
12t_m=\dfrac{12}{9}=\dfrac{4}{3}$. Entonces $t_m=0.0773$ s y $\sin
12t_m=\dfrac{4}{5}$:

$$x_{max} = 5\,e^{-0.695}\cdot\frac{4}{5} \approx 2.0\ \text{cm}.$$

**c)** La amplitud es $5e^{-9t}$ cm. Debe valer $0.001\,x_{max}=0.0020$ cm:

$$t = \frac{1}{9}\ln\frac{5}{0.0020} \approx 0.87\ \text{s}.$$
{{< /details >}}

## Problema 5

a) Si una partícula se mueve en una órbita circular bajo la acción de un campo
de fuerza central dirigido hacia el centro, demostrar que el valor de su
velocidad alrededor de la órbita debe ser constante. (2 puntos)

b) Una partícula describe el círculo $r=2a\cos\theta$, la componente de la
aceleración dirigida hacia el origen siempre es cero. Demostrar que la
componente transversal varía como $\csc^5\theta$. (2 puntos)

{{< details "Solución" >}}
**a)** La fuerza central no hace torque respecto del centro, así que
$mr^2\dot\theta$ es constante. En una órbita circular $r$ también es constante.
Entonces $\dot\theta$ es constante, y la rapidez $v=r\dot\theta$ también.

**b)** De $r=2a\cos\theta$ sale $\dot r=-2a\sin\theta\,\dot\theta$ y $\ddot
r=-2a\cos\theta\,\dot\theta^2-2a\sin\theta\,\ddot\theta$. La componente radial
de la aceleración es cero:

$$\ddot r-r\dot\theta^2 = -4a\cos\theta\,\dot\theta^2-2a\sin\theta\,\ddot\theta = 0 \quad\Rightarrow\quad \ddot\theta = -2\cot\theta\,\dot\theta^2.$$

Esta ecuación se integra: $\dot\theta = \dfrac{C}{\sin^2\theta}$, con $C$
constante. La componente transversal es

$$a_\theta = r\ddot\theta+2\dot r\dot\theta = -4a\dot\theta^2\left(\frac{\cos^2\theta}{\sin\theta}+\sin\theta\right) = -\frac{4a\dot\theta^2}{\sin\theta}.$$

Reemplazamos $\dot\theta$:

$$a_\theta = -4aC^2\csc^5\theta.$$
{{< /details >}}
