---
title: "Mecánica Clásica II: problemas para el examen, 2018-II (Tovar)"
layout: "exam"
exam: "Problemas para el examen (Tovar)"
semester: "2018-II"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1vHhR1Hli-Gu0Z2NNYeGS986od10k771E/view"
date: 2026-12-22
draft: false
math: true
---

Lista de 79 problemas para preparar el examen del ciclo 2018-II. Los enunciados
conservan el orden y las secciones de la lista. Donde la fórmula impresa tiene
una errata, una nota lo indica.

## Sistemas de coordenadas

### Problema 1

Obtenga las expresiones para los vectores de la base local de las coordenadas
polares y cilíndricas en función de la base de las coordenadas cartesianas.

{{< details "Solución" >}}

Cada vector de la base local es la derivada de $\vec r$ respecto de su
coordenada, dividida entre su módulo. En cilíndricas, $\vec
r=\rho\cos\varphi\,\hat x+\rho\operatorname{sen}\varphi\,\hat y+z\,\hat z$, y
resulta:

$$
\hat\rho=\cos\varphi\,\hat x+\operatorname{sen}\varphi\,\hat y,\qquad \hat\varphi=-\operatorname{sen}\varphi\,\hat x+\cos\varphi\,\hat y,\qquad \hat z=\hat z
$$

Las polares son el caso $z=0$, con los dos primeros vectores.

{{< /details >}}

### Problema 2

Obtenga la expresión para la base local de las coordenadas esféricas, en función
de la base de las coordenadas cartesianas.

{{< details "Solución" >}}

Se deriva $\vec r=r(\operatorname{sen}\theta\cos\varphi\,\hat
x+\operatorname{sen}\theta\operatorname{sen}\varphi\,\hat y+\cos\theta\,\hat
z)$. Los módulos de las derivadas son $1$, $r$ y $r\operatorname{sen}\theta$:

$$
\begin{aligned}\hat r&=\operatorname{sen}\theta\cos\varphi\,\hat x+\operatorname{sen}\theta\operatorname{sen}\varphi\,\hat y+\cos\theta\,\hat z\\ \hat\theta&=\cos\theta\cos\varphi\,\hat x+\cos\theta\operatorname{sen}\varphi\,\hat y-\operatorname{sen}\theta\,\hat z\\ \hat\varphi&=-\operatorname{sen}\varphi\,\hat x+\cos\varphi\,\hat y\end{aligned}
$$

{{< /details >}}

### Problema 3

Obtenga por medio de la derivación directa la expresión para el vector velocidad
en coordenadas polares y cilíndricas.

{{< details "Solución" >}}

De la base local del [problema 1](#problema-1) se obtiene
$\dot{\hat\rho}=\dot\varphi\,\hat\varphi$. Entonces, con $\vec
r=\rho\,\hat\rho+z\,\hat z$:

$$
\vec v=\dot\rho\,\hat\rho+\rho\dot\varphi\,\hat\varphi+\dot z\,\hat z
$$

En polares falta el último término.

{{< /details >}}

### Problema 4

Obtenga por medio de la derivación directa la expresión para el vector velocidad
en coordenadas polares y esféricas.

{{< details "Solución" >}}

En esféricas $\vec r=r\,\hat r$. Al derivar la base local del
[problema 2](#problema-2) se obtiene $\dot{\hat
r}=\dot\theta\,\hat\theta+\operatorname{sen}\theta\,\dot\varphi\,\hat\varphi$, y
por lo tanto:

$$
\vec v=\dot r\,\hat r+r\dot\theta\,\hat\theta+r\operatorname{sen}\theta\,\dot\varphi\,\hat\varphi
$$

En polares, $\vec v=\dot\rho\,\hat\rho+\rho\dot\varphi\,\hat\varphi$.

{{< /details >}}

### Problema 5

Obtenga la expresión que determina la base local y el vector velocidad $\mathbf
v$ de un punto en coordenadas parabólicas $(\xi,\eta,\varphi)$.

$$
\rho=\sqrt{\xi\eta},\quad z=\frac12(\xi-\eta),\quad \varphi=\varphi
$$

{{< details "Solución" >}}

Con $\vec r=\rho\,\hat\rho+z\,\hat z$, las derivadas respecto de cada coordenada
son:

$$
\frac{\partial\vec r}{\partial\xi}=\frac12\left(\sqrt{\frac{\eta}{\xi}}\,\hat\rho+\hat z\right),\qquad \frac{\partial\vec r}{\partial\eta}=\frac12\left(\sqrt{\frac{\xi}{\eta}}\,\hat\rho-\hat z\right),\qquad \frac{\partial\vec r}{\partial\varphi}=\sqrt{\xi\eta}\,\hat\varphi
$$

Sus módulos son los factores de escala:

$$
h_\xi=\frac12\sqrt{\frac{\xi+\eta}{\xi}},\qquad h_\eta=\frac12\sqrt{\frac{\xi+\eta}{\eta}},\qquad h_\varphi=\sqrt{\xi\eta}
$$

Al dividir se obtiene la base local, que es ortogonal:

$$
\hat\xi=\frac{\sqrt\eta\,\hat\rho+\sqrt\xi\,\hat z}{\sqrt{\xi+\eta}},\qquad \hat\eta=\frac{\sqrt\xi\,\hat\rho-\sqrt\eta\,\hat z}{\sqrt{\xi+\eta}}
$$

La velocidad es:

$$
\vec v=\frac12\sqrt{\frac{\xi+\eta}{\xi}}\,\dot\xi\,\hat\xi+\frac12\sqrt{\frac{\xi+\eta}{\eta}}\,\dot\eta\,\hat\eta+\sqrt{\xi\eta}\,\dot\varphi\,\hat\varphi
$$

{{< /details >}}

### Problema 6

Obtenga la expresión que determina la base local y el vector velocidad $\mathbf
v$ de un punto en coordenadas elípticas $(u,v)$.

$$
x=a\cosh u\cos v,\quad y=a\operatorname{senh} u\operatorname{sen} v,\quad (a=\text{const})
$$

{{< details "Solución" >}}

Las dos derivadas tienen el mismo módulo:

$$
h=a\sqrt{\operatorname{senh}^2u+\operatorname{sen}^2v}
$$

La base local y la velocidad son:

$$
\begin{aligned}\hat u&=\frac ah\left(\operatorname{senh} u\cos v\,\hat x+\cosh u\operatorname{sen} v\,\hat y\right)\\ \hat v&=\frac ah\left(-\cosh u\operatorname{sen} v\,\hat x+\operatorname{senh} u\cos v\,\hat y\right)\\ \vec v&=h\left(\dot u\,\hat u+\dot v\,\hat v\right)\end{aligned}
$$

{{< /details >}}

## Formalismo de Lagrange

### Problema 7

Escriba el lagrangiano y las ecuaciones de Lagrange para un punto material que
se desplaza en un campo potencial $U(\mathbf r,t)$, utilizando como coordenadas
generalizadas las coordenadas parabólicas $(\xi,\eta,\varphi)$.

$$
\rho=\sqrt{\xi\eta},\quad z=\frac12(\xi-\eta),\quad \varphi=\varphi
$$

{{< details "Solución" >}}

Con la velocidad del [problema 5](#problema-5):

$$
\mathcal L=\frac m8(\xi+\eta)\left(\frac{\dot\xi^2}{\xi}+\frac{\dot\eta^2}{\eta}\right)+\frac m2\,\xi\eta\,\dot\varphi^2-U(\xi,\eta,\varphi,t)
$$

Las ecuaciones de Lagrange son:

$$
\begin{aligned}\frac{d}{dt}\left[\frac m4\,\frac{\xi+\eta}{\xi}\,\dot\xi\right]&=\frac m8\left(\frac{\dot\eta^2}{\eta}-\frac{\eta\,\dot\xi^2}{\xi^2}\right)+\frac m2\,\eta\dot\varphi^2-\frac{\partial U}{\partial\xi}\\[1ex] \frac{d}{dt}\left[\frac m4\,\frac{\xi+\eta}{\eta}\,\dot\eta\right]&=\frac m8\left(\frac{\dot\xi^2}{\xi}-\frac{\xi\,\dot\eta^2}{\eta^2}\right)+\frac m2\,\xi\dot\varphi^2-\frac{\partial U}{\partial\eta}\\[1ex] \frac{d}{dt}\left[m\,\xi\eta\,\dot\varphi\right]&=-\frac{\partial U}{\partial\varphi}\end{aligned}
$$

{{< /details >}}

### Problema 8

Escriba el lagrangiano y las ecuaciones de Lagrange para un punto material que
se desplaza en un campo potencial $U(\mathbf r,t)$, utilizando como coordenadas
generalizadas las coordenadas elípticas $(u,v)$.

$$
x=a\cosh u\cos v,\quad y=a\operatorname{senh} u\operatorname{sen} v,\quad (a=\text{const})
$$

{{< details "Solución" >}}

Con la velocidad del [problema 6](#problema-6):

$$
\mathcal L=\frac{ma^2}{2}\left(\operatorname{senh}^2u+\operatorname{sen}^2v\right)\left(\dot u^2+\dot v^2\right)-U(u,v,t)
$$

Las ecuaciones de Lagrange son:

$$
\begin{aligned}ma^2\frac{d}{dt}\left[(\operatorname{senh}^2u+\operatorname{sen}^2v)\,\dot u\right]&=ma^2\operatorname{senh} u\cosh u\,(\dot u^2+\dot v^2)-\frac{\partial U}{\partial u}\\[1ex] ma^2\frac{d}{dt}\left[(\operatorname{senh}^2u+\operatorname{sen}^2v)\,\dot v\right]&=ma^2\operatorname{sen} v\cos v\,(\dot u^2+\dot v^2)-\frac{\partial U}{\partial v}\end{aligned}
$$

{{< /details >}}

### Problema 9

Obtenga la expresión para las componentes de la fuerza generalizada $Q_i$ de un
punto material en coordenadas parabólicas $(\xi,\eta,\varphi)$.

$$
\rho=\sqrt{\xi\eta},\quad z=\frac12(\xi-\eta),\quad \varphi=\varphi
$$

{{< details "Solución" >}}

Por definición, $Q_i=\vec F\cdot\partial\vec r/\partial q_i$. Con las derivadas
del [problema 5](#problema-5) y las componentes cilíndricas de la fuerza:

$$
Q_\xi=\frac12\left(\sqrt{\frac\eta\xi}\,F_\rho+F_z\right),\qquad Q_\eta=\frac12\left(\sqrt{\frac\xi\eta}\,F_\rho-F_z\right),\qquad Q_\varphi=\sqrt{\xi\eta}\,F_\varphi
$$

{{< /details >}}

### Problema 10

Obtenga la expresión para las componentes de la fuerza generalizada $Q_i$ de un
punto material en coordenadas elípticas $(u,v)$.

$$
x=a\cosh u\cos v,\quad y=a\operatorname{senh} u\operatorname{sen} v,\quad (a=\text{const})
$$

{{< details "Solución" >}}

Con $Q_i=\vec F\cdot\partial\vec r/\partial q_i$:

$$
\begin{aligned}Q_u&=a\left(F_x\operatorname{senh} u\cos v+F_y\cosh u\operatorname{sen} v\right)\\ Q_v&=a\left(-F_x\cosh u\operatorname{sen} v+F_y\operatorname{senh} u\cos v\right)\end{aligned}
$$

{{< /details >}}

### Problema 11

Un sistema se describe por el lagrangiano

$$
\mathcal L=e^{\beta t/m}\left(\frac{m\dot x^2}{2}-U(x)\right)
$$

Demostrar que su ecuación de movimiento coincide con la ecuación del movimiento
unidimensional de una partícula de masa $m$ en el campo potencial $U(x)$ bajo la
acción de la fuerza de resistencia $\mathbf F_{res}=-\beta\mathbf v$.

{{< details "Solución" >}}

El momento es $\partial\mathcal L/\partial\dot x=e^{\beta t/m}m\dot x$. La
ecuación de Lagrange queda:

$$
e^{\beta t/m}\left(m\ddot x+\beta\dot x\right)=-e^{\beta t/m}\,\frac{dU}{dx}
$$

El factor exponencial nunca se anula. Al cancelarlo se obtiene la ecuación de
Newton con resistencia:

$$
m\ddot x=-\frac{dU}{dx}-\beta\dot x
$$

{{< /details >}}

### Problema 12

Demostrar que la ecuación de movimiento de un oscilador unidimensional con
lagrangiano

$$
\mathcal L=\frac{m\dot x^2}{2}-\frac{kx^2}{2}
$$

bajo la acción de fuerza de resistencia viscosa $\mathbf F_{res}=-\beta\mathbf
v$, coincide con la ecuación de movimiento del sistema sin disipación, cuyo
lagrangiano es:

$$
\mathcal L=e^{\beta t/m}\left[\frac{m\dot x^2}{2}+\frac{\beta x\dot x}{2}-\frac12\left(k-\frac{\beta^2}{2m}\right)x^2\right]
$$

{{< details "Solución" >}}

Las derivadas del segundo lagrangiano son:

$$
\begin{aligned}\frac{d}{dt}\frac{\partial\mathcal L}{\partial\dot x}&=e^{\beta t/m}\left[m\ddot x+\frac{3\beta}{2}\dot x+\frac{\beta^2}{2m}x\right]\\[1ex] \frac{\partial\mathcal L}{\partial x}&=e^{\beta t/m}\left[\frac\beta2\dot x-kx+\frac{\beta^2}{2m}x\right]\end{aligned}
$$

Al igualarlas se cancelan los términos con $\beta^2$ y queda la ecuación del
oscilador con resistencia:

$$
m\ddot x+\beta\dot x+kx=0
$$

{{< /details >}}

### Problema 13

Demostrar que el sistema con lagrangiano

$$
\mathcal L=\frac{\dot x+\gamma x}{\omega x}\arctan\left(\frac{\dot x+\gamma x}{\omega x}\right)-\frac12\ln\left((\dot x+\gamma x)^2+\omega^2x^2\right)
$$

donde $\gamma$ y $\omega$ son coeficientes dimensionales, es equivalente al
oscilador lineal armónico con resistencia viscosa, cuya ecuación de movimiento
es:

$$
\ddot x+2\gamma\dot x+(\gamma^2+\omega^2)x=0
$$

{{< details "Solución" >}}

Sea $w=(\dot x+\gamma x)/(\omega x)$. Entonces $\mathcal L=w\arctan
w-\frac12\ln(1+w^2)-\ln(\omega x)$, y su derivada respecto de $w$ es solo
$\arctan w$. Además $\partial w/\partial\dot x=1/(\omega x)$ y $\partial
w/\partial x=-\dot x/(\omega x^2)$. Por lo tanto:

$$
\frac{\partial\mathcal L}{\partial\dot x}=\frac{\arctan w}{\omega x},\qquad \frac{\partial\mathcal L}{\partial x}=-\frac{\dot x\arctan w}{\omega x^2}-\frac1x
$$

Al derivar el momento respecto del tiempo, el término con $\arctan w$ aparece en
los dos lados y se cancela. Queda:

$$
\frac{\dot w}{\omega(1+w^2)}=-1,\qquad \dot w=\frac{\ddot x\,x-\dot x^2}{\omega x^2}
$$

Se reemplaza $w$ y se multiplica por $\omega^2x^2(1+w^2)=(\dot x+\gamma
x)^2+\omega^2x^2$:

$$
\ddot x\,x-\dot x^2=-(\dot x+\gamma x)^2-\omega^2x^2
$$

Se cancela $\dot x^2$ y se divide entre $x$:

$$
\ddot x+2\gamma\dot x+(\gamma^2+\omega^2)x=0
$$

{{< /details >}}

## Integrales de movimiento (formalismo de Lagrange)

### Problema 14

Una partícula de masa $m$ se mueve en el campo de la Tierra por la curva
$y=a/x+bx$ $(a\gt0,\ b\gt0)$, ubicada en el plano vertical $(\mathbf g=-g\hat
e_y)$. Escriba el lagrangiano y la ecuación de movimiento. Halle la ley de
movimiento en cuadraturas.

{{< details "Solución" >}}

Sobre la curva $\dot y=(b-a/x^2)\,\dot x$. Entonces:

$$
\mathcal L=\frac m2\left[1+\left(b-\frac a{x^2}\right)^2\right]\dot x^2-mg\left(\frac ax+bx\right)
$$

La ecuación de movimiento es:

$$
\left[1+\left(b-\frac a{x^2}\right)^2\right]\ddot x+\frac{2a}{x^3}\left(b-\frac a{x^2}\right)\dot x^2+g\left(b-\frac a{x^2}\right)=0
$$

El lagrangiano no depende del tiempo, así que la energía $E$ se conserva. Al
despejar $\dot x$ e integrar:

$$
t-t_0=\pm\sqrt{\frac m2}\int\sqrt{\frac{1+(b-a/x^2)^2}{E-mg(a/x+bx)}}\;dx
$$

{{< /details >}}

### Problema 15

Construya la expresión para la energía generalizada y la ecuación de movimiento
para un sistema unidimensional descrito por el lagrangiano

$$
\mathcal L=\frac{m\dot x^2}{2}+ae^{-\gamma t}(\dot x-\gamma x)-\frac{kx^2}{2},\quad (a,\gamma=\text{const})
$$

Halle de ser posible las integrales de movimiento.

{{< details "Solución" >}}

La energía generalizada es $h=\dot x\,\partial\mathcal L/\partial\dot x-\mathcal
L$:

$$
h=\frac{m\dot x^2}{2}+\frac{kx^2}{2}+a\gamma e^{-\gamma t}x
$$

Depende del tiempo de forma explícita y no se conserva. El término con $a$ es
una derivada total, $\frac{d}{dt}(ae^{-\gamma t}x)$, así que no cambia la
ecuación de movimiento:

$$
m\ddot x+kx=0
$$

Es un oscilador armónico, y su integral de movimiento es:

$$
E=\frac{m\dot x^2}{2}+\frac{kx^2}{2}
$$

{{< /details >}}

### Problema 16

Construya la expresión para la energía generalizada y la ecuación de movimiento
para un sistema unidimensional descrito por el lagrangiano

$$
\mathcal L=\frac{m\dot x^2}{2}+a\left(\dot x\operatorname{sen}\Omega t+x\Omega\cos\Omega t\right)-\frac{kx^2}{2},\quad (\Omega=\text{const})
$$

Halle de ser posible las integrales de movimiento.

{{< details "Solución" >}}

La energía generalizada es:

$$
h=\frac{m\dot x^2}{2}+\frac{kx^2}{2}-a\Omega x\cos\Omega t
$$

El término con $a$ es la derivada total $\frac{d}{dt}(ax\operatorname{sen}\Omega
t)$. La ecuación de movimiento es $m\ddot x+kx=0$. La cantidad $h$ no se
conserva; la integral de movimiento es $E=\frac12m\dot x^2+\frac12kx^2$.

{{< /details >}}

### Problema 17

Halle la ley de movimiento en cuadraturas para el sistema con lagrangiano
$(b=\text{const})$

$$
\mathcal L=\frac12\left(\dot x^2+\dot y^2\right)+b\dot x\operatorname{sen} x-\frac12\omega_0^2x
$$

{{< details "Solución" >}}

El término $b\dot x\operatorname{sen} x$ es la derivada total de $-b\cos x$ y no
influye en el movimiento. La coordenada $y$ es cíclica y el lagrangiano no
depende del tiempo. Hay dos integrales de movimiento:

$$
p_y=\dot y,\qquad E=\frac12\left(\dot x^2+\dot y^2\right)+\frac12\omega_0^2x
$$

La ley de movimiento en cuadraturas es:

$$
y=p_yt+y_0,\qquad t-t_0=\pm\int\frac{dx}{\sqrt{2E-p_y^2-\omega_0^2x}}
$$

Con el potencial impreso, lineal en $x$, la integral es inmediata:
$x=x_0+v_0t-\frac14\omega_0^2t^2$. Si el último término fuera
$\frac12\omega_0^2x^2$, el mismo método daría
$x=A\operatorname{sen}(\omega_0t+\alpha)$.

{{< /details >}}

### Problema 18

Una cuenta de masa $m$ desliza sin fricción bajo la acción de la gravedad por un
alambre circular de radio $R$. El alambre gira con velocidad constante $\Omega$
alrededor de su diámetro vertical. a) Escriba el lagrangiano y las ecuaciones de
movimiento. b) Halle los puntos de equilibrio y su estabilidad. c) Halle la
frecuencia de las pequeñas vibraciones alrededor de los puntos de equilibrio
estables.

{{< details "Solución" >}}

**a)** Sea $\theta$ el ángulo medido desde el punto más bajo.

