---
title: "Mecánica Clásica II: práctica calificada 1, 2018-I"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2018-I"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1I_sElSUfJrTSSHUSW2JzvBG0SCxsQHJm/view"
date: 2026-12-22
draft: false
math: true
---

Tema: movimiento restringido.

## Problema 1

Una partícula se mueve por un elipsoide. La fuerza que actúa sobre la partícula
es $\vec F = -m\omega^2\vec r$.

a) Escriba la ecuación de ligadura.

b) Halle los multiplicadores de Lagrange.

c) Halle las primeras integrales.

d) Demuestre que

$$
I = \frac12\left(\nabla f\right)^2\left(\dot{\vec r}\cdot\frac{d}{dt}\nabla f
\;-\; 2\omega^2\right)
$$

es una magnitud que se conserva.

{{< details "Solución" >}}

**a)** Con los semiejes $a_1$, $a_2$, $a_3$, la ligadura es

$$f(\vec r) = \sum_i \frac{x_i^2}{a_i^2} - 1 = 0.$$

**b)** La ecuación de movimiento es $m\ddot{\vec r} = -m\omega^2\vec r +
\lambda\nabla f$. La velocidad es tangente a la superficie, así que $\nabla
f\cdot\dot{\vec r} = 0$. Derivamos esta condición:

$$\dot{\vec r}\cdot\frac{d}{dt}\nabla f + \nabla f\cdot\ddot{\vec r} = 0.$$

Sobre el elipsoide, $\nabla f\cdot\vec r = 2\sum_i x_i^2/a_i^2 = 2$. Al
reemplazar $\ddot{\vec r}$ queda

$$
\lambda = \frac{m}{(\nabla f)^2}\left(2\omega^2 - \dot{\vec r}\cdot
\frac{d}{dt}\nabla f\right).
$$

**c)** La ligadura no depende del tiempo y su reacción no hace trabajo. La
fuerza dada viene del potencial $\tfrac12 m\omega^2 r^2$. Por eso se conserva la
energía

$$E = \tfrac12 m\dot{\vec r}^{\,2} + \tfrac12 m\omega^2 r^2.$$

La otra integral es la magnitud $I$ de la parte d.

**d)** Llamamos $G = (\nabla f)^2$ y $B = \dot{\vec r}\cdot\frac{d}{dt}\nabla
f$, de modo que $I = \tfrac12 G(B - 2\omega^2)$. De la parte b, $B - 2\omega^2 =
-\lambda G/m$.

Para derivar $B$ escribimos sus componentes:

$$
B = \sum_i \frac{2\dot x_i^2}{a_i^2},\qquad \dot B = \sum_i
\frac{4\dot x_i\ddot x_i}{a_i^2},\qquad \ddot x_i = -\omega^2 x_i +
\frac{\lambda}{m}\frac{2x_i}{a_i^2}.
$$

El término con $\omega^2$ se anula, porque $\sum_i x_i\dot x_i/a_i^2 = 0$. Como
$G = \sum_i 4x_i^2/a_i^4$, su derivada es $\dot G = \sum_i 8x_i\dot x_i/a_i^4$,
y entonces $\dot B = \lambda\dot G/m$. Por lo tanto

$$
\dot I = \frac12\dot G\left(-\frac{\lambda G}{m}\right) +
\frac12 G\,\frac{\lambda\dot G}{m} = 0.
$$

{{< /details >}}

## Problema 2

Una partícula se desplaza por una esfera en el campo $U = \tfrac12\sum_n k_n
x_n^2$.

a) Escriba la ecuación de ligadura.

b) Halle la ecuación de Lagrange de primer género.

c) Halle los multiplicadores de Lagrange.

{{< details "Solución" >}}

**a)** Para una esfera de radio $R$, $f = \sum_n x_n^2 - R^2 = 0$.

**b)** Con $\nabla f = 2\vec r$, para cada componente se tiene

$$m\ddot x_n = -k_n x_n + 2\lambda x_n.$$

**c)** Multiplicamos por $x_n$ y sumamos. Al derivar dos veces la ligadura se
obtiene $\vec r\cdot\ddot{\vec r} = -v^2$, así que

$$\lambda = \frac{1}{2R^2}\left(\sum_n k_n x_n^2 - mv^2\right).$$

