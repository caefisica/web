---
title: "Física Matemática III: examen final 2022-I"
layout: "exam"
exam: "Examen final"
semester: "2022-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/1lhG_K3-kmxb2O0-pG4AF1iL1r5XsMZC2/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 24 de agosto de 2022. Duración: 2 horas y 30 minutos. Cada problema
vale 5 puntos.

## Problema 1

**Disco sobre un plano móvil.** Un disco de masa $m$ y de radio $a$ rueda sin
deslizamiento sobre un plano de masa $M$ y ángulo de inclinación $\phi$. El
plano inclinado es libre de deslizarse sin fricción sobre una superficie
horizontal. Describa el movimiento mediante la técnica del Lagrangiano.

{{< details "Solución" >}}

Sea $X$ la posición horizontal del plano y $s$ la distancia que baja el disco
sobre él, con la horizontal de la bajada en el sentido de $X$. El centro del
disco tiene velocidad horizontal $\dot{X} + \dot{s}\cos\phi$ y vertical
$-\dot{s}\operatorname{sen}\phi$. Como rueda sin deslizar, gira con $\dot{s}/a$
y su momento de inercia es $ma^2/2$:

$$
L = \frac{M}{2}\dot{X}^2 + \frac{m}{2}\left(\dot{X}^2 + \dot{s}^2 + 2\dot{X}\dot{s}\cos\phi\right) + \frac{m}{4}\dot{s}^2 + mgs\operatorname{sen}\phi
$$

Las ecuaciones de Euler-Lagrange son

$$
(M+m)\ddot{X} + m\ddot{s}\cos\phi = 0
$$

$$
\frac{3}{2}\ddot{s} + \ddot{X}\cos\phi = g\operatorname{sen}\phi
$$

La primera dice que se conserva el momento lineal horizontal. Al resolver el
sistema,

$$
\ddot{s} = \frac{2(M+m)\,g\operatorname{sen}\phi}{3M + m(1+2\operatorname{sen}^2\phi)}, \qquad \ddot{X} = -\frac{mg\operatorname{sen}2\phi}{3M + m(1+2\operatorname{sen}^2\phi)}
$$

Las dos aceleraciones son constantes. El disco baja y el plano retrocede. Si $M
\to \infty$, el plano queda quieto y $\ddot{s} =
\frac{2}{3}g\operatorname{sen}\phi$.

{{< /details >}}

## Problema 2

**Geodésica en la esfera.** Halle la geodésica sobre una esfera de radio $R$.

{{< details "Solución" >}}

Con $\theta$ el ángulo polar y $\varphi(\theta)$ la curva, la longitud es

$$
s = R\int\sqrt{1+\operatorname{sen}^2\theta\,\varphi'^2}\,d\theta
$$

El integrando no depende de $\varphi$, por lo que

$$
\frac{\operatorname{sen}^2\theta\,\varphi'}{\sqrt{1+\operatorname{sen}^2\theta\,\varphi'^2}} = c \quad\Rightarrow\quad \varphi' = \frac{c}{\operatorname{sen}\theta\sqrt{\operatorname{sen}^2\theta-c^2}}
$$

Con el cambio $u = \cot\theta$, $du = -d\theta/\operatorname{sen}^2\theta$:

$$
\varphi - \varphi_0 = -\int\frac{c\,du}{\sqrt{1-c^2-c^2u^2}} = \arccos\frac{\cot\theta}{k}, \qquad k = \frac{\sqrt{1-c^2}}{c}
$$

Entonces $\cot\theta = k\cos(\varphi-\varphi_0)$. Al multiplicar por
$R\operatorname{sen}\theta$,

$$
z = k\left(x\cos\varphi_0 + y\operatorname{sen}\varphi_0\right)
$$

Es un plano que pasa por el centro. La geodésica es el corte de ese plano con la
esfera: un arco de círculo máximo.

{{< /details >}}

## Problema 3

**Ecuaciones hidromagnéticas.** Las ecuaciones hidromagnéticas linealizadas son:

$$
\begin{aligned}
\nabla\times\vec{E} &= -\frac{\partial\vec{H}}{\partial t}, & \nabla\times\vec{H} &= 4\pi\vec{J}, \\
\nabla\cdot\vec{H} &= 0, & \vec{E} &= -\vec{u}\times\vec{H}_0, \\
\frac{\partial p}{\partial t} &= a^2\rho_0\nabla\cdot\vec{u}, & \rho_0\frac{\partial\vec{u}}{\partial t} &= -\nabla p + \vec{J}\times\vec{H}_0
\end{aligned}
$$