$$
\mathcal L=\frac{mR^2}{2}\left(\dot\theta^2+\Omega^2\operatorname{sen}^2\theta\right)+mgR\cos\theta
$$

$$
\ddot\theta=\operatorname{sen}\theta\left(\Omega^2\cos\theta-\frac gR\right)
$$

**b)** El equilibrio pide $\ddot\theta=0$. Los puntos son:

- $\theta=0$: estable si $\Omega^2\le g/R$, inestable si $\Omega^2\gt g/R$.
- $\theta=\pi$: siempre inestable.
- $\cos\theta_0=g/(R\Omega^2)$: existe solo si $\Omega^2\gt g/R$, y es estable.

**c)** Se linealiza la ecuación alrededor de cada punto estable:

$$
\omega^2=\frac gR-\Omega^2\quad(\theta=0),\qquad \omega^2=\Omega^2\operatorname{sen}^2\theta_0=\Omega^2-\frac{g^2}{R^2\Omega^2}\quad(\theta=\theta_0)
$$

Si $\Omega^2=g/R$, la fuerza de restitución en $\theta=0$ es cúbica y la
frecuencia depende de la amplitud.

{{< /details >}}

### Problema 19

Sea un lagrangiano dado por

$$
L=e^{-x^2-\dot x^2}+2\dot xe^{-x}\int_0^{\dot x}e^{-y^2}dy
$$

Encuentre las ecuaciones de movimiento. ¿A qué sistema físico es equivalente el
lagrangiano anterior?

**Nota:** en el segundo término la lista imprime $e^{-x}$. El lagrangiano que
equivale a un sistema conocido lleva $e^{-x^2}$, y así se resuelve aquí.

{{< details "Solución" >}}

Sea $I=\int_0^{\dot x}e^{-y^2}dy$. En $\partial L/\partial\dot x$ se cancelan
los términos con $\dot x\,e^{-x^2-\dot x^2}$:

$$
\frac{\partial L}{\partial\dot x}=2e^{-x^2}I,\qquad \frac{\partial L}{\partial x}=-2xe^{-x^2-\dot x^2}-4x\dot xe^{-x^2}I
$$

$$
\frac{d}{dt}\frac{\partial L}{\partial\dot x}=-4x\dot xe^{-x^2}I+2e^{-x^2-\dot x^2}\,\ddot x
$$

Al igualar queda:

$$
\ddot x+x=0
$$

Es un oscilador armónico de frecuencia 1.

{{< /details >}}

### Problema 20

Una partícula de masa $m$ se mueve por la acción de la gravedad en la superficie
de un paraboloide cuya ecuación viene dada por

$$
x^2+y^2=ax
$$

Usando los multiplicadores de Lagrange, encuentre el lagrangiano y las
ecuaciones de movimiento. Demuestre que una posible trayectoria de la partícula
es un círculo en el plano $z=h$. Halle las condiciones para que esta trayectoria
tenga lugar.

**Nota:** la ecuación impresa es la de un cilindro. Para un paraboloide debe ser
$x^2+y^2=az$, y así se resuelve aquí.

{{< details "Solución" >}}

En cilíndricas la ligadura es $\rho^2-az=0$. Con el multiplicador $\lambda$:

$$
\mathcal L=\frac m2\left(\dot\rho^2+\rho^2\dot\varphi^2+\dot z^2\right)-mgz+\lambda\left(\rho^2-az\right)
$$

Las ecuaciones de movimiento son:

$$
m\ddot\rho-m\rho\dot\varphi^2=2\lambda\rho,\qquad \frac{d}{dt}\left(m\rho^2\dot\varphi\right)=0,\qquad m\ddot z=-mg-\lambda a
$$

Se prueba la solución $z=h$. Entonces $\rho=\sqrt{ah}$ es constante, y la
tercera ecuación da $\lambda=-mg/a$. La primera queda
$-m\rho\dot\varphi^2=-2mg\rho/a$, es decir:

$$
\dot\varphi=\sqrt{\frac{2g}{a}}
$$

