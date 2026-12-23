---
title: "Electromagnetismo I: examen parcial 2018-II"
layout: "exam"
exam: "Examen parcial"
semester: "2018-II"
author: "fulgencio-villegas-silva"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Una superficie esférica de radio $a$, a la que le falta un casquete como se
indica en la figura, tiene una distribución superficial de carga $\sigma$.

- a) Halle el campo eléctrico en los puntos sobre el eje $z$. (2 puntos)
- b) Halle el potencial eléctrico en los puntos del eje $z$. (2 puntos)
- c) Particularice para $\theta=0°$ y comente el resultado. (1 punto)

{{< svg src="casquete.typ" alt="Esfera de radio a con carga superficial sigma y una abertura circular arriba. La recta del centro al borde de la abertura forma un ángulo theta con el eje vertical" >}}

{{< details "Solución" >}}

Conviene hallar primero el potencial y derivarlo. El origen está en el centro de
la esfera y el eje $z$ pasa por el centro de la abertura. Un anillo de la
superficie en el ángulo $\theta'$ tiene carga $dq=2\pi\sigma
a^2\operatorname{sen}\theta'\,d\theta'$, y todos sus puntos distan
$\sqrt{z^2+a^2-2az\cos\theta'}$ del punto $z$.

**b)** Se suman los anillos entre $\theta$ y $\pi$:

$$
V(z)=\frac{\sigma a^2}{2\varepsilon_0}\int_\theta^\pi\frac{\operatorname{sen}\theta'\,d\theta'}{\sqrt{z^2+a^2-2az\cos\theta'}}=\frac{\sigma a^2}{2\varepsilon_0}\left[\frac{\sqrt{z^2+a^2-2az\cos\theta'}}{az}\right]_\theta^\pi.
$$

Con $s=\sqrt{z^2+a^2-2az\cos\theta}$, la distancia del punto al borde de la
abertura,

$$
V(z)=\frac{\sigma a}{2\varepsilon_0z}\big(|z+a|-s\big).
$$

En el centro, el límite $z\to0$ da $V(0)=\sigma
a(1+\cos\theta)/(2\varepsilon_0)$.

**a)** El campo está sobre el eje, $E_z=-dV/dz$. Al derivar y simplificar,

$$
E_z(z)=\frac{\sigma a^2}{2\varepsilon_0z^2}\left(\pm1-\frac{a-z\cos\theta}{s}\right).
$$

El signo $+$ vale para $z\gt-a$ y el signo $-$ para $z\lt-a$. En el centro el
límite es $E_z(0)=\sigma\operatorname{sen}^2\theta/(4\varepsilon_0)$, dirigido
hacia la abertura si $\sigma\gt0$.

**c)** Para $\theta=0$ la esfera está completa y $s=|z-a|$. Dentro, $|z|\lt a$:

$$
V=\frac{\sigma a}{\varepsilon_0},\qquad E_z=0.
$$

Fuera, $|z|\gt a$:

$$
V=\frac{\sigma a^2}{\varepsilon_0|z|},\qquad |E_z|=\frac{\sigma a^2}{\varepsilon_0z^2}.
$$

Con $Q=4\pi a^2\sigma$ son los resultados conocidos: el campo es nulo dentro de
la esfera y, fuera, es el de una carga puntual $Q$ en el centro.

{{< /details >}}

## Problema 2

La densidad volumétrica de carga de una distribución localizada de carga es

$$
\rho(r,\theta)=\frac{1}{64\pi}r^2e^{-r}\operatorname{sen}^2\theta
$$

- a) Haga una expansión multipolar del potencial debido a esta distribución de
  carga. (2 puntos)
- b) Use los polinomios de Legendre para expresar el potencial a grandes
  distancias. (2 puntos)
- c) Demostrar que cerca del origen $V(\vec
  r)=\frac14-\frac{r^2}{120}P_2(\cos\theta)$. (1 punto)

**Nota:** la expresión de la parte c está en unidades gaussianas. En el SI lleva
el factor $1/4\pi\varepsilon_0$, que se incluye en la solución.

{{< details "Solución" >}}

**a)** Se escribe la dependencia angular con polinomios de Legendre:

$$
\operatorname{sen}^2\theta=\frac23\big[P_0(\cos\theta)-P_2(\cos\theta)\big].
$$

Entonces solo hay momentos con $l=0$ y $l=2$. Como hay simetría azimutal, el
potencial fuera de la carga es

$$
V=\frac{1}{4\pi\varepsilon_0}\sum_l\frac{M_l}{r^{l+1}}P_l(\cos\theta),\qquad M_l=\int\rho\,r^lP_l(\cos\theta)\,dv.
$$