La energía $E = \tfrac12 mv^2 + \tfrac12\sum_n k_n x_n^2$ se conserva. Con ella,
el multiplicador depende solo de la posición:

$$\lambda = \frac{1}{R^2}\left(\sum_n k_n x_n^2 - E\right).$$

{{< /details >}}

## Problema 3

Una partícula de masa $m$ se mueve por la intersección de una esfera lisa de
radio $a$ y un plano horizontal que se mueve en la dirección vertical según la
ley $z = a\sin\omega t$.

a) Escriba las ecuaciones de ligadura.

b) Halle las ecuaciones de Lagrange de primer género.

c) Determine la fuerza de reacción de las ligaduras. Considere el intervalo $0
\le t \le \pi/2\omega$.

{{< details "Solución" >}}

El enunciado no menciona la gravedad, así que no la incluimos. Si actúa, solo
agrega $mg$ a la reacción vertical del plano.

**a)** Las ligaduras son

$$f_1 = x^2 + y^2 + z^2 - a^2 = 0,\qquad f_2 = z - a\sin\omega t = 0.$$

**b)** Las ecuaciones de movimiento son

$$
m\ddot x = 2\lambda_1 x,\qquad m\ddot y = 2\lambda_1 y,\qquad
m\ddot z = 2\lambda_1 z + \lambda_2.
$$

**c)** De las ligaduras, la distancia al eje vertical es $\rho = a\cos\omega t$.
Las dos primeras ecuaciones conservan $\rho^2\dot\varphi$. Si $\dot\varphi_0$ es
la velocidad angular en $t = 0$,

$$
\dot\varphi = \frac{\dot\varphi_0}{\cos^2\omega t},\qquad
\varphi = \varphi_0 + \frac{\dot\varphi_0}{\omega}\tan\omega t.
$$

La aceleración radial es $\ddot\rho - \rho\dot\varphi^2$, de donde

$$
2\lambda_1 = -m\left(\omega^2 + \frac{\dot\varphi_0^2}{\cos^4\omega t}\right),
\qquad \lambda_2 = ma\dot\varphi_0^2\,\frac{\sin\omega t}{\cos^4\omega t}.
$$

La reacción de la esfera es $2\lambda_1\vec r$ y la del plano es $\lambda_2\hat
z$. La suma es

$$
\vec R = -m\omega^2\vec r - \frac{m\dot\varphi_0^2}{\cos^4\omega t}
\left(x\,\hat x + y\,\hat y\right).
$$

Si $\dot\varphi_0 \neq 0$, la reacción crece sin límite cuando $t \to
\pi/2\omega$, porque el círculo se reduce a un punto.

{{< /details >}}

## Problema 4

Una partícula de masa $m$ se mueve en el campo terrestre por la superficie de un
cilindro liso, con eje vertical, que se expande con velocidad constante
$\dot\rho_0$.

a) Escriba la ecuación de ligadura.

b) Halle las ecuaciones de Lagrange de primer género.

c) Determine la fuerza de reacción de la ligadura.

{{< details "Solución" >}}

**a)** Si $\rho_0$ es el radio inicial, el radio en el instante $t$ es
$\rho(t) = \rho_0 + \dot\rho_0 t$ y

$$f = x^2 + y^2 - \left(\rho_0 + \dot\rho_0 t\right)^2 = 0.$$

**b)** Con el eje $z$ hacia arriba,

$$m\ddot x = 2\lambda x,\qquad m\ddot y = 2\lambda y,\qquad m\ddot z = -mg.$$

**c)** El cilindro no hace torque alrededor de su eje, así que
$\rho^2\dot\varphi = \rho_0^2\dot\varphi_0$. Como $\ddot\rho = 0$, la
aceleración radial es $-\rho\dot\varphi^2$:

$$
2\lambda = -\frac{m\dot\varphi_0^2\rho_0^4}{\rho^4},\qquad
\vec R = -\frac{m\dot\varphi_0^2\rho_0^4}{(\rho_0 + \dot\rho_0 t)^3}\,\hat\rho.
$$

El movimiento completo es

$$
\varphi = \varphi_0 + \frac{\dot\varphi_0\rho_0 t}{\rho_0 + \dot\rho_0 t},
\qquad z = z_0 + \dot z_0 t - \tfrac12 gt^2.
$$

{{< /details >}}