El círculo es posible si la partícula parte de $z=h$ con velocidad horizontal,
tangente al círculo, de módulo $v=\rho\dot\varphi=\sqrt{2gh}$. La velocidad
angular no depende de $h$.

{{< /details >}}

### Problema 21

Una varilla rígida de masa despreciable y longitud $L$ está sujeta por uno de
sus extremos, punto $O$, alrededor del cual puede oscilar libremente en un plano
vertical. Una masa $M_1$ está fija del otro extremo. Una cuenta de masa $M_2$
puede deslizarse sin rozamiento a lo largo de la varilla bajo la acción de la
gravedad y de la acción de un muelle de constante $k$ y longitud natural $l_0$
que está sujeto en $O$.

- a) Escriba y describa las ligaduras. ¿Cuántos grados de libertad hay?
  Encuentre coordenadas generalizadas convenientes.
- b) ¿Cuáles son las fuerzas activas? Encuentre sus componentes generalizadas.
- c) Halle las ecuaciones de movimiento.
- d) Encuentre las de reacción de ligaduras.

{{< img src="varilla.png" alt="Varilla inclinada que cuelga del punto O. Un muelle une O con la cuenta M2, que desliza por la varilla. La masa M1 está en el extremo inferior." >}}

{{< details "Solución" >}}

**a)** Las dos masas se mueven en un plano, con cuatro coordenadas. Hay dos
ligaduras holónomas y que no dependen del tiempo: $M_1$ está a distancia $L$ de
$O$, y $M_2$ está sobre la recta que une $O$ con $M_1$. Quedan dos grados de
libertad. Las coordenadas convenientes son el ángulo $\theta$ de la varilla con
la vertical y la distancia $r$ de $O$ a $M_2$.

**b)** Las fuerzas activas son los dos pesos y la fuerza del muelle. Sus
componentes generalizadas son:

$$
Q_\theta=-(M_1L+M_2r)\,g\operatorname{sen}\theta,\qquad Q_r=M_2g\cos\theta-k(r-l_0)
$$

**c)** El lagrangiano es:

$$
\mathcal L=\frac{M_1L^2+M_2r^2}{2}\,\dot\theta^2+\frac{M_2}{2}\,\dot r^2+(M_1L+M_2r)\,g\cos\theta-\frac k2(r-l_0)^2
$$

$$
\begin{aligned}(M_1L^2+M_2r^2)\,\ddot\theta+2M_2r\dot r\dot\theta+(M_1L+M_2r)\,g\operatorname{sen}\theta&=0\\ M_2\ddot r-M_2r\dot\theta^2-M_2g\cos\theta+k(r-l_0)&=0\end{aligned}
$$

**d)** Las reacciones salen de la ecuación de Newton de cada masa, en las
direcciones radial y transversal. La varilla empuja a $M_2$ solo de forma
transversal, con $N_2$. Sobre $M_1$ actúan la tensión $T$ hacia $O$ y la fuerza
transversal $N_1$:

$$
\begin{aligned}N_2&=M_2\left(r\ddot\theta+2\dot r\dot\theta+g\operatorname{sen}\theta\right)\\ T&=M_1\left(L\dot\theta^2+g\cos\theta\right)\\ N_1&=M_1\left(L\ddot\theta+g\operatorname{sen}\theta\right)\end{aligned}
$$

Como la varilla no tiene masa, el momento total sobre ella es nulo:
$N_1L+N_2r=0$. Esta condición es la ecuación de $\theta$ de la parte c.

{{< /details >}}

### Problema 22

Una superficie de revolución hiperbólica descrita por la ecuación $z=a^2/r$,
donde $OZ$ apunta verticalmente hacia abajo y donde $r,\phi,z$ son coordenadas
cilíndricas. La superficie es perfectamente lisa. Una partícula puntual de masa
$m$ se desliza en el interior de la superficie. a) Dibuje todas las fuerzas que
actúan sobre la partícula. ¿Cuáles son las fuerzas activas y las de ligadura?
Clasifique las ligaduras. b) Demuestre que las ecuaciones de movimiento vienen
dadas por

$$
r^2\dot\phi=h,\qquad \frac m2\left(\dot r^2+r\dot\phi^2+\dot z\right)-mgz=E
$$

donde $E$ y $h$ son constantes. c) Si inicialmente la velocidad de la partícula
solo tiene la componente horizontal $a\omega$ y se encuentra en la superficie a
una altura $z$ debajo de $O$, deduzca la ecuación de movimiento que solo
contenga $z$ y $\dot z$. Demuestre que el movimiento será circular si
$a\omega=g$ y que de no ser así, la partícula sube o baja, dependiendo del signo
de $a\omega-g$.

**Nota:** en la energía deben ir $r^2\dot\phi^2$ y $\dot z^2$. La condición
$a\omega=g$ tampoco tiene las unidades correctas: compara una velocidad con una
aceleración. La solución obtiene la condición correcta.

{{< details "Solución" >}}

**a)** La fuerza activa es el peso $m\vec g$, hacia abajo. La fuerza de ligadura
es la normal a la superficie, que no trabaja porque la superficie es lisa y
fija. La ligadura $zr-a^2=0$ es holónoma y no depende del tiempo.

**b)** El lagrangiano es $\mathcal L=\frac m2(\dot r^2+r^2\dot\phi^2+\dot
z^2)+mgz$, con $z=a^2/r$. La coordenada $\phi$ es cíclica, así que
$r^2\dot\phi=h$. El tiempo no aparece, así que se conserva la energía:

$$
\frac m2\left(\dot r^2+r^2\dot\phi^2+\dot z^2\right)-mgz=E
$$

**c)** Sea $z_0$ la altura inicial y $v_0=a\omega$. De $r=a^2/z$ salen $\dot
r=-a^2\dot z/z^2$ y $h=a^2v_0/z_0$. Entonces $r\dot\phi=h/r=v_0z/z_0$, y la
energía queda solo con $z$ y $\dot z$:

$$
\frac12\left(1+\frac{a^4}{z^4}\right)\dot z^2+\frac{a^2\omega^2}{2}\left(\frac{z^2}{z_0^2}-1\right)-g(z-z_0)=0
$$

Se deriva respecto del tiempo y se evalúa en el inicio, donde $\dot z=0$:

$$
\left(1+\frac{a^4}{z_0^4}\right)\ddot z=g-\frac{a^2\omega^2}{z_0}
$$

El movimiento es circular si $a^2\omega^2=gz_0$. Si $a^2\omega^2\gt gz_0$,
entonces $\ddot z\lt0$ y la partícula sube. Si es menor, baja.

{{< /details >}}

### Problema 23

Una partícula de masa $m$ se desliza sin rozamiento a lo largo de una parábola
de ecuación $x^2=2ay$. Si en el instante $t$ el valor de $x$ es $x(t)$ y el
valor de la componente $x$ de la fuerza de ligadura es $R(x)$, ¿cuál es el valor
de la componente $y$ de la fuerza de ligadura en ese instante?

{{< details "Solución" >}}

Sin rozamiento, la fuerza de ligadura es normal a la curva, es decir, paralela
al gradiente de $x^2-2ay$, que es $(2x,-2a)$. Por lo tanto:

$$
\frac{R_y}{R_x}=-\frac ax,\qquad R_y=-\frac{a}{x(t)}\,R(x)
$$

{{< /details >}}

### Problema 24

Dos partículas de masas $m$ y $M$, respectivamente, están conectadas por una
barra sin masa de longitud $a$. La partícula de masa $m$ está obligada a moverse
sobre la superficie de una esfera de radio $b$, mientras que la de masa $M$ se
mueve a lo largo del diámetro vertical de la esfera. Encuentre un conjunto
apropiado de coordenadas generalizadas y obtenga las ecuaciones de movimiento.

{{< details "Solución" >}}

Se usan los ángulos esféricos $\theta$ y $\phi$ de la partícula $m$, con origen
en el centro y $\theta$ medido desde la vertical hacia arriba. La barra fija la
altura $z$ de $M$:

$$
b^2\operatorname{sen}^2\theta+(b\cos\theta-z)^2=a^2,\qquad z(\theta)=b\cos\theta\pm\sqrt{a^2-b^2\operatorname{sen}^2\theta}
$$

El signo depende de si $M$ está por encima o por debajo de $m$. Con
$z'=dz/d\theta$:

$$
\mathcal L=\frac{mb^2}{2}\left(\dot\theta^2+\operatorname{sen}^2\theta\,\dot\phi^2\right)+\frac M2z'^2\dot\theta^2-mgb\cos\theta-Mgz(\theta)
$$

Las ecuaciones de movimiento son:

$$
\begin{aligned}\left(mb^2+Mz'^2\right)\ddot\theta+Mz'z''\dot\theta^2-mb^2\operatorname{sen}\theta\cos\theta\,\dot\phi^2-mgb\operatorname{sen}\theta+Mgz'&=0\\ mb^2\operatorname{sen}^2\theta\,\dot\phi&\;=\;\text{const}\end{aligned}
$$

La derivada que aparece en ellas es:

$$
z'=-b\operatorname{sen}\theta\mp\frac{b^2\operatorname{sen}\theta\cos\theta}{\sqrt{a^2-b^2\operatorname{sen}^2\theta}}
$$

{{< /details >}}

## Oscilaciones pequeñas

### Problema 25

Halle las frecuencias propias del sistema con lagrangiano

$$
\mathcal L=\dot x^2+\frac52\dot y^2+3\dot x\dot y-\frac52x^2-4y^2-6xy
$$

{{< details "Solución" >}}

Se escribe $\mathcal L=\frac12\dot q^TM\dot q-\frac12q^TKq$ y se resuelve
$\det(K-\omega^2M)=0$:

$$
M=\begin{pmatrix}2&3\\3&5\end{pmatrix},\qquad K=\begin{pmatrix}5&6\\6&8\end{pmatrix}
$$

$$
(5-2\omega^2)(8-5\omega^2)-(6-3\omega^2)^2=\omega^4-5\omega^2+4=0
$$

Las frecuencias propias son $\omega_1=1$ y $\omega_2=2$.

{{< /details >}}

### Problema 26

Halle las frecuencias propias del sistema con lagrangiano

$$
\mathcal L=\dot x^2+\frac52\dot y^2+\dot x\dot y-2x^2-\frac72y^2+xy
$$

{{< details "Solución" >}}

Con el mismo método:

$$
M=\begin{pmatrix}2&1\\1&5\end{pmatrix},\qquad K=\begin{pmatrix}4&-1\\-1&7\end{pmatrix}
$$

$$
(4-2\omega^2)(7-5\omega^2)-(1+\omega^2)^2=9\left(\omega^4-4\omega^2+3\right)=0
$$

Las frecuencias propias son $\omega_1=1$ y $\omega_2=\sqrt3$.

{{< /details >}}

### Problema 27

Halle la ley de las oscilaciones pequeñas del sistema con lagrangiano

$$
\begin{aligned}\mathcal L={}&\frac12\left(6\dot q_1^2+11\dot q_2+22\dot q_2+12\dot q_1\dot q_2+22\dot q_1\dot q_3+28\dot q_2\dot q_3\right)\\ &-\frac12\left(9q_1^2+38q_2^2+49q_3^2+30q_1q_2+40q_1q_3+82q_2q_3\right)\end{aligned}
$$

**Nota:** los términos $11\dot q_2+22\dot q_2$ deben ser $11\dot q_2^2+22\dot
q_3^2$. Así se resuelve aquí.

{{< details "Solución" >}}

Las matrices son:

$$
M=\begin{pmatrix}6&6&11\\6&11&14\\11&14&22\end{pmatrix},\qquad K=\begin{pmatrix}9&15&20\\15&38&41\\20&41&49\end{pmatrix}
$$

La ecuación $\det(K-\omega^2M)=0$ tiene las raíces $\omega^2=1$ (doble) y
$\omega^2=4$. Los vectores propios son $(-3,1,0)$ y $(-3,0,1)$ para $\omega=1$,
y $(1,1,-1)$ para $\omega=2$. La ley de movimiento es:

$$
\begin{aligned}q_1&=-3A_1\cos(t+\alpha_1)-3A_2\cos(t+\alpha_2)+A_3\cos(2t+\alpha_3)\\ q_2&=A_1\cos(t+\alpha_1)+A_3\cos(2t+\alpha_3)\\ q_3&=A_2\cos(t+\alpha_2)-A_3\cos(2t+\alpha_3)\end{aligned}
$$

Las seis constantes dependen de las condiciones iniciales.

{{< /details >}}

### Problema 28

Un sistema oscilatorio se describe por el lagrangiano

$$
\mathcal L=\left(q_2\dot q_1^2+q_1\dot q_2^2\right)-\left(\frac1{q_1q_2}+q_1+q_2\right)
$$

Halle la ley de las oscilaciones pequeñas posibles para el sistema.

{{< details "Solución" >}}

El equilibrio cumple $1/(q_1^2q_2)=1$ y $1/(q_1q_2^2)=1$, es decir, $q_1=q_2=1$.
Con $q_i=1+x_i$, hasta segundo orden:

$$
\mathcal L\approx\dot x_1^2+\dot x_2^2-\left(x_1^2+x_2^2+x_1x_2\right)-3
$$

Los modos son la suma y la diferencia, con $\omega_1^2=\frac32$ y
$\omega_2^2=\frac12$:

$$
\begin{aligned}q_1&=1+A\cos\left(\sqrt{\tfrac32}\,t+\alpha\right)+B\cos\left(\tfrac{t}{\sqrt2}+\beta\right)\\ q_2&=1+A\cos\left(\sqrt{\tfrac32}\,t+\alpha\right)-B\cos\left(\tfrac{t}{\sqrt2}+\beta\right)\end{aligned}
$$

{{< /details >}}

### Problema 29

Un sistema oscilatorio se describe por el lagrangiano

$$
\mathcal L=\left(\dot q_1^2+\dot q_1\dot q_2+\dot q_2^2\right)-\ln(q_1q_2)-\frac1{q_1q_2}-\frac1{q_1}-\frac1{q_2}
$$

Halle la ley de las oscilaciones pequeñas posibles para el sistema.

{{< details "Solución" >}}

El equilibrio cumple $q_1q_2-q_2-1=0$ y $q_1q_2-q_1-1=0$. Entonces
$q_1=q_2=q_0$, con $q_0^2-q_0-1=0$. Las raíces son $(1\pm\sqrt5)/2$. La raíz
negativa es un punto de silla, así que solo hay oscilaciones alrededor de:

$$
q_0=\frac{1+\sqrt5}{2}
$$

Las segundas derivadas del potencial en ese punto son $U_{11}=U_{22}=1/q_0^2$ y
$U_{12}=1/q_0^4$. Con $M=\begin{pmatrix}2&1\\1&2\end{pmatrix}$, los modos son la
suma y la diferencia:

$$
\omega_1^2=\frac{U_{11}+U_{12}}{3}=\frac{5-2\sqrt5}{3}\approx0{,}176,\qquad \omega_2^2=U_{11}-U_{12}=\sqrt5-2\approx0{,}236
$$

$$
q_{1,2}=q_0+A\cos(\omega_1t+\alpha)\pm B\cos(\omega_2t+\beta)
$$

{{< /details >}}

### Problema 30

Halle la ley de las oscilaciones pequeñas que se describe por el lagrangiano

$$
\mathcal L=\dot q_1^2+\dot q_1\dot q_2+\frac52\dot q_2^2-3\left(q_1^2+2q_1q_2+3q_2^2\right)
$$

si las condiciones iniciales son: $q_1(0)=q_2(0)=0$, $\dot q_1(0)=0$, $\dot
q_2(0)=3$.

{{< details "Solución" >}}

Las matrices son $M=\begin{pmatrix}2&1\\1&5\end{pmatrix}$ y
$K=\begin{pmatrix}6&6\\6&18\end{pmatrix}$. La ecuación característica es:

$$
9\left(\omega^4-6\omega^2+8\right)=0,\qquad \omega_1^2=2,\quad \omega_2^2=4
$$

Los vectores propios son $(-2,1)$ y $(1,1)$. Las posiciones iniciales nulas
dejan solo senos. Las velocidades iniciales dan las amplitudes:

$$
q_1=\operatorname{sen}2t-\sqrt2\,\operatorname{sen}\sqrt2\,t,\qquad q_2=\operatorname{sen}2t+\frac{\sqrt2}{2}\,\operatorname{sen}\sqrt2\,t
$$

{{< /details >}}

### Problema 31

Halle las coordenadas normales del sistema descrito por el lagrangiano

$$
\mathcal L=m\left(\frac12\dot x_1^2+\dot x_1\dot x_2+\dot x_2\right)-\frac12kx_1^2-\frac12kx_2^2-kx_1x_2
$$

**Nota:** el término $\dot x_2$ debe ser $\dot x_2^2$. Así se resuelve aquí.

{{< details "Solución" >}}

Los dos términos se escriben como cuadrados:

$$
\mathcal L=\frac m2\left(\dot x_1+\dot x_2\right)^2+\frac m2\dot x_2^2-\frac k2\left(x_1+x_2\right)^2
$$

Las coordenadas normales son $Q_1=\sqrt m\,(x_1+x_2)$ y $Q_2=\sqrt m\,x_2$:

$$
\mathcal L=\frac12\left(\dot Q_1^2+\dot Q_2^2\right)-\frac12\,\frac km\,Q_1^2
$$

La primera oscila con $\omega=\sqrt{k/m}$. La segunda tiene frecuencia nula:
$Q_2$ crece de forma uniforme con el tiempo.

{{< /details >}}

### Problema 32

Halle la ley de las oscilaciones pequeñas y las coordenadas normales del sistema
con lagrangiano $(\gamma=\text{const})$

$$
\mathcal L=\frac12\left(m\dot x^2+m\dot y^2\right)-\frac12\left(\omega_1^2x^2+\omega_2^2y^2\right)+\gamma xy
$$

{{< details "Solución" >}}

La energía cinética es proporcional a la identidad, así que basta una rotación
de ángulo $\alpha$:

$$
x=\frac{Q_1\cos\alpha-Q_2\operatorname{sen}\alpha}{\sqrt m},\qquad y=\frac{Q_1\operatorname{sen}\alpha+Q_2\cos\alpha}{\sqrt m}
$$

El término cruzado en $Q_1Q_2$ se anula si:

$$
\tan2\alpha=\frac{2\gamma}{\omega_2^2-\omega_1^2}
$$

Entonces $\mathcal L=\frac12(\dot Q_1^2+\dot
Q_2^2)-\frac12(\Omega_1^2Q_1^2+\Omega_2^2Q_2^2)$, con:

$$
\Omega_{1,2}^2=\frac{1}{2m}\left[\omega_1^2+\omega_2^2\mp\sqrt{(\omega_1^2-\omega_2^2)^2+4\gamma^2}\right]
$$

Aquí se toma $\omega_1\lt\omega_2$ y $|\alpha|\lt\pi/4$. El movimiento es
$Q_i=A_i\cos(\Omega_it+\alpha_i)$. Es una oscilación si
$\gamma^2\lt\omega_1^2\omega_2^2$.

{{< /details >}}

### Problema 33

Halle la ley de las oscilaciones pequeñas y las coordenadas normales del sistema
con lagrangiano $(\beta=\text{const})$

$$
\mathcal L=\frac12\left(m_1\dot x^2+m_2\dot y^2\right)-\beta\dot x\dot y-\frac k2\left(x^2+y^2\right)
$$

{{< details "Solución" >}}

Ahora el potencial es proporcional a la identidad. Una rotación diagonaliza la
energía cinética sin cambiar el potencial:

$$
x=\xi\cos\alpha-\eta\operatorname{sen}\alpha,\qquad y=\xi\operatorname{sen}\alpha+\eta\cos\alpha,\qquad \tan2\alpha=\frac{2\beta}{m_2-m_1}
$$

Con $m_1\lt m_2$ y $|\alpha|\lt\pi/4$, las masas efectivas son:

$$
\mu_{1,2}=\frac12\left[m_1+m_2\mp\sqrt{(m_1-m_2)^2+4\beta^2}\right]
$$

$$
\mathcal L=\frac12\left(\mu_1\dot\xi^2+\mu_2\dot\eta^2\right)-\frac k2\left(\xi^2+\eta^2\right)
$$

Las coordenadas normales son $\sqrt{\mu_1}\,\xi$ y $\sqrt{\mu_2}\,\eta$. La ley
de movimiento es:

$$
\xi=A\cos\left(\sqrt{\frac k{\mu_1}}\,t+\delta_1\right),\qquad \eta=B\cos\left(\sqrt{\frac k{\mu_2}}\,t+\delta_2\right)
$$

Hace falta que $\beta^2\lt m_1m_2$, para que las dos masas efectivas sean
positivas.

{{< /details >}}

### Problema 34

Un sistema se describe por el lagrangiano

$$
\mathcal L=\frac12\left(q_1^2\dot q_1^2+q_2\dot q_2^2\right)-\frac12\left(\frac1{q_1^2}+\frac1{q_2}+2\,\square_1q_2\right)
$$

Halle la ley de las oscilaciones pequeñas que son posibles en el sistema. Halle
las coordenadas normales. Lleve el lagrangiano a su forma normal.

**Nota:** en el PDF un símbolo del último término no se imprimió y aparece como
un cuadrado. Sin ese símbolo el enunciado queda incompleto, y por eso no se
resuelve aquí.

### Problema 35

Un sistema oscilatorio se describe por el lagrangiano

$$
\mathcal L=\frac{m\dot x_1^2}{2}+m\dot x_2^2-\frac{kx_1^2}{2}-\frac{kx_2^2}{2}-\sqrt{\frac38}\,kx_1x_2
$$

Halle la ley de las oscilaciones pequeñas del sistema si: $x_1(0)=0$,
$x_2(0)=a$, $\dot x_1(0)=v_1$, $\dot x_2(0)=v_2$. Halle las coordenadas
normales.

{{< details "Solución" >}}

Sea $\lambda=m\omega^2/k$. La ecuación característica es:

$$
(1-\lambda)(1-2\lambda)-\frac38=0,\qquad \lambda_1=\frac14,\quad \lambda_2=\frac54
$$

Los vectores propios son $(-\sqrt6/3,\,1)$ y $(\sqrt6,\,1)$. Las amplitudes de
los modos son combinaciones de $x_1$ y $x_2$, y son las coordenadas normales
salvo un factor constante:

$$
\begin{aligned}x_1&=\sqrt6\,Q_2-\frac{\sqrt6}{3}\,Q_1,&\qquad x_2&=Q_1+Q_2\\ Q_1&=\frac{6x_2-\sqrt6\,x_1}{8},&\qquad Q_2&=\frac{2x_2+\sqrt6\,x_1}{8}\end{aligned}
$$

Con las condiciones iniciales:

$$
\begin{aligned}Q_1&=\frac{3a}{4}\cos\omega_1t+\frac{6v_2-\sqrt6\,v_1}{8\omega_1}\operatorname{sen}\omega_1t,&\qquad \omega_1&=\frac12\sqrt{\frac km}\\ Q_2&=\frac a4\cos\omega_2t+\frac{2v_2+\sqrt6\,v_1}{8\omega_2}\operatorname{sen}\omega_2t,&\qquad \omega_2&=\frac{\sqrt5}{2}\sqrt{\frac km}\end{aligned}
$$

{{< /details >}}

### Problema 36

Un sistema oscilatorio se describe por el lagrangiano

$$
\mathcal L=\frac m2\left(\dot x^2+\dot y^2\right)+m\Omega\left(x\dot y-y\dot x\right)+mg\sqrt{l^2-x^2-y^2}
$$

Considerando que $\Omega^2\ll g/l$, halle la ley de las oscilaciones pequeñas
del sistema si: $x(0)=0$, $y(0)=0$, $\dot x(0)=V$, $\dot y(0)=0$. Halle las
coordenadas normales.

{{< details "Solución" >}}

Es el péndulo de Foucault. Con $\omega_0^2=g/l$ y desviaciones pequeñas:

$$
\ddot x-2\Omega\dot y+\omega_0^2x=0,\qquad \ddot y+2\Omega\dot x+\omega_0^2y=0
$$

Sea $\zeta=x+iy$. Las dos ecuaciones se juntan en
$\ddot\zeta+2i\Omega\dot\zeta+\omega_0^2\zeta=0$. Las soluciones son
$\zeta\propto e^{-i\Omega t}e^{\pm i\omega t}$, con
$\omega=\sqrt{\omega_0^2+\Omega^2}\approx\omega_0$. Con las condiciones
iniciales:

$$
x=\frac V{\omega_0}\operatorname{sen}\omega_0t\cos\Omega t,\qquad y=-\frac V{\omega_0}\operatorname{sen}\omega_0t\operatorname{sen}\Omega t
$$

El plano de oscilación gira con velocidad angular $\Omega$ en sentido horario.
Las coordenadas que separan el movimiento son las del sistema que gira con ese
plano:

$$
X=x\cos\Omega t-y\operatorname{sen}\Omega t,\qquad Y=x\operatorname{sen}\Omega t+y\cos\Omega t
$$

En ellas $\ddot X+\omega^2X=0$ y $\ddot Y+\omega^2Y=0$.

{{< /details >}}

### Problema 37

Un sistema oscilatorio se describe por el lagrangiano

$$
\mathcal L=a\left(\dot x^2+\dot y^2\right)+\beta\dot y\dot x+b\sqrt{l^2-x^2-y^2}
$$

**Nota:** el enunciado impreso termina aquí. La solución halla los modos y las
coordenadas normales, como en los problemas anteriores.

{{< details "Solución" >}}

Para desviaciones pequeñas $b\sqrt{l^2-x^2-y^2}\approx
bl-\frac{b}{2l}(x^2+y^2)$. Con la suma y la diferencia, $q_\pm=(x\pm y)/\sqrt2$,
el término cruzado desaparece:

$$
\mathcal L\approx\left(a+\frac\beta2\right)\dot q_+^2+\left(a-\frac\beta2\right)\dot q_-^2-\frac b{2l}\left(q_+^2+q_-^2\right)+bl
$$

Las frecuencias son:

$$
\omega_\pm^2=\frac{b}{l\,(2a\pm\beta)}
$$

Hay oscilaciones si $b\gt0$ y $|\beta|\lt2a$.

{{< /details >}}

## Formalismo de Hamilton

### Problema 38

Construya el hamiltoniano del sistema que se describe por el lagrangiano

$$
\mathcal L=\frac m2\left(\dot r^2+r^2\dot\theta^2+r^2\operatorname{sen}^2\theta\,\dot\phi^2\right)-U(r)
$$

{{< details "Solución" >}}

Los momentos son $p_r=m\dot r$, $p_\theta=mr^2\dot\theta$ y
$p_\phi=mr^2\operatorname{sen}^2\theta\,\dot\phi$. Se despejan las velocidades y
se usa $H=\sum p_i\dot q_i-\mathcal L$:

$$
H=\frac1{2m}\left(p_r^2+\frac{p_\theta^2}{r^2}+\frac{p_\phi^2}{r^2\operatorname{sen}^2\theta}\right)+U(r)
$$

{{< /details >}}

### Problema 39

Construya el lagrangiano del sistema descrito por el hamiltoniano

$$
H=\frac{p_\rho^2}{2m}+\frac{p_\phi^2}{2m\rho^2}+U(\rho,\phi)
$$

{{< details "Solución" >}}

Las ecuaciones de Hamilton dan $\dot\rho=p_\rho/m$ y
$\dot\phi=p_\phi/(m\rho^2)$. Con $\mathcal L=\sum p_i\dot q_i-H$:

$$
\mathcal L=\frac m2\left(\dot\rho^2+\rho^2\dot\phi^2\right)-U(\rho,\phi)
$$

{{< /details >}}

### Problema 40

Construya el lagrangiano del sistema descrito por el hamiltoniano

$$
H=\frac1{2m}\left(\mathbf p-\frac ec\mathbf A(\mathbf r,t)\right)^2+e\varphi(\mathbf r,t)
$$

{{< details "Solución" >}}

De $\dot{\mathbf r}=\partial H/\partial\mathbf p$ se obtiene $\mathbf
p=m\dot{\mathbf r}+\frac ec\mathbf A$. Entonces:

$$
\mathcal L=\mathbf p\cdot\dot{\mathbf r}-H=\frac{m\dot{\mathbf r}^2}{2}+\frac ec\,\mathbf A(\mathbf r,t)\cdot\dot{\mathbf r}-e\varphi(\mathbf r,t)
$$

{{< /details >}}

### Problema 41

Construya el hamiltoniano descrito por el lagrangiano

$$
\mathcal L=-mc^2\sqrt{1-\frac{\dot{\mathbf r}^2}{c^2}}-U(\mathbf r,t)
$$

{{< details "Solución" >}}

El momento es $\mathbf p=m\gamma\dot{\mathbf r}$, con
$\gamma=1/\sqrt{1-\dot{\mathbf r}^2/c^2}$. De ahí
$m^2c^4\gamma^2=m^2c^4+p^2c^2$. El hamiltoniano es $\mathbf p\cdot\dot{\mathbf
r}-\mathcal L=m\gamma c^2+U$, es decir:

$$
H=\sqrt{m^2c^4+p^2c^2}+U(\mathbf r,t)
$$

{{< /details >}}

### Problema 42

Construya el hamiltoniano descrito por el lagrangiano

$$
\mathcal L=-mc^2\sqrt{1-\frac{\dot{\mathbf r}^2}{c^2}}+\frac ec\mathbf A(\mathbf r,t)-e\varphi(\mathbf r,t)
$$

**Nota:** al término con $\mathbf A$ le falta el producto por la velocidad: debe
ser $\frac ec\mathbf A\cdot\dot{\mathbf r}$. Así se resuelve aquí.

{{< details "Solución" >}}

El momento canónico es $\mathbf p=m\gamma\dot{\mathbf r}+\frac ec\mathbf A$. El
momento mecánico $m\gamma\dot{\mathbf r}=\mathbf p-\frac ec\mathbf A$ reemplaza
a $\mathbf p$ en el resultado del [problema 41](#problema-41):

$$
H=\sqrt{m^2c^4+c^2\left(\mathbf p-\frac ec\mathbf A\right)^2}+e\varphi(\mathbf r,t)
$$

{{< /details >}}

### Problema 43

Construya el lagrangiano del sistema descrito por el hamiltoniano

$$
H=\frac{p\rho^2}{2m}+\frac1{2m\rho^2}\left(p_\phi-\frac{eH_0}{2c}\rho^2\right)+\frac{p_z}{2m}+mgz
$$

**Nota:** faltan los cuadrados. El hamiltoniano de una carga en un campo
magnético uniforme lleva $p_\rho^2$, el paréntesis al cuadrado y $p_z^2$. Así se
resuelve aquí.

{{< details "Solución" >}}

Las ecuaciones de Hamilton dan:

$$
\dot\rho=\frac{p_\rho}m,\qquad \dot\phi=\frac1{m\rho^2}\left(p_\phi-\frac{eH_0}{2c}\rho^2\right),\qquad \dot z=\frac{p_z}m
$$

Se despejan los momentos y se reemplazan en $\mathcal L=\sum p_i\dot q_i-H$:

$$
\mathcal L=\frac m2\left(\dot\rho^2+\rho^2\dot\phi^2+\dot z^2\right)+\frac{eH_0}{2c}\,\rho^2\dot\phi-mgz
$$

{{< /details >}}

### Problema 44

El lagrangiano de un péndulo matemático tiene la forma

$$
\mathcal L=\frac12m\dot\varphi^2-m\omega^2(1-\cos\varphi)
$$

construya el hamiltoniano del péndulo, eligiendo como coordenada generalizada

$$
x=\operatorname{sen}\frac\varphi2
$$

{{< details "Solución" >}}

Se tiene $1-\cos\varphi=2x^2$ y $\dot x=\frac12\dot\varphi\cos\frac\varphi2$, de
donde $\dot\varphi^2=4\dot x^2/(1-x^2)$:

$$
\mathcal L=\frac{2m\dot x^2}{1-x^2}-2m\omega^2x^2,\qquad p=\frac{4m\dot x}{1-x^2}
$$

$$
H=\frac{(1-x^2)\,p^2}{8m}+2m\omega^2x^2
$$

{{< /details >}}

## Corchetes de Poisson

### Problema 45

Calcular los corchetes de Poisson: (a) $\{p_k,F(q)\}$; (b) $\{q_k,F(p)\}$.

{{< details "Solución" >}}

Se usa la convención $\{f,g\}=\sum_i\left(\frac{\partial f}{\partial
q_i}\frac{\partial g}{\partial p_i}-\frac{\partial f}{\partial
p_i}\frac{\partial g}{\partial q_i}\right)$, en la que
$\{q_i,p_k\}=\delta_{ik}$:

$$
\{p_k,F(q)\}=-\frac{\partial F}{\partial q_k},\qquad \{q_k,F(p)\}=\frac{\partial F}{\partial p_k}
$$

{{< /details >}}

### Problema 46

Un sistema se describe por las variables dinámicas $A$, $B$ y $C$, cuyos
corchetes de Poisson son conocidos:

$$
\{A,B\}=C-\frac{AB}C,\quad \{A,C\}=-A,\quad \{B,C\}=B
$$

El hamiltoniano del sistema tiene la forma,

$$
H=\frac14C
$$

Halle las ecuaciones de movimiento para las variables $A$, $B$ y $C$ y halle la
ley de movimiento del sistema $A(t)$, $B(t)$, $C(t)$.

{{< details "Solución" >}}

Con la convención del [problema 45](#problema-45), $\dot f=\{f,H\}$ para toda
variable que no depende del tiempo de forma explícita:

$$
\dot A=\frac14\{A,C\}=-\frac A4,\qquad \dot B=\frac14\{B,C\}=\frac B4,\qquad \dot C=0
$$

La ley de movimiento es:

$$
A=A_0e^{-t/4},\qquad B=B_0e^{t/4},\qquad C=C_0
$$

El producto $AB$ también se conserva. Con la convención de signo opuesta para
los corchetes, la ecuación es $\dot f=\{H,f\}$ y los dos exponentes cambian de
signo.

{{< /details >}}

### Problema 47

Para una partícula que se mueve en el campo central $U(r)=-\dfrac\alpha r$
(problema de Kepler), con hamiltoniano,

$$
H=\frac{\mathbf p^2}{2m}-\frac\alpha r
$$

halle el corchete de Poisson $\{H;\mathbf A\}$, donde $\mathbf A$ es el vector
de Laplace-Runge-Lentz,

$$
\mathbf A=\frac1m\mathbf p\times\mathbf L-\frac{\alpha\mathbf r}r
$$

$\mathbf L$ es el vector momento de la cantidad de movimiento de la partícula.

{{< details "Solución" >}}

Como $\mathbf A$ no depende del tiempo de forma explícita, $\{\mathbf
A,H\}=\dot{\mathbf A}$. En un campo central $\dot{\mathbf L}=0$, y la ecuación
de movimiento es $\dot{\mathbf p}=-\alpha\mathbf r/r^3$. El primer término da:

$$
\frac1m\dot{\mathbf p}\times\mathbf L=-\frac{\alpha}{r^3}\,\mathbf r\times(\mathbf r\times\dot{\mathbf r})=-\frac\alpha{r^3}\left[\mathbf r(\mathbf r\cdot\dot{\mathbf r})-r^2\dot{\mathbf r}\right]
$$

El segundo término da, con $\mathbf r\cdot\dot{\mathbf r}=r\dot r$:

$$
\frac{d}{dt}\frac{\alpha\mathbf r}{r}=\alpha\left(\frac{\dot{\mathbf r}}r-\frac{\mathbf r\,(\mathbf r\cdot\dot{\mathbf r})}{r^3}\right)
$$

Los dos son iguales, así que al restarlos:

$$
\{H;\mathbf A\}=0
$$

El vector $\mathbf A$ es una integral de movimiento.

{{< /details >}}

### Problema 48

Demostrar por medio del cálculo directo del corchete de Poisson $\{L_z,H\}$, que
la componente $L_z$ del momento de la cantidad de movimiento de una partícula
que se desplaza en un campo central es una integral de movimiento. El
hamiltoniano de la partícula es

$$
H=\frac1{2m}\left(p_x^2+p_y^2+p_z^2\right)+U\left(\sqrt{x^2+y^2+z^2}\right)
$$

{{< details "Solución" >}}

Con $L_z=xp_y-yp_x$, las derivadas no nulas son $\partial_xL_z=p_y$,
$\partial_yL_z=-p_x$, $\partial_{p_x}L_z=-y$ y $\partial_{p_y}L_z=x$. Además
$\partial U/\partial x=U'x/r$, y lo mismo para $y$:

$$
\{L_z,H\}=p_y\frac{p_x}m-p_x\frac{p_y}m+y\,\frac{U'x}{r}-x\,\frac{U'y}{r}=0
$$

Como $L_z$ no depende del tiempo de forma explícita, $\dot L_z=\{L_z,H\}=0$.

{{< /details >}}

## Integrales de movimiento (formalismo de Hamilton)

### Problema 49

Halle la ecuación de movimiento en cuadraturas para el sistema que se describe
por el lagrangiano

$$
\mathcal L=\frac m2\left(\dot\rho^2\rho^2\dot\phi^2\right)-\frac{a\cos\phi}{\rho^2},\quad (a=\text{const})
$$

**Nota:** falta un signo $+$ en el paréntesis: debe ser
$\dot\rho^2+\rho^2\dot\phi^2$, como en el [problema 72](#problema-72). Así se
resuelve aquí.

{{< details "Solución" >}}

El hamiltoniano se conserva y contiene a $\phi$ en un solo grupo:

$$
H=\frac{p_\rho^2}{2m}+\frac{1}{2m\rho^2}\left(p_\phi^2+2ma\cos\phi\right)
$$

Ese grupo es otra integral de movimiento, $\beta=p_\phi^2+2ma\cos\phi$. Con
$H=E$:

$$
\frac{m\dot\rho^2}2+\frac\beta{2m\rho^2}=E,\qquad t-t_0=\pm\int\frac{d\rho}{\sqrt{\frac{2E}m-\frac{\beta}{m^2\rho^2}}}
$$

La integral da $\rho(t)$ de forma explícita:

$$
\rho^2=\frac{2E}m(t-t_0)^2+\frac\beta{2mE}
$$

La ecuación $m\rho^2\dot\phi=\pm\sqrt{\beta-2ma\cos\phi}$ da el ángulo:

$$
\int\frac{d\phi}{\sqrt{\beta-2ma\cos\phi}}=\pm\int\frac{dt}{m\rho^2(t)}
$$

{{< /details >}}

### Problema 50

Una partícula se desplaza por la superficie de una esfera de radio $R$ en el
campo gravitacional de la Tierra. Construya el hamiltoniano de la partícula.
Escriba las ecuaciones de movimiento. Halle la ley de movimiento en cuadraturas.

{{< details "Solución" >}}

Sea $\theta$ el ángulo medido desde la vertical hacia arriba:

$$
H=\frac{p_\theta^2}{2mR^2}+\frac{p_\varphi^2}{2mR^2\operatorname{sen}^2\theta}+mgR\cos\theta
$$

Las ecuaciones de Hamilton son:

$$
\begin{aligned}\dot\theta&=\frac{p_\theta}{mR^2},&\qquad \dot p_\theta&=\frac{p_\varphi^2\cos\theta}{mR^2\operatorname{sen}^3\theta}+mgR\operatorname{sen}\theta\\ \dot\varphi&=\frac{p_\varphi}{mR^2\operatorname{sen}^2\theta},&\qquad \dot p_\varphi&=0\end{aligned}
$$

Se conservan $p_\varphi$ y $H=E$. Entonces:

$$
t-t_0=\pm\int\frac{mR^2\,d\theta}{\sqrt{2mR^2(E-mgR\cos\theta)-p_\varphi^2/\operatorname{sen}^2\theta}},\qquad \varphi-\varphi_0=\int\frac{p_\varphi\,dt}{mR^2\operatorname{sen}^2\theta(t)}
$$

{{< /details >}}

### Problema 51

Un sistema es descrito por el hamiltoniano

$$
H=\frac12p_1^2\left(\frac12p_2^2+\frac12\omega_0^2q_2^2\right)+\frac12\omega_0^2q_1^2
$$

Halle la ley de movimiento.

{{< details "Solución" >}}

El paréntesis $\varepsilon=\frac12p_2^2+\frac12\omega_0^2q_2^2$ conmuta con $H$,
así que es una constante. Para $q_1$ queda un oscilador, $H=\frac12\varepsilon
p_1^2+\frac12\omega_0^2q_1^2=E$, de frecuencia $\omega_0\sqrt\varepsilon$:

$$
q_1=\frac{\sqrt{2E}}{\omega_0}\operatorname{sen}\psi,\qquad p_1=\sqrt{\frac{2E}\varepsilon}\cos\psi,\qquad \psi=\omega_0\sqrt\varepsilon\,t+\alpha
$$

Para la segunda coordenada, $\dot q_2=\frac12p_1^2\,p_2$ y $\dot
p_2=-\frac12p_1^2\,\omega_0^2q_2$. Es otro oscilador, con el tiempo reemplazado
por $\tau=\int\frac12p_1^2\,dt$:

$$
q_2=\frac{\sqrt{2\varepsilon}}{\omega_0}\operatorname{sen}(\omega_0\tau+\beta),\qquad p_2=\sqrt{2\varepsilon}\cos(\omega_0\tau+\beta)
$$

$$
\tau=\frac{E}{2\varepsilon}\left[t+\frac{\operatorname{sen}2\psi}{2\omega_0\sqrt\varepsilon}\right]
$$

Las constantes son $E$, $\varepsilon$, $\alpha$ y $\beta$.

{{< /details >}}

### Problema 52

Un sistema es descrito por el hamiltoniano

$$
H=\frac{p_3^2}2+\frac{\omega_0^2q_3^2}2+a\frac{p_1^2}2\left(\frac12p_2^2+\frac12\omega_0^2q_2^2\right)+b\left(\frac12p_2^2+\frac12\omega_0^2q_2^2\right)\left(\frac12p_3^2+\frac12\omega_0^2q_3^2\right)
$$

Halle la ley de movimiento ($a$, $b$ son constantes).

{{< details "Solución" >}}

Sean $\varepsilon_2$ y $\varepsilon_3$ las energías de los osciladores 2 y 3.
Las tres cantidades $p_1$, $\varepsilon_2$ y $\varepsilon_3$ conmutan con
$H=\varepsilon_3+\frac a2p_1^2\varepsilon_2+b\varepsilon_2\varepsilon_3$ y son
constantes. La primera coordenada avanza de manera uniforme:

$$
q_1=a\,p_1\varepsilon_2\,t+q_{10}
$$

Los osciladores conservan su forma. Su frecuencia queda multiplicada por
$\partial H/\partial\varepsilon_i$:

$$
\begin{aligned}q_2&=\frac{\sqrt{2\varepsilon_2}}{\omega_0}\operatorname{sen}(\omega_2t+\alpha_2),&\qquad \omega_2&=\omega_0\left(\frac a2p_1^2+b\varepsilon_3\right)\\ q_3&=\frac{\sqrt{2\varepsilon_3}}{\omega_0}\operatorname{sen}(\omega_3t+\alpha_3),&\qquad \omega_3&=\omega_0\left(1+b\varepsilon_2\right)\end{aligned}
$$

Los momentos son $p_i=\sqrt{2\varepsilon_i}\cos(\omega_it+\alpha_i)$ para
$i=2,3$.

{{< /details >}}

### Problema 53

Un sistema es descrito por el hamiltoniano

$$
H=\frac{p^2}{2m}+\frac{m\omega_0^2q^2}2+\lambda\left(\frac{p^2}{2m}+\frac{m\omega_0^2q^2}2\right)^n
$$

Halle la ley de movimiento del sistema ($n\gt2$, $\lambda=\text{const}$).

{{< details "Solución" >}}

Sea $\varepsilon=\frac{p^2}{2m}+\frac12m\omega_0^2q^2$. Entonces
$H=\varepsilon+\lambda\varepsilon^n$ y $\varepsilon$ es constante. Las
ecuaciones de Hamilton son las del oscilador, multiplicadas por
$dH/d\varepsilon$:

$$
\dot q=\left(1+\lambda n\varepsilon^{n-1}\right)\frac pm,\qquad \dot p=-\left(1+\lambda n\varepsilon^{n-1}\right)m\omega_0^2q
$$

$$
q=\sqrt{\frac{2\varepsilon}{m\omega_0^2}}\,\operatorname{sen}(\omega t+\alpha),\qquad p=\sqrt{2m\varepsilon}\,\cos(\omega t+\alpha),\qquad \omega=\omega_0\left(1+\lambda n\varepsilon^{n-1}\right)
$$

La frecuencia depende de la amplitud a través de $\varepsilon$.

{{< /details >}}

### Problema 54

Un sistema es descrito por el hamiltoniano

$$
H=\frac{p_1^2}{p_2+\operatorname{sen}^2q_2}+\operatorname{sen}^2q_1
$$

Halle la ley de movimiento del sistema.

{{< details "Solución" >}}

La combinación $A=p_2+\operatorname{sen}^2q_2$ conmuta con
$H=p_1^2/A+\operatorname{sen}^2q_1$, así que se conservan $A$ y $H=E$. Para la
primera coordenada:

$$
\dot q_1=\frac{2p_1}A=\pm2\sqrt{\frac{E-\operatorname{sen}^2q_1}{A}},\qquad t-t_0=\pm\frac{\sqrt A}2\int\frac{dq_1}{\sqrt{E-\operatorname{sen}^2q_1}}
$$

La integral es elíptica y define $q_1(t)$. Para la segunda, $\dot q_2=\partial
H/\partial p_2=-p_1^2/A^2$:

$$
q_2=q_{20}-\frac1A\int\left(E-\operatorname{sen}^2q_1(t)\right)dt
$$

Los momentos son $p_1=\pm\sqrt{A(E-\operatorname{sen}^2q_1)}$ y
$p_2=A-\operatorname{sen}^2q_2$.

{{< /details >}}

### Problema 55

Un sistema es descrito por el hamiltoniano

$$
H=\frac{p_1^2}{2m}+\frac{m\omega_0^2q_1^2}2\left(\frac{p_2^2}{2m}+\frac{m\omega_0^2q_2^2}2\right)
$$

Halle la ley de movimiento del sistema.

{{< details "Solución" >}}

El paréntesis $\varepsilon$ es constante, y $q_1$ es un oscilador de frecuencia
$\omega_0\sqrt\varepsilon$ y energía $E$:

$$
q_1=\sqrt{\frac{2E}{m\omega_0^2\varepsilon}}\,\operatorname{sen}\psi,\qquad p_1=\sqrt{2mE}\,\cos\psi,\qquad \psi=\omega_0\sqrt\varepsilon\,t+\alpha
$$

Para el segundo oscilador el tiempo se reemplaza por
$\tau=\int\frac12m\omega_0^2q_1^2\,dt$:

$$
\tau=\frac E{2\varepsilon}\left[t-\frac{\operatorname{sen}2\psi}{2\omega_0\sqrt\varepsilon}\right]
$$

$$
q_2=\sqrt{\frac{2\varepsilon}{m\omega_0^2}}\,\operatorname{sen}(\omega_0\tau+\beta),\qquad p_2=\sqrt{2m\varepsilon}\,\cos(\omega_0\tau+\beta)
$$

{{< /details >}}

### Problema 56

Utilizando el método de las integrales de movimiento, halle de forma explícita
la ley de movimiento del sistema que es descrito por el lagrangiano

$$
\mathbf L=\frac m2\left(\dot x^2+x^4\dot y^2\right)-\frac{a\cosh y}{x^4}
$$

{{< details "Solución" >}}

El hamiltoniano es:

$$
H=\frac{p_x^2}{2m}+\frac1{x^4}\left(\frac{p_y^2}{2m}+a\cosh y\right)
$$

Se conservan $H=E$ y el paréntesis, que se llama $\beta$. Las ecuaciones de
primer orden son:

$$
\frac{m\dot x^2}2+\frac\beta{x^4}=E,\qquad mx^4\dot y=\pm\sqrt{2m(\beta-a\cosh y)}
$$

Se integran una después de la otra:

$$
t-t_0=\pm\sqrt{\frac m2}\int\frac{x^2\,dx}{\sqrt{Ex^4-\beta}},\qquad \int\frac{dy}{\sqrt{\beta-a\cosh y}}=\pm\sqrt{\frac2m}\int\frac{dt}{x^4(t)}
$$

Las integrales de $x$ y de $y$ son elípticas: la ley de movimiento no se puede
escribir con funciones elementales.

{{< /details >}}

### Problema 57

Una partícula es descrita por el lagrangiano

$$
\mathcal L=\frac m2\left(\dot r^2+r^2\dot\theta^2+r^2\operatorname{sen}^2\theta\,\dot\varphi^2\right)-a\dot\varphi\cos\theta
$$

Halle la ley de movimiento en cuadraturas.

{{< details "Solución" >}}

El momento $p_\varphi=mr^2\operatorname{sen}^2\theta\,\dot\varphi-a\cos\theta$
se conserva, porque $\varphi$ es cíclica. El hamiltoniano es:

$$
H=\frac1{2m}\left[p_r^2+\frac1{r^2}\left(p_\theta^2+\frac{(p_\varphi+a\cos\theta)^2}{\operatorname{sen}^2\theta}\right)\right]
$$

También se conservan $H=E$ y el paréntesis interior, que se llama $\beta$. La
parte radial es la del [problema 49](#problema-49):

$$
r^2=\frac{2E}m(t-t_0)^2+\frac\beta{2mE}
$$

Los ángulos salen de dos integrales más:

$$
\int\frac{d\theta}{\sqrt{\beta-\frac{(p_\varphi+a\cos\theta)^2}{\operatorname{sen}^2\theta}}}=\pm\int\frac{dt}{mr^2(t)},\qquad \varphi-\varphi_0=\int\frac{p_\varphi+a\cos\theta}{mr^2\operatorname{sen}^2\theta}\,dt
$$

{{< /details >}}

### Problema 58

Un sistema es descrito por el hamiltoniano ($\lambda=\text{const}$),

$$
H=\frac{p_1^2}{2m}+\frac{m\omega_0^2q_1^2}2+\frac{p_2^2}{2m}+\frac{m\omega_0^2q_2^2}2+\lambda\left(\frac{p_1^2}{2m}+\frac{m\omega_0^2q_1^2}2\right)\operatorname{sen}\left(\frac{p_2^2}{2m}+\frac{m\omega_0^2q_2^2}2\right)
$$

Halle la ley de movimiento en forma explícita.

{{< details "Solución" >}}

Las energías $\varepsilon_1$ y $\varepsilon_2$ de los dos osciladores son
constantes, y
$H=\varepsilon_1+\varepsilon_2+\lambda\varepsilon_1\operatorname{sen}\varepsilon_2$.
Cada frecuencia queda multiplicada por $\partial H/\partial\varepsilon_i$:

$$
\omega_1=\omega_0\left(1+\lambda\operatorname{sen}\varepsilon_2\right),\qquad \omega_2=\omega_0\left(1+\lambda\varepsilon_1\cos\varepsilon_2\right)
$$

$$
q_i=\sqrt{\frac{2\varepsilon_i}{m\omega_0^2}}\,\operatorname{sen}(\omega_it+\alpha_i),\qquad p_i=\sqrt{2m\varepsilon_i}\,\cos(\omega_it+\alpha_i)
$$

{{< /details >}}

### Problema 59

Un sistema es descrito por el lagrangiano

$$
\mathcal L=\frac m2\left(\dot r^2+r^2\dot\theta^2+r^2\operatorname{sen}^2\theta\,\dot\varphi^2\right)-\frac{U(\varphi)}{r^2\operatorname{sen}^2\theta}
$$

Construya el hamiltoniano, indique las integrales de movimiento y halle la ley
de movimiento en cuadraturas ($U(\varphi)$ es una función dada).

{{< details "Solución" >}}

El hamiltoniano tiene los tres grupos uno dentro de otro:

$$
H=\frac1{2m}\left\{p_r^2+\frac1{r^2}\left[p_\theta^2+\frac{p_\varphi^2+2mU(\varphi)}{\operatorname{sen}^2\theta}\right]\right\}
$$

Las integrales de movimiento son:

$$
\gamma=p_\varphi^2+2mU(\varphi),\qquad \beta=p_\theta^2+\frac\gamma{\operatorname{sen}^2\theta},\qquad E=\frac{p_r^2}{2m}+\frac\beta{2mr^2}
$$

La ley de movimiento es:

$$
\begin{aligned}r^2&=\frac{2E}m(t-t_0)^2+\frac\beta{2mE}\\ \int\frac{d\theta}{\sqrt{\beta-\gamma/\operatorname{sen}^2\theta}}&=\pm\int\frac{dt}{mr^2(t)}\\ \int\frac{d\varphi}{\sqrt{\gamma-2mU(\varphi)}}&=\pm\int\frac{dt}{mr^2(t)\operatorname{sen}^2\theta(t)}\end{aligned}
$$

{{< /details >}}

## Transformaciones canónicas

En todos los problemas de esta sección se calcula el corchete
$c=\{Q,P\}=\frac{\partial Q}{\partial q}\frac{\partial P}{\partial
p}-\frac{\partial Q}{\partial p}\frac{\partial P}{\partial q}$. La
transformación es canónica si $c$ es una constante distinta de cero, que se
llama valencia. Muchos libros piden además que $c=1$. En varios problemas de la
lista la valencia no es 1, así que aquí se usa la definición amplia. La función
generadora cumple:

$$
c\,p\,dq-P\,dQ=dF_1(q,Q)
$$

Entonces $c\,p=\partial F_1/\partial q$ y $P=-\partial F_1/\partial Q$. Con
$F_2(q,P)=F_1+QP$ se tiene $c\,p=\partial F_2/\partial q$ y $Q=\partial
F_2/\partial P$.

### Problema 60

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}P=q+e^{-q}+\ln p\\ Q=pe^q\end{cases}
$$

{{< details "Solución" >}}

$$
c=pe^q\cdot\frac1p-e^q\left(1-e^{-q}\right)=1
$$

Se escriben $p$ y $P$ con las variables $q$ y $Q$: $p=Qe^{-q}$ y $P=e^{-q}+\ln
Q$. Al integrar:

$$
F_1(q,Q)=-Qe^{-q}-Q\ln Q+Q
$$

{{< /details >}}

### Problema 61

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}P=q^{-4}\left(p^4-\dfrac12q^6\right)\\[2ex] Q=pq^{-1}\end{cases}
$$

{{< details "Solución" >}}

Como $P=Q^4-\frac12q^2$, solo cuenta la derivada de $-\frac12q^2$:

$$
c=-\frac{\partial Q}{\partial p}\,\frac{\partial}{\partial q}\left(-\frac{q^2}2\right)=\frac1q\cdot q=1
$$

Con $p=qQ$:

$$
F_1(q,Q)=\frac{q^2Q}2-\frac{Q^5}5
$$

{{< /details >}}

### Problema 62

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}P=-qp+q^5\\ Q=\ln(p-q^4)\end{cases}
$$

{{< details "Solución" >}}

$$
c=\frac{-4q^3}{p-q^4}\,(-q)-\frac{1}{p-q^4}\left(-p+5q^4\right)=\frac{p-q^4}{p-q^4}=1
$$

Con $p=q^4+e^Q$ y $P=-qe^Q$:

$$
F_1(q,Q)=\frac{q^5}5+qe^Q
$$

{{< /details >}}

### Problema 63

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}P=\ln\dfrac{P}{3q^3}\\[2ex] Q=\dfrac14qp\end{cases}
$$

**Nota:** en el logaritmo debe ir $p$ minúscula: $P=\ln\frac{p}{3q^3}$. Así se
resuelve aquí.

{{< details "Solución" >}}

$$
c=\frac p4\cdot\frac1p-\frac q4\cdot\left(-\frac3q\right)=\frac14+\frac34=1
$$

Con $p=4Q/q$ y $P=\ln\frac{4Q}{3q^4}$:

$$
F_1(q,Q)=4Q\ln q-Q\ln\frac{4Q}3+Q
$$

{{< /details >}}

### Problema 64

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}Q=(\gamma p)^{1/\alpha}q^{(1-\alpha)/\alpha}\\ P=(\gamma p)^{(\alpha-1)/\alpha}q^{(2\alpha-1)/\alpha}\end{cases}
$$

