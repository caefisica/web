---
title: "Mecánica Clásica I: examen final 2022-I"
layout: "exam"
exam: "Examen final"
semester: "2022-I"
author: "moises-humberto-garcia-santivanez"
original: "https://drive.google.com/file/d/1AICqDupSdrzNRwcKbsOkyu8ST35G6E4C/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Una partícula de masa $m_1$ y energía $T_{1i}$ colisiona elásticamente con una
partícula con masa $m_2$ que se encuentra en reposo. Si luego de la colisión la
masa $m_2$ forma un ángulo $\theta_2$ con la dirección original de movimiento de
la masa $m_1$, determine la energía final, $T_{2f}$, de la partícula de masa
$m_2$. Demuestre que $T_{2f}$ tiene un valor máximo si la colisión es frontal, y
que en este caso la energía perdida por la partícula incidente en la colisión
es:

$$T_{1i}-T_{1f} = \frac{4m_1m_2}{(m_1+m_2)^2}\,T_{1i}.$$

{{< details "Solución" >}}
Sean $\vec p$ el momento inicial de $m_1$ y $\vec p_2$ el momento final de
$m_2$. El momento final de $m_1$ es $\vec p-\vec p_2$. La energía se conserva:

$$\frac{p^2}{2m_1} = \frac{p^2-2pp_2\cos\theta_2+p_2^2}{2m_1} + \frac{p_2^2}{2m_2}.$$

Despejamos $p_2$:

$$p_2 = \frac{2m_2}{m_1+m_2}\,p\cos\theta_2.$$

La energía final de $m_2$ es $p_2^2/2m_2$, con $p^2=2m_1T_{1i}$:

$$T_{2f} = \frac{4m_1m_2}{(m_1+m_2)^2}\,T_{1i}\cos^2\theta_2.$$

El máximo está en $\theta_2=0$, la colisión frontal. La energía que pierde $m_1$
es la que gana $m_2$, así que en ese caso $T_{1i}-T_{1f}=T_{2f}$ es la expresión
pedida.
{{< /details >}}

## Problema 2

Una partícula de masa $m_1$ y momentum $p_1$ colisiona con una partícula en
reposo de masa $m_2$. Inmediatamente luego de colisionar cierta reacción ocurre
y dos partículas de masas $m_3$ y $m_4$ son el resultado de esta colisión,
dispersándose con ángulos $\theta_3$ y $\theta_4$ (ver figura). Determine la
energía $Q$ que es absorbida en la reacción en términos de las masas, ángulos y
$p_1$.

{{< svg src="colision.typ" alt="La masa m1 llega por la izquierda hasta m2. Después, m3 sale hacia arriba con ángulo theta 3 y m4 sale hacia abajo con ángulo theta 4." >}}

{{< details "Solución" >}}
El momento se conserva en las dos direcciones:

$$p_1 = p_3\cos\theta_3 + p_4\cos\theta_4, \qquad 0 = p_3\sin\theta_3 - p_4\sin\theta_4.$$

La solución es

$$p_3 = \frac{p_1\sin\theta_4}{\sin(\theta_3+\theta_4)}, \qquad p_4 = \frac{p_1\sin\theta_3}{\sin(\theta_3+\theta_4)}.$$

La energía absorbida es la energía cinética que falta al final:

$$Q = \frac{p_1^2}{2m_1} - \frac{p_3^2}{2m_3} - \frac{p_4^2}{2m_4} = \frac{p_1^2}{2}\left[\frac{1}{m_1} - \frac{1}{\sin^2(\theta_3+\theta_4)}\left(\frac{\sin^2\theta_4}{m_3}+\frac{\sin^2\theta_3}{m_4}\right)\right].$$
{{< /details >}}

## Problema 3

Un disco circular de radio $a$ descansa en el plano $xy$ con centro en el origen
de coordenadas. La mitad del disco por encima del eje $X$ tiene una densidad
superficial de área $\sigma$, y la otra mitad del disco por debajo del eje $X$
tiene una densidad $2\sigma$. Determine el centro de masas $G$, y los momentos
de inercia alrededor de los ejes $X$, $Y$ y $Z$, así como con respecto a un eje
paralelo que pasa por $G$.