Evalúe

$$
\frac{\partial}{\partial t}\left(\nabla\cdot\vec{E}\right)
$$

de donde $a$, $\rho_0$ y $p$ son escalares y $\vec{H}_0$ es un vector constante.

{{< details "Solución" >}}

Como $\vec{H}_0$ es constante,

$$
\nabla\cdot\vec{E} = -\nabla\cdot(\vec{u}\times\vec{H}_0) = -\vec{H}_0\cdot(\nabla\times\vec{u})
$$

Se deriva respecto del tiempo y se usa la ecuación de movimiento. El rotacional
de $\nabla p$ es cero:

$$
\frac{\partial}{\partial t}(\nabla\cdot\vec{E}) = -\frac{1}{\rho_0}\vec{H}_0\cdot\nabla\times(\vec{J}\times\vec{H}_0)
$$

La divergencia de $\vec{J}$ es cero, porque $4\pi\vec{J}$ es un rotacional.
Queda $\nabla\times(\vec{J}\times\vec{H}_0) = (\vec{H}_0\cdot\nabla)\vec{J}$ y

$$
\frac{\partial}{\partial t}(\nabla\cdot\vec{E}) = -\frac{1}{\rho_0}(\vec{H}_0\cdot\nabla)(\vec{H}_0\cdot\vec{J})
$$

{{< /details >}}

## Problema 4

**Ecuación para la presión.** Utilizando el enunciado del problema (3).
Demuestre que:

$$
\left[\frac{\partial^4}{\partial t^4} - (A^2-a^2)\nabla^2\frac{\partial^2}{\partial t^2} - a^2A^2\nabla^2\frac{\partial^2}{\partial y^2}\right]p = 0
$$

donde $A^2 = H_0^2/4\pi\rho_0$.

**Nota:** la conservación de la masa lleva el signo contrario, $\partial
p/\partial t = -a^2\rho_0\nabla\cdot\vec{u}$. Con ese signo se cambia $a^2$ por
$-a^2$ en el resultado. La solución usa el signo impreso, con el que la ecuación
pedida es correcta.

{{< details "Solución" >}}

El campo constante apunta en $y$: $\vec{H}_0 = H_0\hat{y}$. Se deriva la
ecuación de $p$ y se reemplaza la de $\vec{u}$:

$$
\frac{\partial^2p}{\partial t^2} = -a^2\nabla^2p + a^2\nabla\cdot(\vec{J}\times\vec{H}_0)
$$

Como $4\pi\nabla\times\vec{J} = -\nabla^2\vec{H}$, el último término es
$\vec{H}_0\cdot(\nabla\times\vec{J}) = -\frac{H_0}{4\pi}\nabla^2H_y$:

$$
\frac{\partial^2p}{\partial t^2} = -a^2\nabla^2p - \frac{a^2H_0}{4\pi}\nabla^2H_y \tag{1}
$$

De $\partial\vec{H}/\partial t = \nabla\times(\vec{u}\times\vec{H}_0)$ sale la
componente $y$:

$$
\frac{\partial H_y}{\partial t} = H_0\left(\frac{\partial u_y}{\partial y} - \nabla\cdot\vec{u}\right)
$$

La fuerza $\vec{J}\times\vec{H}_0$ no tiene componente $y$, así que
$\rho_0\,\partial u_y/\partial t = -\partial p/\partial y$. Al derivar otra vez,

$$
\frac{\partial^2H_y}{\partial t^2} = -\frac{H_0}{\rho_0}\left(\frac{\partial^2p}{\partial y^2} + \frac{1}{a^2}\frac{\partial^2p}{\partial t^2}\right) \tag{2}
$$

Se deriva (1) dos veces respecto del tiempo y se reemplaza (2):

$$
\frac{\partial^4p}{\partial t^4} = -a^2\nabla^2\frac{\partial^2p}{\partial t^2} + a^2A^2\nabla^2\frac{\partial^2p}{\partial y^2} + A^2\nabla^2\frac{\partial^2p}{\partial t^2}
$$

Al pasar todo al primer miembro se obtiene la ecuación pedida.

{{< /details >}}