($\alpha$ y $\gamma$ son constantes).

{{< details "Solución" >}}

En el corchete se cancelan todas las potencias de $p$ y de $q$:

$$
c=\gamma\left[\frac{(1-\alpha)(\alpha-1)}{\alpha^2}-\frac{2\alpha-1}{\alpha^2}\right]=-\gamma
$$

La valencia es $-\gamma$, y vale 1 solo si $\gamma=-1$. Con $\gamma p=Q^\alpha
q^{\alpha-1}$ y $P=Q^{\alpha-1}q^\alpha$:

$$
F_1(q,Q)=-\frac{(qQ)^\alpha}\alpha
$$

{{< /details >}}

### Problema 65

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}Q=-pq\\[1ex] P=\ln\left(\dfrac1\alpha q^\gamma p^\alpha\right)\end{cases}
$$

($\alpha$ y $\gamma$ son constantes).

{{< details "Solución" >}}

$$
c=-p\cdot\frac\alpha p+q\cdot\frac\gamma q=\gamma-\alpha
$$

Es canónica si $\gamma\ne\alpha$, y tiene valencia 1 si $\gamma=\alpha+1$. Con
$p=-Q/q$ y $P=\alpha\ln(-Q)+(\gamma-\alpha)\ln q-\ln\alpha$:

$$
F_1(q,Q)=-(\gamma-\alpha)\,Q\ln q-\alpha Q\ln(-Q)+\alpha Q+Q\ln\alpha
$$

{{< /details >}}

### Problema 66

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}Q=-(bq)^{\alpha+1}p^{\alpha+2}\\ P=(bq)^{-\alpha}p^{-\alpha-1}\end{cases}
$$

($\alpha$ y $b$ son constantes).

{{< details "Solución" >}}

$$
c=b\left[(\alpha+1)^2-\alpha(\alpha+2)\right]=b
$$

Con $p=(-Q)^{1/(\alpha+2)}(bq)^{-(\alpha+1)/(\alpha+2)}$ y
$P=(bq)^{1/(\alpha+2)}(-Q)^{-(\alpha+1)/(\alpha+2)}$:

$$
F_1(q,Q)=(\alpha+2)\left(-bqQ\right)^{1/(\alpha+2)}
$$

{{< /details >}}

### Problema 67

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}Q=2\cosh qt\\[1ex] P=\dfrac p{t\operatorname{senh} qt}\end{cases}
$$

{{< details "Solución" >}}

$$
c=2t\operatorname{senh} qt\cdot\frac1{t\operatorname{senh} qt}=2
$$

La valencia es 2. Aquí $Q$ depende solo de $q$ y del tiempo, así que conviene la
generadora $F_2(q,P)$, con $Q=\partial F_2/\partial P$:

$$
F_2(q,P,t)=2P\cosh qt
$$

Se comprueba la otra condición: $\partial F_2/\partial q=2Pt\operatorname{senh}
qt=2p$.

{{< /details >}}

### Problema 68

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}Q=ap+\left(\dfrac{3q}{abt}\right)^{1/(b-1)}\\[2ex] P=-\dfrac{3q}a\end{cases}
$$

($a$ y $b$ son constantes).

{{< details "Solución" >}}

Como $P$ no depende de $p$, solo queda un término:

$$
c=-\frac{\partial Q}{\partial p}\frac{\partial P}{\partial q}=a\cdot\frac3a=3
$$

La valencia es 3. Se integra
$3p=\frac3a\left[Q-\left(\frac{3q}{abt}\right)^{1/(b-1)}\right]$ respecto de
$q$:

$$
F_1(q,Q,t)=\frac{3qQ}a-t(b-1)\left(\frac{3q}{abt}\right)^{b/(b-1)}
$$

{{< /details >}}

### Problema 69

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}Q=\ln q\\ P=pq\end{cases}
$$

{{< details "Solución" >}}

El corchete es $c=\frac1q\cdot q=1$. Como $Q$ depende solo de $q$, se usa $F_2$:

$$
F_2(q,P)=P\ln q
$$

{{< /details >}}

### Problema 70

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}Q=\ln\left(\dfrac p{\alpha q^{\alpha-1}}\right)\\[2ex] P=pq\end{cases}
$$

{{< details "Solución" >}}

$$
c=-\frac{\alpha-1}q\cdot q-\frac1p\cdot p=-\alpha
$$

La valencia es $-\alpha$. Con $p=\alpha q^{\alpha-1}e^Q$ y $P=\alpha q^\alpha
e^Q$:

$$
F_1(q,Q)=-\alpha q^\alpha e^Q
$$

{{< /details >}}

### Problema 71

Demostrar que la transformación $(q,p)\to(Q,P)$ es canónica y halle su función
generadora:

$$
\begin{cases}Q=-\gamma q\\ P=p+\exp(\gamma q-1)\end{cases}
$$

($\gamma$ es constante).

{{< details "Solución" >}}

