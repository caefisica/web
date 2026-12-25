---
title: "Electromagnetismo II: examen parcial 2019-I (Bustamante)"
layout: "exam"
exam: "Examen parcial (Bustamante)"
semester: "2019-I"
author: "angel-guillermo-bustamante-dominguez"
original: "https://drive.google.com/file/d/1BDoaJpNF7L0Qh9XHoXdRENbo_1sDes0_/view"
date: 2026-12-22
draft: false
math: true
---

Solo está disponible la parte II del examen: 10 puntos, 1 hora y 30 minutos, con
notas de aula y libros, pero sin solucionarios. En la hoja estos problemas
llevan los números 11-12-13, 14-15-16 y 17-18-19-20.

## Problema 1

Si se aplica repentinamente una fem a una bobina con una autoinductancia $L_1$,
demuestre que, si se tiene cerca de una segunda bobina cerrada con una
autoinductancia $L_2$, que tiene una inducción mutua $M$ con la primera bobina,
entonces la autoinductancia inicial que poseía la primera de las bobinas
disminuye su valor de $L_1$ a $L_1-M^2/L_2$.

{{< details "Solución" >}}

Sean $R_1$ y $R_2$ las resistencias de las bobinas. La fem $\mathcal E$ se
aplica en $t=0$, cuando las dos corrientes son nulas. Las ecuaciones de los
circuitos son

$$
\mathcal E=R_1I_1+L_1\frac{dI_1}{dt}+M\frac{dI_2}{dt},
$$

$$
0=R_2I_2+L_2\frac{dI_2}{dt}+M\frac{dI_1}{dt}.
$$

Se integra la segunda ecuación entre $0$ y $t$:

$$
L_2I_2+MI_1=-R_2\int_0^tI_2\,dt'.
$$

El lado izquierdo es el flujo total en la segunda bobina. Justo después de
aplicar la fem, para $t\ll L_2/R_2$, la integral es despreciable: el flujo en
una bobina cerrada no puede cambiar de golpe. Entonces

$$
I_2=-\frac{M}{L_2}\,I_1,\qquad \frac{dI_2}{dt}=-\frac{M}{L_2}\,\frac{dI_1}{dt}.
$$

Al reemplazar en la primera ecuación,

$$
\mathcal E=R_1I_1+\left(L_1-\frac{M^2}{L_2}\right)\frac{dI_1}{dt}.
$$

Es la ecuación de una sola bobina con autoinductancia

$$
L_{\text{ef}}=L_1-\frac{M^2}{L_2}.
$$

Como $M^2\le L_1L_2$, este valor nunca es negativo. La corriente inducida en la
segunda bobina se opone al flujo de la primera, y por eso la corriente $I_1$
crece al inicio más rápido que si la bobina estuviera sola.

Para $t\gg L_2/R_2$ la corriente inducida se disipa en $R_2$ y la primera bobina
vuelve a comportarse con su autoinductancia $L_1$.

{{< /details >}}

## Problema 2

El potencial vectorial de una onda plana polarizada linealmente tiene la forma
$\vec A=\vec Z\,F(\omega t-\vec k\cdot\vec r)$, siendo $\omega=kc$, $\vec Z$ un
vector constante, $F$ una función diferenciable de su argumento. En la
calibración de los potenciales electromagnéticos que se examina el potencial
escalar es nulo, e idénticamente $\operatorname{div}\vec A=0$. Determinar el
vector de Poynting $\vec S$ y la densidad de la energía $u$ de la onda
electromagnética. (Use expresiones en el sistema cgs.)

{{< details "Solución" >}}

Sea $\xi=\omega t-\vec k\cdot\vec r$ y $F'=dF/d\xi$.

**Condición de calibración.** $\operatorname{div}\vec A=-(\vec k\cdot\vec
Z)F'=0$ para todo $\xi$, así que $\vec k\perp\vec Z$: la onda es transversal.

**Campos.** Con el potencial escalar nulo y $\omega=kc$,

$$
\vec E=-\frac1c\frac{\partial\vec A}{\partial t}=-\frac\omega c\,\vec Z\,F'=-k\,\vec Z\,F',
$$

$$
\vec H=\nabla\times\vec A=-(\vec k\times\vec Z)\,F'=\hat k\times\vec E.
$$

Los campos son perpendiculares entre sí y a $\vec k$, y tienen el mismo módulo,
$kZ|F'|$.

**Vector de Poynting.** Como $\vec Z\times(\vec k\times\vec Z)=Z^2\,\vec k$,

$$
\vec S=\frac{c}{4\pi}\,\vec E\times\vec H=\frac{c}{4\pi}\,k\,Z^2F'^2\,\vec k=\frac{\omega}{4\pi}\,Z^2F'^2\,\vec k.
$$

**Densidad de energía.**

$$
u=\frac{E^2+H^2}{8\pi}=\frac{k^2Z^2F'^2}{4\pi}.
$$

Las dos cantidades cumplen $\vec S=c\,u\,\hat k$: la energía se propaga con
velocidad $c$ en la dirección de $\vec k$.

{{< /details >}}

## Problema 3

Considere una esfera superconductora de radio $a$ en un campo magnético que, a
grandes distancias de la esfera, es uniforme y de magnitud $B_0$. Usando la
formulación de la sección 15.5 (sobre la ecuación de London) como base,
proporcione lo siguiente:

- a) Un desarrollo de $\nabla\times\nabla\times\vec B$ y, a partir de él, las
  ecuaciones satisfechas por las componentes de $\vec B$ en el interior de la
  esfera.
- b) Una verificación de la ecuación (15-27).
- c) Un análisis cuantitativo de la caída exponencial de $\vec B$ en la región
  cercana a la superficie de la esfera.

