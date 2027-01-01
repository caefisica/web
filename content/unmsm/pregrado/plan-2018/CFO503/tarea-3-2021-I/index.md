---
title: "Mecánica Clásica II: tarea 3, 2021-I"
layout: "exam"
exam: "Tarea 3"
semester: "2021-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1mYg_gb9R2YqzlLQQzvhnCv2lc_ONEIGN/view"
date: 2027-01-01
draft: false
math: true
---

Cálculo de variaciones: extremales, geodésicas y el principio de Fermat. Los
problemas 5 y 6 repiten los problemas 3 y 4 de la [tarea 3 de
2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO503/tarea-3-2022-I" >}}), donde
están resueltos con detalle.

## Problema 1

Hallar las extremales de la funcional:

**(a)** $J(y)=\int_{x_0}^{x_1}\left(y^2+y'^2+\dfrac{2y}{\cosh x}\right)dx$

**(b)** $J(y)=\int_0^1\left(y'^2-y^2-y\right)e^{2x}dx$, bajo las condiciones de
frontera $y(0)=0$ y $y(1)=e^{-1}$.

{{< details "Solución" >}}

**(a)** La ecuación de Euler es $2y''-(2y+2\operatorname{sech}x)=0$, es decir

$$
y''-y=\operatorname{sech}x
$$

La solución homogénea es $Ae^x+Be^{-x}$ y una particular se construye por
variación de parámetros; queda

$$
y=Ae^x+Be^{-x}+x\sinh x-\cosh x\,\ln(\cosh x)
$$

como se verifica sustituyendo: los términos con logaritmo y los de $x\sinh x$ se
cancelan pieza a pieza y sobrevive exactamente $(\cosh^2x-\sinh^2x)/\cosh
x=1/\cosh x$.

**(b)** Con $f=(y'^2-y^2-y)e^{2x}$ las derivadas dan
$2e^{2x}(y''+2y')+(2y+1)e^{2x}=0$, y cancelando la exponencial:

$$
y''+2y'+y=-\frac12
$$

El lado izquierdo es $(D+1)^2y$: solución homogénea $(A+Bx)e^{-x}$ y particular
constante $-1/2$. Las condiciones de frontera fijan $A=1/2$ y $B=(1+e)/2$:

$$
y=\left(\frac12+\frac{1+e}{2}x\right)e^{-x}-\frac12
$$

{{< /details >}}

## Problema 2

Hallar la expresión $\rho=\rho(\varphi)$ para el camino más corto entre dos
puntos sobre la superficie del cono mostrado en la figura.

{{< details "Solución" >}}

Sea $\alpha$ el semi-ángulo del cono. Sobre su superficie $\rho=z\tan\alpha$ y
el elemento de arco es

$$
ds^2=d\rho^2+\rho^2d\varphi^2+dz^2=\csc^2\alpha\,d\rho^2+\rho^2d\varphi^2
$$

La longitud del camino $\rho(\varphi)$ es

$$
L=\int\sqrt{\csc^2\alpha\,\rho'^2+\rho^2}\,d\varphi
$$

El integrando no depende de $\varphi$, así que la identidad de Beltrami da una
primera integral:

$$
f-\rho'\frac{\partial f}{\partial\rho'}=\frac{\rho^2}{\sqrt{\csc^2\alpha\,\rho'^2+\rho^2}}=C
$$

Despejando, $\rho'=\frac{\sin\alpha}{C}\rho\sqrt{\rho^2-C^2}$, cuya integral es
inmediata con la sustitución $\rho=C\sec u$:

$$
\boxed{\rho(\varphi)=C\sec\left[(\varphi-\varphi_0)\sin\alpha\right]}
$$

Las geodésicas del cono son secantes generalizadas —y no casualmente: el cono se
puede desarrollar sobre un plano sin estirar nada, y en ese plano las geodésicas
son rectas. El ángulo $\alpha$ solo reescala el acimut.

{{< /details >}}

## Problema 3

Haciendo uso de la ecuación de Euler encuentre la geodésica sobre la superficie
de una esfera de radio $R$. Usando las coordenadas esféricas
$\theta=\theta(\varphi)$ demuestre que

**(a)**
$\dfrac{\cos\theta}{\sin\theta}=\dfrac{d}{d\varphi}\left(\dfrac{1}{\sin^2\theta}\dfrac{d\theta}{d\varphi}\right)$

**(b)**
$\dfrac{d}{d\varphi}\left(\dfrac{\cos\theta}{\sin\theta}\right)=-\dfrac{1}{\sin^2\theta}\dfrac{d\theta}{d\varphi}$

{{< details "Solución" >}}

Sobre la esfera el elemento de arco es
$ds^2=R^2d\theta^2+R^2\sin^2\theta\,d\varphi^2$ y la longitud del camino
$\theta(\varphi)$ es

$$
L=R\int\sqrt{\theta'^2+\sin^2\theta}\,d\varphi
$$

El integrando no depende de $\varphi$ y la identidad de Beltrami da la primera
integral $\sin^2\theta/\sqrt{\theta'^2+\sin^2\theta}=C$, que ordenada es
$\theta'^2=\sin^4\theta/C^2-\sin^2\theta$.

**(b)** no es física sino cálculo: la regla de la cadena sobre $\cot\theta$,

$$
\frac{d}{d\varphi}\frac{\cos\theta}{\sin\theta}=-\frac{1}{\sin^2\theta}\frac{d\theta}{d\varphi}
$$

**(a)** es la consecuencia dinámica: derivando
$d(\csc^2\theta\,\theta')/d\varphi$ y usando la primera integral y su derivada,
todos los términos con $C$ se cancelan y queda exactamente $\cot\theta$.

El punto del par de identidades es lo que construyen juntas. Llamando
$u=\csc^2\theta\,\theta'$, la identidad (b) dice que $d(\cot\theta)/d\varphi=-u$
y la (a) que $du/d\varphi=\cot\theta$. Eliminando $u$:

$$
\frac{d^2\cot\theta}{d\varphi^2}=-\cot\theta
$$

**la ecuación del oscilador armónico para $\cot\theta$**. Su solución general es

$$
\cot\theta=A\cos\varphi+B\sin\varphi
$$

y en cartesianas eso es $z=Ax+By$: un plano que pasa por el origen. **Las
geodésicas de la esfera son sus círculos máximos.** Los barcos y los aviones lo
saben: la ruta más corta entre dos puntos del planeta no es la recta del mapa
plano.

{{< /details >}}

## Problema 4

Considere la propagación de los rayos de luz en un medio axialmente simétrico
donde, en un sistema de coordenadas cilíndricas $(r,\varphi,z)$, el índice de
refracción es $\eta=\eta(r)$ y los rayos están en el plano $z=0$. Para este caso
el principio de Fermat resulta en la funcional

$$
T=\frac1c\int_{\varphi_1}^{\varphi_2}\eta\sqrt{r^2+r'^2}\,d\varphi
$$

donde $c$ es la velocidad de la luz en el vacío, $T$ es el tiempo empleado por
un rayo de luz para ir de un punto a otro, $r=r(\varphi)$ es la ecuación del
camino seguido y $r'=dr/d\varphi$.

**(a)** Demostrar que los extremales de $T$ satisfacen la ecuación diferencial
ordinaria

$$
\frac{\eta^2}{r}\sqrt{r^2+r'^2}=\text{constante}
$$

**(b)** Demostrar que si se escribe $r'=r\tan\delta$ ($\delta$ ángulo entre la
tangente al rayo y la superficie cilíndrica local $r=\text{constante}$), la
anterior ecuación se transforma en

$$
\eta r\cos\delta=\text{constante}
$$

que es la ley de Snell para este caso.

{{< details "Solución" >}}

**(a)** El integrando $f=\eta(r)\sqrt{r^2+r'^2}$ no depende de $\varphi$, y la
identidad de Beltrami vuelve a dar la primera integral:

$$
f-r'\frac{\partial f}{\partial r'}=\eta\sqrt{r^2+r'^2}-\frac{\eta r'^2}{\sqrt{r^2+r'^2}}=\frac{\eta r^2}{\sqrt{r^2+r'^2}}=C
$$

**Nota:** tal como está impresa, la ecuación de la hoja no es esta ni es
consistente con la parte (b) —sustituida allí no produce la ley de Snell. La
primera integral correcta es la de arriba, equivalente a
$\eta^2r^4/(r^2+r'^2)=C^2$. Que haya una primera integral sin resolver nada es
la consecuencia de la simetría axial: es el teorema de Noether para la luz.

**(b)** Sustituyendo $r'=r\tan\delta$:

$$
\frac{\eta r^2}{\sqrt{r^2+r^2\tan^2\delta}}=\frac{\eta r^2}{r\sec\delta}=\eta r\cos\delta=C
$$

la cantidad $\eta r\cos\delta$ se conserva a lo largo del rayo. Es la ley de
Snell en geometría cilíndrica: donde el índice es mayor el rayo se pega a la
superficie de radio constante, y donde es menor se aleja. Así se curvan los
rayos en la atmósfera en capas y en las fibras de índice gradual —la óptica de
las miradas rasante es mecánica variacional pura.

{{< /details >}}

## Problema 5

Una partícula de masa $m$ se mueve bajo la acción de la gravedad sobre la
superficie interna lisa del paraboloide de revolución $x^2+y^2=\rho^2=kz$.
Determine el lagrangiano, las ecuaciones de movimiento con multiplicadores de
Lagrange, las cantidades conservadas, el potencial efectivo y la velocidad de la
órbita circular.

{{< details "Solución" >}}

Es exactamente el problema 3 de la [tarea 3 de
2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO503/tarea-3-2022-I" >}}),
resuelto allí con detalle: momento angular y energía conservados, pozo de
potencial efectivo con un único mínimo y velocidad circular
$v_0=\rho_0\sqrt{2g/k}$.

{{< /details >}}

## Problema 6

Dos masas puntuales $m_1$ y $m_2$ están conectadas por una cuerda de largo
constante $l$ que pasa por un agujero en la superficie de una mesa; $m_1$ está
apoyada sobre la mesa y $m_2$ cuelga del agujero moviéndose en un plano
vertical. Determine las coordenadas generalizadas, el lagrangiano, las
ecuaciones de movimiento y las cantidades conservadas.

{{< details "Solución" >}}

Es exactamente el problema 4 de la [tarea 3 de
2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO503/tarea-3-2022-I" >}}): tres
grados de libertad $(r,\varphi,\theta)$, energía y momento angular vertical
total conservados, y la ecuación radial que balancea la centrífuga de la mesa
contra la tensión del péndulo colgante.

{{< /details >}}
