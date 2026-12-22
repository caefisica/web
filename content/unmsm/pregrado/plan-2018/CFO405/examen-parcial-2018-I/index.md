---
title: "Mecánica Clásica I: examen parcial 2018-I"
layout: "exam"
exam: "Examen parcial"
semester: "2018-I"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/104v-hfj5tH8N9Ak48WJvp_VCZPcR9zL0/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

De las dos primeras leyes de Kepler, halladas empíricamente, se conoce que todos
los planetas del sistema solar describen órbitas elípticas con foco en el centro
del Sol y que la velocidad sectorial del planeta con respecto al foco es
constante. Basándose en estas leyes, determine la aceleración $\vec a$ de
cualquier planeta, como función de su distancia al Sol.

Sugerencia: use coordenadas polares y emplee la ecuación de la elipse en la
forma $\rho = \dfrac{p}{1+\varepsilon\cos\varphi}$, y la expresión para la
velocidad sectorial de la forma $\vec\sigma = \frac{1}{2}\rho^2\dot\varphi\,\hat
e_z = \vec\sigma_0$.

{{< details "Solución" >}}
En coordenadas polares la aceleración es

$$\vec a = (\ddot\rho - \rho\dot\varphi^2)\,\hat e_\rho + \frac{1}{\rho}\frac{d}{dt}(\rho^2\dot\varphi)\,\hat e_\varphi.$$

Como $\rho^2\dot\varphi = 2\sigma_0$ es constante, la componente en $\hat
e_\varphi$ es cero.

Para la componente radial derivamos $\dfrac{1}{\rho} =
\dfrac{1+\varepsilon\cos\varphi}{p}$ respecto del tiempo:

$$\frac{\dot\rho}{\rho^2} = \frac{\varepsilon\sin\varphi}{p}\,\dot\varphi \quad\Rightarrow\quad \dot\rho = \frac{2\sigma_0\varepsilon}{p}\sin\varphi.$$

Derivamos otra vez y usamos $\dot\varphi = 2\sigma_0/\rho^2$:

$$\ddot\rho = \frac{4\sigma_0^2}{p\rho^2}\,\varepsilon\cos\varphi = \frac{4\sigma_0^2}{p\rho^2}\left(\frac{p}{\rho}-1\right) = \frac{4\sigma_0^2}{\rho^3} - \frac{4\sigma_0^2}{p\rho^2}.$$

Además $\rho\dot\varphi^2 = 4\sigma_0^2/\rho^3$, que cancela el primer término.
Queda

$$\vec a = -\frac{4\sigma_0^2}{p}\,\frac{1}{\rho^2}\,\hat e_\rho.$$

La aceleración apunta al Sol y decrece con el cuadrado de la distancia.
{{< /details >}}

## Problema 2

Construir el lagrangiano de un péndulo matemático de masa $m$ y longitud $l$,
que se encuentra en el campo homogéneo de la Tierra bajo la acción de una fuerza
de resistencia $\vec F_{res} = -\beta\vec v$. Escriba las ecuaciones de
Lagrange.

{{< details "Solución" >}}
Sea $\varphi$ el ángulo desde la vertical. Sin resistencia,

$$L = \frac{1}{2}ml^2\dot\varphi^2 + mgl\cos\varphi.$$

La resistencia no viene de un potencial. Entra como fuerza generalizada:

$$Q_\varphi = \vec F_{res}\cdot\frac{\partial\vec r}{\partial\varphi} = -\beta(l\dot\varphi)\,l = -\beta l^2\dot\varphi.$$

La ecuación $\dfrac{d}{dt}\dfrac{\partial L}{\partial\dot\varphi} -
\dfrac{\partial L}{\partial\varphi} = Q_\varphi$ da

$$\ddot\varphi + \frac{\beta}{m}\dot\varphi + \frac{g}{l}\sin\varphi = 0.$$

También hay un lagrangiano que incluye la resistencia y da la misma ecuación sin
fuerza generalizada:

$$L' = e^{\beta t/m}\left(\frac{1}{2}ml^2\dot\varphi^2 + mgl\cos\varphi\right).$$
{{< /details >}}

## Problema 3

Construya la expresión para la energía generalizada y la ecuación de movimiento
para el sistema unidimensional descrito por el lagrangiano

$$L = \frac{m\dot x^2}{2} + a e^{-\gamma t}(\dot x - \gamma x) - \frac{kx^2}{2},$$

donde $a$ y $\gamma$ son constantes. Halle, de ser posible, las integrales de
movimiento.

{{< details "Solución" >}}
El momento es $\dfrac{\partial L}{\partial\dot x} = m\dot x + ae^{-\gamma t}$.
La energía generalizada es

$$H = \dot x\frac{\partial L}{\partial\dot x} - L = \frac{m\dot x^2}{2} + \frac{kx^2}{2} + a\gamma x e^{-\gamma t}.$$

No se conserva, porque $L$ depende del tiempo. Para la ecuación de movimiento,

$$\frac{d}{dt}\left(m\dot x + ae^{-\gamma t}\right) = -a\gamma e^{-\gamma t} - kx \quad\Rightarrow\quad m\ddot x + kx = 0.$$

Los términos con $a$ se cancelan porque $ae^{-\gamma t}(\dot x-\gamma x) =
\dfrac{d}{dt}\left(axe^{-\gamma t}\right)$, una derivada total. El sistema es un
oscilador armónico con $\omega = \sqrt{k/m}$. Sus dos integrales de movimiento
son la energía del oscilador y la fase inicial:

$$E = \frac{m\dot x^2}{2} + \frac{kx^2}{2}, \qquad \alpha = \arctan\frac{\omega x}{\dot x} - \omega t.$$
{{< /details >}}

## Problema 4

Una partícula se mueve en el campo potencial $U(x) = -U_0e^{x/a}$. Halle $x(t)$.
Las condiciones iniciales son $x(0)=0$, $\dot x(0) = v_0 \geq \sqrt{2U_0/m}$.

{{< details "Solución" >}}
La energía es $E = \frac{1}{2}mv_0^2 - U_0 \geq 0$. Definimos $c^2 = v_0^2 -
\dfrac{2U_0}{m}$ y despejamos la velocidad:

$$\dot x = \sqrt{c^2 + \frac{2U_0}{m}e^{x/a}}.$$

Con el cambio $z = e^{-x/2a}$, que cumple $z(0)=1$, la ecuación es

$$\dot z = -\frac{1}{2a}\sqrt{c^2z^2 + \frac{2U_0}{m}}.$$

Si elevamos al cuadrado y derivamos, sale $\ddot z =
\left(\dfrac{c}{2a}\right)^2 z$, con $\dot z(0) = -\dfrac{v_0}{2a}$. Entonces

$$x(t) = -2a\ln\left[\cosh\frac{ct}{2a} - \frac{v_0}{c}\sinh\frac{ct}{2a}\right].$$

Si $v_0 = \sqrt{2U_0/m}$, entonces $c = 0$ y el límite es

$$x(t) = -2a\ln\left(1 - \frac{v_0t}{2a}\right).$$

Para $a>0$ la partícula llega al infinito en un tiempo finito, cuando el
argumento del logaritmo se hace cero.
{{< /details >}}
