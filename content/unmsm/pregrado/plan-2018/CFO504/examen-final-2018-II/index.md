---
title: "Física Matemática III: examen final 2018-II"
layout: "exam"
exam: "Examen final"
semester: "2018-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1qyqqDaTTIsGMAtUsmSM2ys08I2f4HnHq/view"
date: 2026-12-22
draft: false
math: true
---

La hoja lleva el título «Física Matemática II, segundo examen parcial». Está
archivada como el examen final de Física Matemática III, y sus problemas tratan
sobre funciones de Green.

## Problema 1

Haciendo uso de la función de Green, ¿cuál es la solución de

$$
y''+\frac{2}{x}y'-\frac{l(l+1)}{x^2}y=\delta(x-a),\qquad a\gt0
$$

en el intervalo $0\lt x\lt\infty$, con las condiciones de contorno
$y(0)=y(\infty)=0$? $l$ es un entero positivo.

{{< details "Solución" >}}

Para $x\ne a$ la ecuación es homogénea y sus soluciones son $x^l$ y $x^{-l-1}$.
La condición en el origen deja $x^l$ a la izquierda de $a$, y la condición en el
infinito deja $x^{-l-1}$ a la derecha:

$$
y=\begin{cases}A\,x^l & x\lt a\\[2ex]B\,x^{-l-1} & x\gt a\end{cases}
$$

La función es continua en $x=a$, por lo que $B=A\,a^{2l+1}$. Al integrar la
ecuación alrededor de $a$, la derivada salta en 1:

$$
-(l+1)B\,a^{-l-2}-l\,A\,a^{l-1}=-(2l+1)A\,a^{l-1}=1
$$

De aquí $A=-\frac{a^{1-l}}{2l+1}$, y la solución es

$$
y(x)=\begin{cases}\displaystyle-\frac{a}{2l+1}\left(\frac{x}{a}\right)^{l} & x\lt a\\[2ex]\displaystyle-\frac{a}{2l+1}\left(\frac{a}{x}\right)^{l+1} & x\gt a\end{cases}
$$

{{< /details >}}

## Problema 2

Supongamos que tenemos el espacio angular $0\lt\theta\lt\alpha$ entre dos planos
infinitos conductores conectados a tierra. Calcule la función de Green para
cualquier $\alpha$.

Considere la función de Green