**Nota:** la hoja no reproduce la sección 15.5 ni la ecuación (15-27) del libro
que cita. En la parte b, la solución halla el campo dentro y fuera de la esfera
y comprueba que cumple las ecuaciones y las condiciones de contorno.

{{< details "Solución" >}}

La ecuación de London para la corriente superconductora, junto con la ley de
Ampère, es

$$
\nabla\times\vec J=-\frac{1}{\mu_0\lambda^2}\,\vec B,\qquad \nabla\times\vec B=\mu_0\vec J,
$$

donde $\lambda$ es la profundidad de penetración.

**a)** Se toma el rotacional de la ley de Ampère:

$$
\nabla\times\nabla\times\vec B=\mu_0\nabla\times\vec J=-\frac{\vec B}{\lambda^2}.
$$

Por otro lado, $\nabla\times\nabla\times\vec B=\nabla(\nabla\cdot\vec
B)-\nabla^2\vec B$, con $\nabla\cdot\vec B=0$. Entonces

$$
\nabla^2\vec B=\frac{\vec B}{\lambda^2}.
$$

Cada componente cartesiana cumple la misma ecuación. En coordenadas esféricas,
con el eje $z$ a lo largo de $\vec B_0$, hay simetría azimutal y $B_\phi=0$. Las
otras dos componentes están acopladas:

$$
\nabla^2B_r-\frac{2B_r}{r^2}-\frac{2}{r^2\operatorname{sen}\theta}\frac{\partial}{\partial\theta}(\operatorname{sen}\theta\,B_\theta)=\frac{B_r}{\lambda^2},
$$

$$
\nabla^2B_\theta-\frac{B_\theta}{r^2\operatorname{sen}^2\theta}+\frac{2}{r^2}\frac{\partial B_r}{\partial\theta}=\frac{B_\theta}{\lambda^2}.
$$

La condición $\nabla\cdot\vec B=0$ permite eliminar $B_\theta$ de la primera, y
queda una ecuación escalar:

$$
\nabla^2(rB_r)=\frac{rB_r}{\lambda^2}.
$$

**b)** Se busca una solución con la misma dependencia angular que el campo
aplicado, $rB_r=f(r)\cos\theta$:

$$
f''+\frac2rf'-\frac{2}{r^2}f=\frac{f}{\lambda^2}.
$$

La solución finita en el origen es proporcional a

$$
g(x)=\frac{\cosh x}{x}-\frac{\operatorname{senh}x}{x^2},\qquad x=\frac r\lambda.
$$

Se escribe $f=2D\,g(x)$, y $\nabla\cdot\vec B=0$ da la otra componente. Dentro
de la esfera,

$$
B_r=\frac{2D}{r}\,g(x)\cos\theta,\qquad B_\theta=-\frac Dr\,\big[\operatorname{senh}x-g(x)\big]\operatorname{sen}\theta.
$$

Fuera no hay corrientes. El campo es el uniforme más el de un dipolo en el
centro:

$$
B_r=\left(B_0+\frac{2m}{r^3}\right)\cos\theta,\qquad B_\theta=\left(-B_0+\frac{m}{r^3}\right)\operatorname{sen}\theta.
$$

En $r=a$ las dos componentes son continuas, porque no hay corriente superficial
sino una corriente repartida en el volumen. Con $\alpha=a/\lambda$,

$$
D\,g(\alpha)=\frac{aB_0}{2}+\frac{m}{a^2},\qquad D\,[\operatorname{senh}\alpha-g(\alpha)]=aB_0-\frac{m}{a^2}.
$$

Al sumar se obtiene $D$, y con él $m$:

$$
D=\frac{3aB_0}{2\operatorname{senh}\alpha},\qquad m=-\frac{a^3B_0}{2}\left(1-\frac{3\coth\alpha}{\alpha}+\frac{3}{\alpha^2}\right).
$$

El campo dentro de la esfera es

$$
B_r=\frac{3aB_0}{r}\,\frac{g(r/\lambda)}{\operatorname{senh}(a/\lambda)}\cos\theta,
$$

$$
B_\theta=-\frac{3aB_0}{2r}\,\frac{\operatorname{senh}(r/\lambda)-g(r/\lambda)}{\operatorname{senh}(a/\lambda)}\operatorname{sen}\theta.
$$

**Comprobación:** si $\lambda\gg a$, el campo dentro tiende a $B_0\,\hat z$,
como en un material normal. Si $\lambda\ll a$, $m\to-a^3B_0/2$ y el campo de
fuera es el de una esfera que expulsa todo el flujo (efecto Meissner).

**c)** En un superconductor macroscópico $\lambda$ es del orden de
$10^{-7}\ \text{m}$ y $a\gg\lambda$. Cerca de la superficie $r\gg\lambda$, así
que $\operatorname{senh}x\simeq\cosh x\simeq e^x/2$ y $g(x)\simeq e^x/2x$. Con
la profundidad $s=a-r$,

$$
B_\theta\simeq-\frac32B_0\operatorname{sen}\theta\;e^{-s/\lambda},\qquad B_r\simeq3B_0\,\frac\lambda a\cos\theta\;e^{-s/\lambda}.
$$

- El campo es casi tangente a la superficie: la componente radial es menor por
  un factor de orden $\lambda/a$.
- En la superficie el campo tangencial es $\frac32B_0\operatorname{sen}\theta$,
  el mismo de fuera. En el ecuador vale $\frac32B_0$.
- A una profundidad $\lambda$ el campo baja al 37 % de su valor en la
  superficie, y a $5\lambda$ queda menos del 1 %.

La corriente que apantalla el campo circula en esa misma capa,
$J_\phi\simeq-\dfrac{3B_0}{2\mu_0\lambda}\operatorname{sen}\theta\;e^{-s/\lambda}$.

{{< /details >}}