El corchete es $c=-\gamma\cdot1=-\gamma$. Como $Q$ depende solo de $q$, se usa
$F_2$, con $-\gamma p=\partial F_2/\partial q$:

$$
F_2(q,P)=-\gamma qP+e^{\gamma q-1}
$$

{{< /details >}}

## Método de Hamilton-Jacobi

### Problema 72

Usando el método de Hamilton-Jacobi halle la ley de movimiento en cuadraturas
para el sistema descrito por el lagrangiano

$$
\mathcal L=\frac m2\left(\dot\rho^2+\rho^2\dot\varphi^2\right)-\frac{a\cos\varphi}{\rho^2},\quad (a=\text{const})
$$

{{< details "Solución" >}}

La ecuación de Hamilton-Jacobi es:

$$
\frac{\partial S}{\partial t}+\frac1{2m}\left[\left(\frac{\partial S}{\partial\rho}\right)^2+\frac1{\rho^2}\left(\left(\frac{\partial S}{\partial\varphi}\right)^2+2ma\cos\varphi\right)\right]=0
$$

Se separa con $S=-Et+S_\rho(\rho)+S_\varphi(\varphi)$ y la constante
$\beta=(S_\varphi')^2+2ma\cos\varphi$:

$$
S=-Et\pm\int\sqrt{2mE-\frac\beta{\rho^2}}\,d\rho\pm\int\sqrt{\beta-2ma\cos\varphi}\,d\varphi
$$

Las derivadas de $S$ respecto de $E$ y de $\beta$ son constantes. Eso da la ley
de movimiento:

$$
t-t_0=\pm\int\frac{m\,d\rho}{\sqrt{2mE-\beta/\rho^2}},\qquad \int\frac{d\varphi}{\sqrt{\beta-2ma\cos\varphi}}\mp\int\frac{d\rho}{\rho^2\sqrt{2mE-\beta/\rho^2}}=\text{const}
$$

Coincide con el resultado del [problema 49](#problema-49).

{{< /details >}}

### Problema 73

Usando el método de Hamilton-Jacobi halle la ley de movimiento en cuadraturas
para el sistema descrito por el lagrangiano

$$
\mathcal L=\frac m2\left(\dot r^2+r^2\dot\theta^2+r^2\operatorname{sen}^2\theta\,\dot\varphi^2\right)-a\dot\varphi\cos\theta
$$

{{< details "Solución" >}}

Con el hamiltoniano del [problema 57](#problema-57), la coordenada $\varphi$ es
cíclica y la acción se separa así:

$$
S=-Et+p_\varphi\varphi\pm\int\sqrt{2mE-\frac\beta{r^2}}\,dr\pm\int\sqrt{\Theta(\theta)}\,d\theta,\qquad \Theta=\beta-\frac{(p_\varphi+a\cos\theta)^2}{\operatorname{sen}^2\theta}
$$

Las derivadas de $S$ respecto de $E$, $\beta$ y $p_\varphi$ son constantes. Con
los signos positivos:

$$
\begin{aligned}t-t_0&=\int\frac{m\,dr}{\sqrt{2mE-\beta/r^2}}\\ \int\frac{d\theta}{\sqrt\Theta}&=\int\frac{dr}{r^2\sqrt{2mE-\beta/r^2}}+\text{const}\\ \varphi-\varphi_0&=\int\frac{p_\varphi+a\cos\theta}{\operatorname{sen}^2\theta\,\sqrt\Theta}\,d\theta\end{aligned}
$$

{{< /details >}}

### Problema 74

Usando el método de Hamilton-Jacobi halle la ley de movimiento en cuadraturas
para el sistema descrito por el lagrangiano

$$
\mathcal L=\frac m2\left(\dot x^2+x^4\dot y^2\right)-\frac{a\cosh y}{x^4}
$$

{{< details "Solución" >}}

Con el hamiltoniano del [problema 56](#problema-56) y la constante de separación
$\beta$:

$$
S=-Et\pm\int\sqrt{2m\left(E-\frac\beta{x^4}\right)}\,dx\pm\int\sqrt{2m(\beta-a\cosh y)}\,dy
$$

Las derivadas respecto de $E$ y de $\beta$ son constantes. Con los signos
positivos:

$$
t-t_0=\sqrt{\frac m2}\int\frac{x^2\,dx}{\sqrt{Ex^4-\beta}},\qquad \int\frac{dy}{\sqrt{\beta-a\cosh y}}=\int\frac{dx}{x^2\sqrt{Ex^4-\beta}}+\text{const}
$$

{{< /details >}}

### Problema 75

Un sistema es descrito por el hamiltoniano

$$
H=\frac{p_3^2}2+\frac{\omega_0^2q_3^2}2+a\frac{p_1^2}2\left(\frac{p_2^2}2+\frac{\omega_0^2q_2^2}2\right)+b\left(\frac{p_2^2}2+\frac{\omega_0^2q_2^2}2\right)\left(\frac{p_3^2}2+\frac{\omega_0^2q_3^2}2\right)
$$

Usando el método de Hamilton-Jacobi halle la ley de movimiento del sistema en
forma explícita ($a,b=\text{const}$).

{{< details "Solución" >}}

Las constantes de separación son $p_1$, $\varepsilon_2$ y $\varepsilon_3$. La
acción es:

$$
S=-E\,t+p_1q_1+\int\sqrt{2\varepsilon_2-\omega_0^2q_2^2}\,dq_2+\int\sqrt{2\varepsilon_3-\omega_0^2q_3^2}\,dq_3
$$

con $E=\varepsilon_3+\frac a2p_1^2\varepsilon_2+b\varepsilon_2\varepsilon_3$. Al
derivar respecto de cada constante:

$$
\begin{aligned}q_1-ap_1\varepsilon_2\,t&\;=\;\text{const}\\ \frac1{\omega_0}\operatorname{arcsen}\frac{\omega_0q_2}{\sqrt{2\varepsilon_2}}-\left(\frac a2p_1^2+b\varepsilon_3\right)t&\;=\;\text{const}\\ \frac1{\omega_0}\operatorname{arcsen}\frac{\omega_0q_3}{\sqrt{2\varepsilon_3}}-\left(1+b\varepsilon_2\right)t&\;=\;\text{const}\end{aligned}
$$

Al despejar las coordenadas se obtiene la ley de movimiento del
[problema 52](#problema-52).

{{< /details >}}

### Problema 76

Un sistema es descrito por el hamiltoniano

$$
H=\frac{p_1^2}2+\frac{\omega_0^2q_1^2}2+\frac{p_2^2}2+\frac{\omega_0^2q_2^2}2+\lambda\left(\frac{p_1^2}2+\frac{\omega_0^2q_1^2}2\right)\operatorname{sen}\left(\frac{p_2^2}2+\frac{\omega_0^2q_2^2}2\right)
$$

Usando el método de Hamilton-Jacobi halle la ley de movimiento del sistema en
forma explícita ($\lambda=\text{const}$).

{{< details "Solución" >}}

Las constantes de separación son las energías $\varepsilon_1$ y $\varepsilon_2$
de los dos osciladores:

$$
S=-\left(\varepsilon_1+\varepsilon_2+\lambda\varepsilon_1\operatorname{sen}\varepsilon_2\right)t+\sum_{i=1}^2\int\sqrt{2\varepsilon_i-\omega_0^2q_i^2}\,dq_i
$$

Las condiciones $\partial S/\partial\varepsilon_i=\text{const}$ dan:

$$
\begin{aligned}q_1&=\frac{\sqrt{2\varepsilon_1}}{\omega_0}\operatorname{sen}\left[\omega_0(1+\lambda\operatorname{sen}\varepsilon_2)\,t+\alpha_1\right]\\ q_2&=\frac{\sqrt{2\varepsilon_2}}{\omega_0}\operatorname{sen}\left[\omega_0(1+\lambda\varepsilon_1\cos\varepsilon_2)\,t+\alpha_2\right]\end{aligned}
$$

{{< /details >}}

### Problema 77

Un sistema es descrito por el hamiltoniano

$$
H=\frac{p^2}{2m}+\frac{m\omega_0^2q^2}2+\lambda\left(\frac{p^2}{2m}+\frac{m\omega_0^2q^2}2\right)^n
$$

Usando el método de Hamilton-Jacobi halle la ley de movimiento del sistema en
forma explícita ($\lambda,n=\text{const}$, $n\gt1$).

{{< details "Solución" >}}

Con la constante $\varepsilon$, la energía del oscilador:

$$
S=-\left(\varepsilon+\lambda\varepsilon^n\right)t+\int\sqrt{2m\varepsilon-m^2\omega_0^2q^2}\,dq
$$

La condición $\partial S/\partial\varepsilon=\text{const}$ es:

$$
\frac1{\omega_0}\operatorname{arcsen}\left(q\sqrt{\frac{m\omega_0^2}{2\varepsilon}}\right)-\left(1+\lambda n\varepsilon^{n-1}\right)t=\text{const}
$$

$$
q=\sqrt{\frac{2\varepsilon}{m\omega_0^2}}\,\operatorname{sen}\left[\omega_0\left(1+\lambda n\varepsilon^{n-1}\right)t+\alpha\right]
$$

{{< /details >}}

### Problema 78

Un sistema es descrito por el hamiltoniano

$$
H=\frac{p_1^2}2\left(\frac{p_2^2}2+\frac{\omega_0^2q_2^2}2\right)+\frac{\omega_0^2q_1^2}2
$$

Usando el método de Hamilton-Jacobi halle la ley de movimiento del sistema en
forma explícita.

{{< details "Solución" >}}

Las constantes son la energía $E$ y el valor $\varepsilon$ del paréntesis:

$$
S=-Et+\int\sqrt{\frac{2E-\omega_0^2q_1^2}\varepsilon}\,dq_1+\int\sqrt{2\varepsilon-\omega_0^2q_2^2}\,dq_2
$$

La condición $\partial S/\partial E=\text{const}$ da el primer oscilador:

$$
q_1=\frac{\sqrt{2E}}{\omega_0}\operatorname{sen}\psi,\qquad \psi=\omega_0\sqrt\varepsilon\,t+\alpha
$$

La condición $\partial S/\partial\varepsilon=\text{const}$ es:

$$
\frac1{\omega_0}\operatorname{arcsen}\frac{\omega_0q_2}{\sqrt{2\varepsilon}}=\frac1{2\varepsilon^{3/2}}\int\sqrt{2E-\omega_0^2q_1^2}\,dq_1+\text{const}
$$

La integral se hace con $q_1(t)$. El resultado es el del
[problema 51](#problema-51):

$$
q_2=\frac{\sqrt{2\varepsilon}}{\omega_0}\operatorname{sen}\left[\frac{\omega_0E}{2\varepsilon}\left(t+\frac{\operatorname{sen}2\psi}{2\omega_0\sqrt\varepsilon}\right)+\beta\right]
$$

{{< /details >}}

### Problema 79

Un sistema es descrito por el hamiltoniano

$$
H=\frac{p_1^2}{2m}+\frac{m\omega_0^2q_1^2}2\left(\frac{p_2^2}{2m}+\frac{m\omega_0^2q_2^2}2\right)
$$

Usando el método de Hamilton-Jacobi halle la ley de movimiento del sistema en
forma explícita ($a,b=\text{const}$).

**Nota:** las constantes $a$ y $b$ no aparecen en este hamiltoniano.

{{< details "Solución" >}}

Con las constantes $E$ y $\varepsilon$ (el valor del paréntesis):

$$
S=-Et+\int\sqrt{2mE-m^2\omega_0^2\varepsilon q_1^2}\,dq_1+\int\sqrt{2m\varepsilon-m^2\omega_0^2q_2^2}\,dq_2
$$

Las condiciones $\partial S/\partial E=\text{const}$ y $\partial
S/\partial\varepsilon=\text{const}$ dan la ley de movimiento del
[problema 55](#problema-55):

$$
\begin{aligned}q_1&=\sqrt{\frac{2E}{m\omega_0^2\varepsilon}}\,\operatorname{sen}\psi,\qquad \psi=\omega_0\sqrt\varepsilon\,t+\alpha\\ q_2&=\sqrt{\frac{2\varepsilon}{m\omega_0^2}}\,\operatorname{sen}\left[\frac{\omega_0E}{2\varepsilon}\left(t-\frac{\operatorname{sen}2\psi}{2\omega_0\sqrt\varepsilon}\right)+\beta\right]\end{aligned}
$$

{{< /details >}}