$$
G(\vec x,\vec x')=\sum_{m=1}^\infty g_l(r,r')\,\operatorname{sen}(m\theta)\,\operatorname{sen}(m\theta')
$$

Como esta se anula en la superficie, tenemos que $G(\vec x,\vec x')=0$ implica
que

$$
\boxed{m=\frac{l\pi}{\alpha}}
$$

Además, la función de Green cumple

$$
\nabla^2G=-4\pi\,\delta(\vec x-\vec x')=-4\pi\,\frac{\delta(r-r')\,\delta(\theta-\theta')}{r}
$$

Luego use la expansión

$$
\delta(\theta-\theta')=\sum_{n=1}^\infty\frac{2}{\alpha}\,\operatorname{sen}\frac{n\pi\theta}{\alpha}\,\operatorname{sen}\frac{n\pi\theta'}{\alpha}
$$

{{< details "Solución" >}}

Con $m=l\pi/\alpha$ y $l=1,2,3,\dots$ la función se anula en los dos planos. Al
reemplazar la serie en la ecuación, cada coeficiente cumple

$$
\frac1r\frac{d}{dr}\left(r\frac{dg_l}{dr}\right)-\frac{m^2}{r^2}g_l=-\frac{8\pi}{\alpha}\,\frac{\delta(r-r')}{r}
$$

Para $r\ne r'$ las soluciones son $r^{m}$ y $r^{-m}$. La función es finita en el
origen y en el infinito, y es continua en $r'$:

$$
g_l=A\left(\frac{r_\lt}{r_\gt}\right)^{m}
$$

donde $r_\lt$ y $r_\gt$ son el menor y el mayor de $r$ y $r'$. El salto de
$r\,dg_l/dr$ en $r'$ es $-2mA=-8\pi/\alpha$, de donde

$$
A=\frac{4\pi}{\alpha m}=\frac4l
$$

La función de Green es

$$
G=\sum_{l=1}^\infty\frac4l\left(\frac{r_\lt}{r_\gt}\right)^{l\pi/\alpha}\operatorname{sen}\frac{l\pi\theta}{\alpha}\,\operatorname{sen}\frac{l\pi\theta'}{\alpha}
$$

La serie se puede sumar con
$\sum_{l\ge1}\frac{\rho^l}{l}\cos(l\varphi)=-\frac12\ln(1-2\rho\cos\varphi+\rho^2)$.
Con $\rho=(r_\lt/r_\gt)^{\pi/\alpha}$:

$$
G=\ln\frac{1-2\rho\cos\frac{\pi(\theta+\theta')}{\alpha}+\rho^2}{1-2\rho\cos\frac{\pi(\theta-\theta')}{\alpha}+\rho^2}
$$

Para $\alpha=\pi$ se recupera el resultado de un solo plano conductor con una
carga imagen.

{{< /details >}}

## Problema 3

Hallar la función de Green de la ecuación de Helmholtz en el cubo $0\le x,y,z\le
L$ resolviendo la ecuación

$$
\nabla^2u+k^2u=\delta(x-x'),\qquad(u=0\text{ en la superficie del cubo})
$$

{{< details "Solución" >}}

Aquí $\delta(x-x')$ es la delta en las tres coordenadas. Las funciones propias
del laplaciano que se anulan en las caras del cubo son

$$
\phi_{nmp}=\left(\frac2L\right)^{3/2}\operatorname{sen}\frac{n\pi x}{L}\,\operatorname{sen}\frac{m\pi y}{L}\,\operatorname{sen}\frac{p\pi z}{L},\qquad n,m,p=1,2,3,\dots
$$

y cumplen $\nabla^2\phi_{nmp}=-k_{nmp}^2\,\phi_{nmp}$ con

$$
k_{nmp}^2=\frac{\pi^2}{L^2}\left(n^2+m^2+p^2\right)
$$

Se escribe $u=\sum c_{nmp}\,\phi_{nmp}$. La delta se desarrolla como
$\sum\phi_{nmp}(\vec r)\,\phi_{nmp}(\vec r\,')$, y al igualar coeficientes

$$
c_{nmp}=\frac{\phi_{nmp}(\vec r\,')}{k^2-k_{nmp}^2}
$$

La función de Green es

$$
u=\frac{8}{L^3}\sum_{n,m,p=1}^\infty\frac{S_n(x)\,S_n(x')\,S_m(y)\,S_m(y')\,S_p(z)\,S_p(z')}{k^2-\frac{\pi^2}{L^2}\left(n^2+m^2+p^2\right)},\qquad S_n(x)=\operatorname{sen}\frac{n\pi x}{L}
$$

El resultado vale si $k^2$ no coincide con ninguno de los valores $k_{nmp}^2$.

{{< /details >}}

## Problema 4

Haciendo uso de la función de Green calcule $y(x)$ para la ecuación

$$
xy''+y'-\frac4xy=f(x),\qquad x\ge1
$$

$$
y(1)=0,\qquad \lim_{x\to\infty}y(x)=\text{finito}
$$

Si $f(x)=\dfrac{e^x}{x}$.

**Nota:** con $f(x)=e^x/x$ no hay una solución finita en el infinito, como se ve
al final de la solución. Es probable que se quisiera escribir $f(x)=e^{-x}/x$.

{{< details "Solución" >}}

La ecuación se escribe $(xy')'-\frac4xy=f(x)$. Las soluciones de la homogénea
son $x^2$ y $x^{-2}$. Se toman

$$
u_1=x^2-x^{-2},\qquad u_2=x^{-2}
$$

La primera se anula en $x=1$ y la segunda es finita en el infinito. Con el
wronskiano,

$$
x\left(u_1u_2'-u_1'u_2\right)=x\left(-\frac4x\right)=-4
$$

La función de Green es

$$
G(x,\xi)=\begin{cases}\displaystyle-\frac14\left(x^2-\frac{1}{x^2}\right)\frac{1}{\xi^2} & x\lt\xi\\[2ex]\displaystyle-\frac14\left(\xi^2-\frac{1}{\xi^2}\right)\frac{1}{x^2} & x\gt\xi\end{cases}
$$

y la solución para una función $f$ cualquiera es

$$
y(x)=-\frac{1}{4x^2}\int_1^x\left(\xi^2-\frac{1}{\xi^2}\right)f(\xi)\,d\xi-\frac14\left(x^2-\frac{1}{x^2}\right)\int_x^\infty\frac{f(\xi)}{\xi^2}\,d\xi
$$

Con $f=e^\xi/\xi$ la segunda integral diverge. No es un defecto del método: para
$x$ grande la ecuación da $y\approx e^x/x^2$, que crece sin límite, y las
soluciones de la homogénea son potencias que no pueden cancelar ese crecimiento.

Con $f=e^{-\xi}/\xi$ las integrales convergen. Una de ellas es inmediata:

$$
\int_1^x\xi e^{-\xi}\,d\xi=\frac2e-(x+1)e^{-x}
$$

y la solución finita es

$$
y(x)=-\frac{1}{4x^2}\left[\frac2e-(x+1)e^{-x}-\int_1^x\frac{e^{-\xi}}{\xi^3}\,d\xi\right]-\frac14\left(x^2-\frac{1}{x^2}\right)\int_x^\infty\frac{e^{-\xi}}{\xi^3}\,d\xi
$$

Las dos integrales que quedan se expresan con la función integral exponencial.

{{< /details >}}
