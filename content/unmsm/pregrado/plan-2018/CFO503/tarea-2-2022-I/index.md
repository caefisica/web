---
title: "Mecánica Clásica II: tarea 2, 2022-I"
layout: "exam"
exam: "Tarea 2"
semester: "2022-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1i2pxkStk_tdu9xIa7-FzElbOvAuuXU_o/view"
date: 2027-01-01
draft: false
math: true
---

Cálculo de variaciones y las ecuaciones de Lagrange. Asignada con diez días de
plazo.

## Problema 1

**(a)** Hallar la extremal de la funcional

$$
J=\int_1^2(y'+y)^2\,dx
$$

bajo la condición de frontera $y(1)=1$ y $y(2)=0$.

**(b)** Demuestre la invariancia de la ecuación de Euler frente a cambios de
coordenadas.

{{< details "Solución" >}}

**(a)** Con $f=(y'+y)^2$ las dos derivadas parciales son la misma expresión:

$$
\frac{\partial f}{\partial y}=2(y'+y)=\frac{\partial f}{\partial y'}
$$

La ecuación de Euler es entonces $d(y'+y)/dx=(y'+y)$: la combinación $u=y'+y$
obedece $u'=u$, así que $u=Ce^x$. Resolviendo $y'+y=Ce^x$ con el factor
integrante $e^x$:

$$
y=\frac C2e^x+De^{-x}
$$

Las condiciones de frontera fijan $D=-\frac C2e^4$ y $\frac C2(e-e^3)=1$, y la
extremal queda

$$
y=\frac{e^x-e^{4-x}}{e-e^3}
$$

**(b)** Sea el cambio de coordenada $q=q(Q)$. En la nueva coordenada el
lagrangiano es $\tilde L(Q,\dot Q,t)=L(q(Q),\dot q,t)$ con $\dot q=(dq/dQ)\dot
Q$. Las derivadas son

$$
\frac{\partial\tilde L}{\partial Q}=\frac{\partial L}{\partial q}\frac{dq}{dQ}+\frac{\partial L}{\partial\dot q}\frac{d^2q}{dQ^2}\dot Q,
\qquad
\frac{\partial\tilde L}{\partial\dot Q}=\frac{\partial L}{\partial\dot q}\frac{dq}{dQ}
$$

Derivando la segunda respecto del tiempo y restando, los términos con
$d^2q/dQ^2$ se cancelan exactamente y queda

$$
\frac{d}{dt}\frac{\partial\tilde L}{\partial\dot Q}-\frac{\partial\tilde L}{\partial Q}
=\left(\frac{d}{dt}\frac{\partial L}{\partial\dot q}-\frac{\partial L}{\partial q}\right)\frac{dq}{dQ}
$$

La ecuación de Euler en la coordenada nueva es la de la vieja multiplicada por
$dq/dQ$: se anula en una si y solo si se anula en la otra. Por eso las
ecuaciones de Lagrange tienen la misma forma en cualquier coordenada —no es una
casualidad, es la estructura misma del principio variacional.

{{< /details >}}

## Problema 2

Halle la ecuación de Euler-Lagrange para el funcional de orden superior

$$
J(y(x))=\int_a^bf(x,y(x),y'(x),y''(x))\,dx
$$

con las condiciones de frontera $y(a)=A$, $y(b)=B$, $y'(a)=A'$, $y'(b)=B'$.

{{< details "Solución" >}}

La variación es

$$
\delta J=\int_a^b\left(\frac{\partial f}{\partial y}\eta+\frac{\partial f}{\partial y'}\eta'+\frac{\partial f}{\partial y''}\eta''\right)dx
$$

El segundo término se integra por partes una vez y el tercero dos veces:

$$
\delta J=\int_a^b\left(\frac{\partial f}{\partial y}-\frac{d}{dx}\frac{\partial f}{\partial y'}+\frac{d^2}{dx^2}\frac{\partial f}{\partial y''}\right)\eta\,dx
+\left[\left(\frac{\partial f}{\partial y'}-\frac{d}{dx}\frac{\partial f}{\partial y''}\right)\eta\right]_a^b
+\left[\frac{\partial f}{\partial y''}\eta'\right]_a^b
$$

Como los extremos fijan tanto $y$ como $y'$, allí $\eta=\eta'=0$ y los términos
de frontera se anulan. La extremal obedece entonces

$$
\frac{\partial f}{\partial y}-\frac{d}{dx}\frac{\partial f}{\partial y'}+\frac{d^2}{dx^2}\frac{\partial f}{\partial y''}=0
$$

la ecuación de Euler-Poisson: cada orden de derivada aporta un término con signo
alternado y una derivada total más.

{{< /details >}}

## Problema 3

**Problema de Kelvin.** En el plano $XOY$ está distribuida una masa de densidad
continua $\mu(x,y)$ y se tiene en el plano una curva $\Gamma$ suave a trozos y
dos puntos $P_1$ y $P_2$ sobre la misma. Entre todas las curvas $C$ de longitud
fija $L$ que unen estos puntos, hállese la que, conjuntamente con el arco
$P_1P_2$ de la curva $\Gamma$, forme un recinto $D$ de masa máxima. Los puntos
$P_1$ y $P_2$ pueden coincidir.

{{< details "Solución" >}}

Sea $s$ la longitud de arco de $C$ y $\eta(s)$ un desplazamiento normal
infinitesimal de la curva, con los extremos fijos. Al barrer, cada elemento $ds$
aporta al recinto la franja $\eta\,ds$ con su densidad local:

$$
\delta M=\int_C\mu\,\eta\,ds
$$

La primera variación de la longitud es $\delta L=-\int_C\kappa\,\eta\,ds$, donde
$\kappa$ es la curvatura. El multiplicador de Lagrange para el extremo con
longitud fija exige $\delta(M-\lambda L)=0$ para toda $\eta$, y por lo tanto

$$
\mu(s)-\lambda\,\kappa(s)=0
\quad\Rightarrow\quad
\kappa(s)=\frac{\mu(s)}{\lambda}
$$

**La curva óptima tiene en cada punto una curvatura proporcional a la densidad
local de masa.** Donde la densidad es alta la curva se dobla fuertemente para
abarcarla; donde es baja la curva es casi recta. En el caso uniforme
$\mu=\text{const}$ la curvatura es constante y la solución es el arco de círculo
del problema isoperimétrico clásico.

{{< /details >}}

## Problema 4

**(a)** Una partícula se mueve a lo largo de una hélice dada por las ecuaciones
$\rho=az$ y $\varphi=-bz$ ($a$ y $b$ son constantes) en un campo gravitatorio
con aceleración de magnitud $g$. Demuestre que la ecuación de movimiento está
dada por

$$
(a^2b^2z^2+a^2+1)\ddot z+a^2b^2z\dot z^2+g=0
$$

**(b)** El lagrangiano de un sistema viene dado por

$$
L=\frac12m\left(a\dot x^2+2b\dot x\dot y+c\dot y^2\right)-\frac12k\left(ax^2+2bxy+cy^2\right)
$$

donde $a,b,c$ son constantes tales que $ac\neq b^2$. Calcule y resuelva las
ecuaciones de movimiento. ¿Qué sistema describe $L$? ¿Qué tiene de especial la
situación $ac=b^2$?

{{< details "Solución" >}}

**(a)** Es una hélice cónica de un solo grado de libertad. Con $\dot\rho=a\dot
z$ y $\dot\varphi=-b\dot z$:

$$
T=\frac m2\left(\dot\rho^2+\rho^2\dot\varphi^2+\dot z^2\right)
=\frac m2\left(a^2+1+a^2b^2z^2\right)\dot z^2,
\qquad
L=T-mgz
$$

La ecuación de Lagrange para $z$:

$$
\frac{d}{dt}\left[m\left(a^2+1+a^2b^2z^2\right)\dot z\right]
=m\left(a^2+1+a^2b^2z^2\right)\ddot z+2ma^2b^2z\dot z^2
$$

y al restar $\partial L/\partial z=ma^2b^2z\dot z^2-mg$ la mitad del término
cuadrático se cancela:

$$
\left(a^2+1+a^2b^2z^2\right)\ddot z+a^2b^2z\dot z^2+g=0
$$

**(b)** Con la matriz $M=\begin{pmatrix}a&b\\b&c\end{pmatrix}$ las ecuaciones
son $mM\ddot{\vec x}=-kM\vec x$. Como $ac\neq b^2$, la matriz es invertible y se
cancela de los dos lados:

$$
\ddot x=-\frac kmx,
\qquad
\ddot y=-\frac kmy
$$

Las dos coordenadas oscilan independientemente con la misma frecuencia
$\omega=\sqrt{k/m}$: es el oscilador isotrópico bidimensional, escrito en
coordenadas oblicuas. Que las dos formas cuadráticas —la cinética y la
potencial— sean proporcionales es exactamente la condición para que el sistema
sea isotrópico.

Cuando $ac=b^2$ la matriz degenera: las formas cuadráticas se factorizan como el
cuadrado de una sola combinación, $\propto(\sqrt a\,x+\sqrt c\,y)^2$. Solo esa
combinación oscila; la combinación ortogonal no tiene energía ni restauración y
queda indeterminada —el sistema pierde un grado de libertad dinámico.

{{< /details >}}

## Problema 5

Halle las ecuaciones de movimiento para los siguientes lagrangianos:

**(a)** $L(x,\dot x)=e^{x^2-\dot x}+2\dot xe^{-x^2}\int_0^{\dot x}e^{-y^2}dy$

**(b)** $L(x,\dot x,t)=\frac12m\left(\dot x^2-\omega^2x^2\right)e^{\gamma t}$

donde $\omega$ y $\gamma$ son constantes positivas.

{{< details "Solución" >}}

**(a)** Hay que derivar con cuidado. Escribiendo $F(\dot x)=\int_0^{\dot
x}e^{-y^2}dy$:

$$
\frac{\partial L}{\partial\dot x}=-e^{x^2-\dot x}+2e^{-x^2}F(\dot x)+2\dot xe^{-x^2}e^{-\dot x^2}
$$

porque la derivada de la integral respecto de su límite superior es el
integrando. Por otro lado

$$
\frac{\partial L}{\partial x}=2xe^{x^2-\dot x}-4x\dot xe^{-x^2}F(\dot x)
$$

y la ecuación de Euler-Lagrange es

$$
\frac{d}{dt}\left(-e^{x^2-\dot x}+2e^{-x^2}F+2\dot xe^{-x^2-\dot x^2}\right)
-2xe^{x^2-\dot x}+4x\dot xe^{-x^2}F=0
$$

un ejemplo de que el formalismo produce la ecuación sea cual sea la pinta del
lagrangiano —aunque aquí no haya esperanza de resolverla en cerrado.

**(b)** Este sí es física conocida en disfraz. Las derivadas:

$$
\frac{\partial L}{\partial\dot x}=m\dot xe^{\gamma t},
\qquad
\frac{\partial L}{\partial x}=-m\omega^2xe^{\gamma t}
$$

y la ecuación es $d(m\dot xe^{\gamma t})/dt+m\omega^2xe^{\gamma t}=0$.
Cancelando el factor exponencial,

$$
\boxed{\ddot x+\gamma\dot x+\omega^2x=0}
$$

el oscilador armónico amortiguado. El factor $e^{\gamma t}$ del lagrangiano
fabrica exactamente el término de fricción —la disipación entra al formalismo
por una dependencia explícita en el tiempo.

{{< /details >}}

## Problema 6

Encuentre la ecuación de movimiento de un péndulo paramétrico de masa $m$ cuya
longitud se hace variar de la forma $l=l_0(1+b\sin\omega t)$.

{{< details "Solución" >}}

Con el ángulo $\theta$ medido desde la vertical, la posición es
$(l\sin\theta,-l\cos\theta)$ y la velocidad al cuadrado es $\dot
l^2+l^2\dot\theta^2$ —los términos cruzados se cancelan. Entonces

$$
L=\frac m2\left(\dot l^2+l^2\dot\theta^2\right)+mgl\cos\theta
$$

y la ecuación de Lagrange, $d(ml^2\dot\theta)/dt+mg l\sin\theta=0$, queda

$$
\ddot\theta+\frac{2\dot l}{l}\dot\theta+\frac gl\sin\theta=0,
\qquad
l=l_0(1+b\sin\omega t),
\qquad
\dot l=l_0b\omega\cos\omega t
$$

El término $2\dot l\dot\theta/l$ es el amortiguamiento (o desamortiguamiento)
paramétrico: cuando la longitud crece el péndulo se frena y cuando se acorta se
acelera, como el niño que se impulsa en el columpio. Con el ritmo correcto de
variación, la oscilación crece —es la inestabilidad paramétrica.

{{< /details >}}

## Problema 7

El lagrangiano de un sistema esclerónomo con tres grados de libertad viene dado
por

$$
L=\frac12m\left(\dot r^2+r^2\dot\theta^2+(a-r)^2\dot\varphi^2\right)
$$

en coordenadas esféricas, donde $m$ es la masa de la partícula y $a>0$.

**(a)** Demuestre que el sistema es integrable.

**(b)** Obtenga las correspondientes integrales primeras.

{{< details "Solución" >}}

**(a)** El lagrangiano no contiene ni $\theta$ ni $\varphi$ ni el tiempo: hay
tres cantidades conservadas independientes —los dos momentos cíclicos y la
energía. Un sistema de tres grados de libertad con tres integrales primeras
independientes en involución es integrable en el sentido de Liouville, y los
momentos siempre conmutan entre sí.

**(b)** Las integrales primeras son

$$
p_\theta=mr^2\dot\theta,
\qquad
p_\varphi=m(a-r)^2\dot\varphi,
\qquad
E=\frac12m\left(\dot r^2+r^2\dot\theta^2+(a-r)^2\dot\varphi^2\right)
$$

Eliminando las velocidades angulares en favor de los momentos, el problema
radial se reduce a una dimensión:

$$
\frac12m\dot r^2+\frac{p_\theta^2}{2mr^2}+\frac{p_\varphi^2}{2m(a-r)^2}=E
$$

la ecuación de energía de una partícula en el potencial efectivo de dos barreras
centrifugales, una en $r=0$ y otra en $r=a$. La trayectoria se completa por
cuadraturas —que es exactamente lo que significa integrable.

{{< /details >}}

## Problema 8

Un péndulo compuesto está formado por una varilla de masa despreciable y
longitud $l$, con un extremo fijo y el otro conectado al punto medio de una
segunda varilla de masa despreciable y longitud $a$ ($a<l$), en cuyos extremos
hay dos masas $m_1$ y $m_2$. Las varillas pueden rotar sin fricción en un mismo
plano vertical. Encuentre las ecuaciones de movimiento de este sistema.

{{< details "Solución" >}}

Sean $\theta$ el ángulo de la primera varilla desde la vertical y $\varphi$ el
de la segunda. El extremo móvil de la primera varilla está en
$A=l(\sin\theta,-\cos\theta)$ y las masas en $A\pm\frac
a2(\sin\varphi,-\cos\varphi)$. Al calcular las velocidades, los términos
cruzados entre masas se agrupan en la diferencia $m_1-m_2$:

$$
\begin{aligned}
T&=\frac{m_1+m_2}{2}l^2\dot\theta^2+\frac{m_1+m_2}{8}a^2\dot\varphi^2
+\frac{m_1-m_2}{2}la\,\dot\theta\dot\varphi\cos(\theta-\varphi)\\
V&=-(m_1+m_2)gl\cos\theta-(m_1-m_2)\frac{ga}{2}\cos\varphi
\end{aligned}
$$

Nótese la estructura: la suma de las masas cuelga del primer péndulo y la
diferencia gobierna el acoplamiento. Las ecuaciones de Lagrange son

$$
\begin{aligned}
(m_1+m_2)l^2\ddot\theta+\frac{m_1-m_2}{2}la\left[\ddot\varphi\cos(\theta-\varphi)+\dot\varphi^2\sin(\theta-\varphi)\right]+(m_1+m_2)gl\sin\theta&=0\\
\frac{m_1+m_2}{4}a^2\ddot\varphi+\frac{m_1-m_2}{2}la\left[\ddot\theta\cos(\theta-\varphi)-\dot\theta^2\sin(\theta-\varphi)\right]+(m_1-m_2)\frac{ga}{2}\sin\varphi&=0
\end{aligned}
$$

Para masas iguales el sistema se desacopla exactamente: el conjunto oscila como
un péndulo simple con el peso total en la bisagra, y la segunda varilla rota
libremente —no hay gravedad que la enderece porque su centro de masa está en el
punto de amarre.

{{< /details >}}

## Problema 9

La energía cinética de un sistema dinámico es

$$
T=\frac12\left(\dot q_1^2+\dot q_2^2\right)\left(q_1^2+q_2^2\right)
$$

y la energía potencial es

$$
V=\frac{1}{q_1^2+q_2^2}
$$

Demuestre que la relación entre $q_1$ y $q_2$ es

$$
a^2q_1^2+b^2q_2^2+2abq_1q_2\cos\gamma=\sin^2\gamma
$$

donde $a,b,\gamma$ son constantes de integración.

{{< details "Solución" >}}

El sistema sugiere coordenadas polares $q_1=\rho\cos\phi$, $q_2=\rho\sin\phi$,
en las que

$$
T=\frac12\rho^2\left(\dot\rho^2+\rho^2\dot\phi^2\right),
\qquad
V=\frac{1}{\rho^2}
$$

El ángulo es cíclico y la energía se conserva:

$$
J=\rho^4\dot\phi,
\qquad
E=\frac12\rho^2\left(\dot\rho^2+\rho^2\dot\phi^2\right)+\frac{1}{\rho^2}
$$

Para la forma de la órbita no interesa el tiempo: dividiendo
$\dot\rho/\dot\phi=d\rho/d\phi$ y sustituyendo $\dot\phi=J/\rho^4$,

$$
E=\frac{J^2}{2\rho^6}\left[\left(\frac{d\rho}{d\phi}\right)^2+\rho^2\right]+\frac{1}{\rho^2}
$$

Aquí viene la gracia: con $w=1/\rho^2$ la ecuación se vuelve _lineal_. Como
$(d\rho/d\phi)^2=\tfrac14w^{-3}(dw/d\phi)^2$, al sustituir y limpiar queda

$$
\left(\frac{dw}{d\phi}\right)^2=\frac{8}{J^2}\left(E-w-\frac{J^2}{2}w^2\right)
$$

que derivada una vez más es la ecuación de un oscilador:

$$
\frac{d^2w}{d\phi^2}=-4w-\frac{4}{J^2}
$$

El inverso del radio al cuadrado oscila armónicamente con frecuencia angular 2
en el ángulo:

$$
\frac{1}{\rho^2}=w=A+B\cos(2\phi+\delta)
$$

y esa es exactamente la ecuación de una cónica centrada en el origen: al
sustituir
$1/\rho^2=(a^2\cos^2\phi+b^2\sin^2\phi+2ab\cos\gamma\sin\phi\cos\phi)/\sin^2\gamma$
—que es una combinación de $1$, $\cos 2\phi$ y $\sin 2\phi$— y volver a las
cartesianas se obtiene la forma pedida,

$$
a^2q_1^2+b^2q_2^2+2abq_1q_2\cos\gamma=\sin^2\gamma
$$

Las trayectorias son elipses centradas en el origen: lo que parecía un sistema
no lineal intratable tiene órbitas cerradas exactas, escondidas tras la
sustitución $w=1/\rho^2$.

{{< /details >}}