Con $\int_{-1}^{1}P_l^2\,du=2/(2l+1)$, los momentos son

$$
M_0=\frac{2\pi}{64\pi}\cdot\frac23\cdot2\int_0^\infty r^4e^{-r}dr=\frac{4!}{24}=1,
$$

$$
M_2=-\frac{2\pi}{64\pi}\cdot\frac23\cdot\frac25\int_0^\infty r^6e^{-r}dr=-\frac{6!}{120}=-6.
$$

La carga total es $1$, el momento dipolar es cero y el tensor cuadrupolar es
diagonal, con $Q_{zz}=2M_2=-12$ y $Q_{xx}=Q_{yy}=6$. Todos los momentos con
$l\gt2$ son nulos.

**b)** A grandes distancias,

$$
V(r,\theta)\simeq\frac{1}{4\pi\varepsilon_0}\left[\frac1r-\frac{6}{r^3}P_2(\cos\theta)\right].
$$

No hay más potencias de $1/r$. Las correcciones disminuyen como $e^{-r}$, porque
la carga se extiende hasta el infinito con ese factor.

**c)** Para un punto cualquiera hay carga más cerca y más lejos del origen. Con
$\rho=\sum\rho_l(r)P_l(\cos\theta)$,

$$
V=\frac{1}{\varepsilon_0}\sum_l\frac{P_l(\cos\theta)}{2l+1}\left[\frac{1}{r^{l+1}}\int_0^r\rho_l\,r'^{\,l+2}dr'+r^l\int_r^\infty\rho_l\,r'^{\,1-l}dr'\right],
$$

donde $\rho_0=-\rho_2=\dfrac{r^2e^{-r}}{96\pi}$. Cerca del origen, la primera
integral aporta términos de orden $r^4$. En la segunda se puede poner el límite
inferior en $0$, con un error del mismo orden:

$$
l=0:\quad\frac{1}{96\pi}\int_0^\infty r'^3e^{-r'}dr'=\frac{6}{96\pi}=\frac{1}{4\pi}\cdot\frac14,
$$

$$
l=2:\quad-\frac{r^2}{5}\,\frac{1}{96\pi}\int_0^\infty r'e^{-r'}dr'=-\frac{1}{4\pi}\cdot\frac{r^2}{120}.
$$

Por lo tanto,

$$
V(r,\theta)\simeq\frac{1}{4\pi\varepsilon_0}\left[\frac14-\frac{r^2}{120}P_2(\cos\theta)\right].
$$

{{< /details >}}

## Problema 3

Una esfera de radio $b$ se coloca tal que su centro está en el origen del
sistema de coordenadas. Un potencial electrostático externo es aplicado a la
esfera, el cual está dado por $V_{\text{ap}}=Ar^2P_2(\cos\theta)$, donde $A$ es
una constante y $r$ un radio genérico.

- a) ¿Cuál es el campo eléctrico aplicado? (1 punto)
- b) Usando la solución de la ecuación de Laplace en coordenadas esféricas para
  el caso de simetría azimutal, escriba la forma general del potencial para
  puntos dentro y fuera de la esfera. (2 puntos)
- c) Aplicando las condiciones de contorno apropiadas, derivar la forma del
  potencial en todas partes. (1 punto)
- d) Para regiones fuera de la esfera, calcular las nueve componentes del tensor
  momento cuadrupolar. (1 punto)

**Nota:** el enunciado no dice de qué material es la esfera. La solución supone
que es conductora y que no tiene carga neta.

{{< details "Solución" >}}

**a)** Con $P_2(\cos\theta)=\frac12(3\cos^2\theta-1)$, el gradiente da

$$
\vec E_{\text{ap}}=-\nabla V_{\text{ap}}=-2Ar\,P_2(\cos\theta)\,\hat r+3Ar\operatorname{sen}\theta\cos\theta\,\hat\theta.
$$

En coordenadas cartesianas $V_{\text{ap}}=A\left[z^2-\tfrac12(x^2+y^2)\right]$ y
$\vec E_{\text{ap}}=A(x\,\hat x+y\,\hat y-2z\,\hat z)$.

**b)** La solución general con simetría azimutal es
$\sum(A_lr^l+B_lr^{-l-1})P_l(\cos\theta)$. Dentro no puede haber potencias
negativas, y lejos de la esfera debe quedar solo el potencial aplicado:

$$
V_{\text{dentro}}=\sum_lA_lr^lP_l(\cos\theta),
$$

$$
V_{\text{fuera}}=Ar^2P_2(\cos\theta)+\sum_l\frac{B_l}{r^{l+1}}P_l(\cos\theta).
$$