{{< details "Solución" >}}
La masa total es

$$M = \frac{\pi a^2}{2}(\sigma+2\sigma) = \frac{3\pi a^2\sigma}{2}.$$

El centro de masas de medio disco está a $\dfrac{4a}{3\pi}$ del diámetro. La
mitad de arriba tiene masa $M/3$ y la de abajo $2M/3$:

$$x_G = 0, \qquad y_G = \frac{4a}{3\pi}\left(\frac{1}{3}-\frac{2}{3}\right) = -\frac{4a}{9\pi}.$$

Cada medio disco de masa $\mu$ tiene momentos $\frac{1}{4}\mu a^2$ alrededor de
$X$ y de $Y$. Sumamos los dos:

$$I_X = I_Y = \frac{Ma^2}{4} = \frac{3\pi\sigma a^4}{8}, \qquad I_Z = I_X+I_Y = \frac{Ma^2}{2} = \frac{3\pi\sigma a^4}{4}.$$

Para los ejes paralelos que pasan por $G$ usamos el teorema de Steiner. $G$ está
sobre el eje $Y$, así que ese momento no cambia:

$$I_X^G = Ma^2\left(\frac{1}{4}-\frac{16}{81\pi^2}\right), \qquad I_Y^G = \frac{Ma^2}{4}, \qquad I_Z^G = Ma^2\left(\frac{1}{2}-\frac{16}{81\pi^2}\right).$$
{{< /details >}}

## Problema 4

a) Reduzca el sistema de fuerzas que actúan sobre el cubo de la figura a una
sola fuerza equivalente que actúe en el centro del cubo más un par compuesto de
dos fuerzas que actúan en las esquinas adyacentes.

b) Reduzca el sistema a uno de dos fuerzas y diga exactamente dónde actuarían
dichas fuerzas.

c) Reduzca el sistema del cubo a un sistema de una sola fuerza más un torque
paralelo a él.

{{< svg src="cubo.typ" alt="Cubo de 1 pie de lado. Cara superior: 4 lb hacia arriba en la esquina posterior izquierda, 3 lb hacia abajo en la posterior derecha, 8 lb hacia la izquierda en la frontal izquierda y 2 lb hacia la derecha en la frontal derecha. Cara inferior: 8 lb hacia abajo en la esquina frontal izquierda y 7 lb hacia abajo en la frontal derecha." >}}

{{< details "Solución" >}}
Ponemos el origen en el centro del cubo, con $x$ hacia la derecha, $y$ hacia
atrás y $z$ hacia arriba. Las fuerzas están en libras y las distancias en pies.
La fuerza total es

$$\mathbf R = (2-8)\,\hat{\mathbf x} + (4-3-8-7)\,\hat{\mathbf z} = -6\,\hat{\mathbf x} - 14\,\hat{\mathbf z}.$$

Cada fuerza actúa en una esquina de coordenadas $\pm\frac12$. Al sumar los seis
productos $\mathbf r\times\mathbf F$ queda el torque respecto del centro:

$$\mathbf N = 8\,\hat{\mathbf x} - 3\,\hat{\mathbf z}\ \text{lb pie}.$$

**a)** La fuerza $\mathbf R$ actúa en el centro. El torque no tiene componente
$y$, así que el par puede actuar en los extremos de una arista paralela a $y$.
Ponemos $\mathbf F$ en la esquina posterior y $-\mathbf F$ en la frontal. La
separación es $\hat{\mathbf y}$, de modo que

$$\hat{\mathbf y}\times\mathbf F = F_z\,\hat{\mathbf x} - F_x\,\hat{\mathbf z} = \mathbf N \quad\Rightarrow\quad \mathbf F = 3\,\hat{\mathbf x} + 8\,\hat{\mathbf z}.$$

Sirve cualquiera de las cuatro aristas paralelas a $y$, porque un par produce el
mismo torque en todo punto.

**b)** Formamos el mismo torque con un par que tenga una de sus fuerzas en el
centro del cubo y la otra en el centro de la cara posterior. La separación ahora
es $\frac12\hat{\mathbf y}$, así que las fuerzas del par son el doble,
$\pm(6\,\hat{\mathbf x}+16\,\hat{\mathbf z})$. La que está en el centro se suma
con $\mathbf R$. Quedan dos fuerzas:

- En el centro de la cara posterior, $(0, \frac12, 0)$: $\mathbf F_1 =
  6\,\hat{\mathbf x}+16\,\hat{\mathbf z}$.
- En el centro del cubo: $\mathbf F_2 = -12\,\hat{\mathbf x}-30\,\hat{\mathbf
  z}$.

La reducción no es única. Otra separación da otro par de fuerzas.

**c)** El torque paralelo a $\mathbf R$ es la proyección de $\mathbf N$. Con
$\mathbf R\cdot\mathbf N = -48+42 = -6$ y $R^2 = 232$:

$$\mathbf N_\parallel = \frac{\mathbf R\cdot\mathbf N}{R^2}\,\mathbf R = \frac{9}{58}\,\hat{\mathbf x} + \frac{21}{58}\,\hat{\mathbf z}, \qquad |\mathbf N_\parallel| = \frac{6}{\sqrt{232}} \approx 0{,}39\ \text{lb pie}.$$

La fuerza $\mathbf R$ actúa sobre una recta paralela a ella que pasa por

$$\mathbf r_0 = \frac{\mathbf R\times\mathbf N}{R^2} = -\frac{65}{116}\,\hat{\mathbf y} \approx -0{,}56\,\hat{\mathbf y}.$$

Ese punto está a $0{,}56$ pies del centro hacia el frente, un poco fuera del
cubo. El torque $\mathbf N_\parallel$ tiene sentido opuesto a $\mathbf R$.
{{< /details >}}

## Problema 5

Demuestre que si el Sol estuviera rodeado por una nube esférica de polvo de
densidad uniforme $\rho$, el campo gravitacional dentro de la nube de polvo
sería:

$$\mathbf g = -\left(\frac{MG}{r^2}+\frac{4\pi}{3}\rho Gr\right)\frac{\mathbf r}{r},$$

donde $M$ es la masa del Sol, y $\mathbf r$ es un vector desde el Sol a
cualquier punto en la nube de polvo.

{{< details "Solución" >}}
La distribución tiene simetría esférica, así que $\mathbf g = g(r)\,\mathbf
r/r$. Aplicamos la ley de Gauss, $\oint\mathbf g\cdot d\mathbf S = -4\pi
GM_{int}$, a una esfera de radio $r$ con centro en el Sol:

$$4\pi r^2g(r) = -4\pi G\left(M+\frac{4\pi}{3}\rho r^3\right).$$

Despreciamos el volumen del Sol frente al de la nube. El polvo que está fuera de
la esfera no contribuye. Al dividir por $4\pi r^2$ queda

$$g(r) = -\left(\frac{MG}{r^2}+\frac{4\pi}{3}\rho Gr\right).$$
{{< /details >}}

## Problema 6

Asumiendo que la Tierra es una esfera de densidad uniforme, con radio $a$ y masa
$M$, determine la intensidad del campo gravitacional y el potencial
gravitacional en todo punto dentro y fuera de la Tierra (considere $\mathcal
G=0$ a una distancia infinita).

{{< details "Solución" >}}
Aplicamos la ley de Gauss. Fuera de la Tierra la masa encerrada es $M$, y dentro
es $Mr^3/a^3$:

$$\vec g = -\frac{GM}{r^2}\,\hat r \quad (r\geq a), \qquad \vec g = -\frac{GMr}{a^3}\,\hat r \quad (r\leq a).$$

El potencial cumple $\vec g=-\nabla\mathcal G$ y es cero en el infinito. Fuera:

$$\mathcal G(r) = -\frac{GM}{r} \quad (r\geq a).$$

Dentro integramos desde la superficie, donde $\mathcal G(a)=-GM/a$:

$$\mathcal G(r) = -\frac{GM}{a} - \frac{GM}{2a^3}(a^2-r^2) = -\frac{GM}{2a^3}(3a^2-r^2) \quad (r\leq a).$$

En el centro el campo es cero y el potencial vale $-\dfrac{3GM}{2a}$.
{{< /details >}}