**c)** La superficie de un conductor es equipotencial. Como la esfera no tiene
carga neta, $B_0=0$, y el potencial de la superficie es $0$. En $r=b$ cada
coeficiente de $P_l$ debe anularse:

$$
Ab^2+\frac{B_2}{b^3}=0\quad\Rightarrow\quad B_2=-Ab^5,\qquad B_l=0\ \text{ para }\ l\ne2.
$$

El potencial es entonces

$$
V_{\text{dentro}}=0,\qquad V_{\text{fuera}}=A\left(r^2-\frac{b^5}{r^3}\right)P_2(\cos\theta).
$$

La carga inducida es $\sigma=-\varepsilon_0\,\partial V/\partial
r=-5\varepsilon_0Ab\,P_2(\cos\theta)$, y su suma sobre la esfera es cero, como
se supuso.

**d)** El término que produce la esfera es el de un cuadrupolo. El potencial de
un tensor $Q_{ij}$ es

$$
V_{\text{cuad}}=\frac{1}{4\pi\varepsilon_0}\,\frac12\sum_{i,j}Q_{ij}\frac{x_ix_j}{r^5}.
$$

Por la simetría azimutal el tensor es diagonal, con
$Q_{xx}=Q_{yy}=-\tfrac12Q_{zz}$, y la suma se reduce a

$$
V_{\text{cuad}}=\frac{1}{4\pi\varepsilon_0}\,\frac{Q_{zz}}{2}\,\frac{P_2(\cos\theta)}{r^3}.
$$

Al comparar con $-Ab^5P_2/r^3$ resulta $Q_{zz}=-8\pi\varepsilon_0Ab^5$. Las
nueve componentes son

$$
Q=4\pi\varepsilon_0Ab^5\begin{pmatrix}1&0&0\\0&1&0\\0&0&-2\end{pmatrix}.
$$

{{< /details >}}

## Problema 4

Un cascarón esférico de radio $a$ es dividido en dos mitades que se fijan a
potenciales $+\phi_0$ y $-\phi_0$.

- a) Calcule la distribución de potencial para puntos dentro del cascarón. (2
  puntos)
- b) Calcule la distribución de potencial para puntos fuera del cascarón. (2
  puntos)
- c) Halle el campo eléctrico en el centro del sistema. (1 punto)

{{< svg src="semiesferas.typ" alt="Sección de la esfera con los ejes x (horizontal) e y (vertical). La mitad de arriba está a potencial más phi cero y la de abajo a menos phi cero" >}}

{{< details "Solución" >}}

En la figura el eje de simetría es el eje $y$. Se mide desde él el ángulo polar
$\theta$, de modo que $y=r\cos\theta$.

**a)** Dentro, $\Phi=\sum A_l(r/a)^lP_l(\cos\theta)$. En $r=a$ se usa la
ortogonalidad de los polinomios de Legendre:

$$
A_l=\frac{2l+1}{2}\,\phi_0\left[\int_0^1P_l\,du-\int_{-1}^0P_l\,du\right].
$$

Para $l$ par el resultado es cero. Para $l$ impar,

$$
A_l=(2l+1)\,\phi_0\int_0^1P_l(u)\,du=\phi_0\big[P_{l-1}(0)-P_{l+1}(0)\big].
$$

Con $P_0(0)=1$, $P_2(0)=-\frac12$, $P_4(0)=\frac38$ y $P_6(0)=-\frac{5}{16}$,

$$
\Phi_{\text{dentro}}=\phi_0\left[\frac32\,\frac ra\,P_1-\frac78\left(\frac ra\right)^3P_3+\frac{11}{16}\left(\frac ra\right)^5P_5-\cdots\right],
$$

donde todos los polinomios tienen el argumento $\cos\theta$.

**b)** Fuera, el potencial debe anularse en el infinito y tomar los mismos
valores en $r=a$. Basta con cambiar $(r/a)^l$ por $(a/r)^{l+1}$:

$$
\Phi_{\text{fuera}}=\phi_0\left[\frac32\left(\frac ar\right)^2P_1-\frac78\left(\frac ar\right)^4P_3+\frac{11}{16}\left(\frac ar\right)^6P_5-\cdots\right].
$$

Lejos de la esfera domina el primer término, que es el de un dipolo de momento
$p=6\pi\varepsilon_0a^2\phi_0$.

**c)** Cerca del centro solo importa el término lineal,
$\Phi\simeq\dfrac{3\phi_0}{2a}\,y$. El campo es

$$
\vec E(0)=-\frac{3\phi_0}{2a}\,\hat y,
$$

dirigido de la mitad positiva a la negativa.

{{< /details >}}
