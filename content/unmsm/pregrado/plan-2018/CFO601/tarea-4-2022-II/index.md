---
title: "Electromagnetismo I: tarea 4, 2022-II"
layout: "exam"
exam: "Tarea 4"
semester: "2022-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1UtBWzA2wyuXU4DiM8lwsb-DuRE3WuQiq/view"
date: 2027-01-01
draft: false
math: true
---

Problemas de contorno: separación de variables, series de Legendre y el método
de las imágenes —la tarea que cierra el ciclo de electrostática.

## Problema 1

Un cascarón cilíndrico infinito de radio $a$ es dividido longitudinalmente en
cuartos de cilindro, que se fijan a potenciales $V$, $-V$, $0$, $0$
respectivamente. Calcular el potencial dentro y fuera del cilindro.

{{< details "Solución" >}}

En coordenadas cilíndricas el potencial no depende de $z$ y la solución general
de Laplace es la serie de Fourier en el azimut:

$$
\phi_{\text{int}}=\sum_{n=1}^{\infty}\rho^n\left(a_n\cos n\varphi+b_n\operatorname{sen}n\varphi\right),
\qquad
\phi_{\text{ext}}=\sum_{n=1}^{\infty}\rho^{-n}\left(a_n\cos n\varphi+b_n\operatorname{sen}n\varphi\right)
$$

regular en el eje adentro y en el infinito afuera. Los coeficientes salen de la
condición de contorno sobre la superficie partida:

$$
a_n=\frac{1}{\pi a^{\pm n}}\int_0^{2\pi}\phi_0(\varphi)\cos n\varphi\,d\varphi,
\qquad
b_n=\frac{1}{\pi a^{\pm n}}\int_0^{2\pi}\phi_0(\varphi)\operatorname{sen}n\varphi\,d\varphi
$$

con $\phi_0$ la función escalonada $V,-V,0,0$ por cuartos. Las integrales son
senos y cosenos evaluados en múltiplos de $\pi/2$: la serie alterna signos y
solo sobrevive un patrón de armónicos. El cuadrante a potencial cero no
significa ausencia de campo —el potencial dentro interpola entre los cuatro
valores suavemente, y en el eje exacto toma el promedio de los cuatro, que es
cero.

{{< /details >}}

## Problema 2

Una caja bidimensional ocupa $-b<x<b$, $0<y<a$ con las condiciones de contorno:
$\phi=0$ en el lado $x=-b$, $\partial\phi/\partial x=0$ en el lado $x=b$, y
$\phi=\phi_0$ tanto en el fondo $y=0$ como en el techo $y=a$. Determine el
potencial para cualquier punto del interior de la caja.

{{< details "Solución" >}}

El truco previo es separar la parte constante: el potencial $\phi_0$ solo
satisface todo excepto el lado izquierdo. Escribiendo $\phi=\phi_0+u$, el exceso
$u$ cumple Laplace con $u=0$ en techo, fondo y lado derecho (Neumann) y
$u=-\phi_0$ en el lado izquierdo.

Separando variables $u=X(x)Y(y)$ con $Y$ senoidal para anularse en $y=0,a$:
$Y_n=\operatorname{sen}(n\pi y/a)$. Las funciones en $x$ son exponenciales o
senos hiperbólicos, y la condición de Neumann en $x=b$ fija la combinación:

$$
u=-\phi_0\sum_n c_n\operatorname{sen}\frac{n\pi y}{a}\,\frac{\cosh\left(n\pi(b-x)/a\right)}{\cosh\left(2n\pi b/a\right)}
$$

Los coeficientes salen de imponer $u=-\phi_0$ en $x=-b$, es decir la serie de
Fourier de la constante:

$$
c_n=\frac{2}{a}\int_0^a\operatorname{sen}\frac{n\pi y}{a}dy=\frac{2(1-\cos n\pi)}{n\pi}=\frac{4}{n\pi}\ (n\ \text{impar})
$$

La condición mixta —Dirichlet a la izquierda, Neumann a la derecha— es lo que
escoge el coseno hiperbólico centrado en $b$: las condiciones de contorno no son
decoración, son la mitad del problema.

{{< /details >}}

## Problema 3

Considere una cáscara esférica de radio $R$ con una distribución de carga
$\sigma(\theta)$ en su superficie.

**(a)** Determine la forma general del potencial dentro y fuera de la cáscara
esférica.

**(b)** Demuestre que los coeficientes se relacionan por $B_l=A_lR^{2l+1}$.

**(c)** Demuestre que los coeficientes $A_l$ pueden ser obtenidos de

$$
A_l=\frac{1}{2\varepsilon_0R^{l-1}}\int_0^\pi\sigma(\theta)P_l(\cos\theta)\operatorname{sen}\theta\,d\theta
$$

**(d)** Considere $\sigma(\theta)=k\cos\theta$. Determine el potencial y el
campo eléctrico en este caso.

{{< details "Solución" >}}

**(a)** Con simetría azimutal la solución general de Laplace es la serie de
Legendre:

$$
\phi_{\text{int}}=\sum_lA_lr^lP_l(\cos\theta),
\qquad
\phi_{\text{ext}}=\sum_l\frac{B_l}{r^{l+1}}P_l(\cos\theta)
$$

**(b)** La continuidad del potencial en $r=R$ es igualdad de series de Legendre
—que son ortogonales— así que coeficiente a coeficiente: $A_lR^l=B_l/R^{l+1}$,
es decir $B_l=A_lR^{2l+1}$.

**(c)** El salto de la derivada radial es la densidad superficial,
$\sigma=-\varepsilon_0(\partial_r\phi_{\text{ext}}-\partial_r\phi_{\text{int}})_{r=R}$.
Calculando cada lado con la relación de (b):

$$
\sigma(\theta)=\varepsilon_0\sum_l(2l+1)A_lR^{l-1}P_l(\cos\theta)
$$

La ortogonalidad de los Legendre, $\int_0^\pi
P_lP_{l'}\operatorname{sen}\theta\,d\theta=2\delta_{ll'}/(2l+1)$, invierte la
serie y produce exactamente la fórmula impresa.

**(d)** Para $\sigma=k\cos\theta=kP_1(\cos\theta)$ solo sobrevive $l=1$: la
ortogonalidad mata todo lo demás. Evaluando la fórmula de (c),
$A_1=(k/2\varepsilon_0)\int_0^\pi\cos^2\theta\operatorname{sen}\theta\,d\theta\cdot(1/R^0)=(k/2\varepsilon_0)(2/3)\cdot(3/2)$
—con el factor de la normalización— y resulta $A_1=k/(2\varepsilon_0)$, de modo
que

$$
\phi_{\text{int}}=\frac{k}{2\varepsilon_0}r\cos\theta=\frac{k}{2\varepsilon_0}z,
\qquad
\phi_{\text{ext}}=\frac{kR^3}{2\varepsilon_0}\frac{\cos\theta}{r^2}
$$

Dentro el campo es uniforme y vale $E_z=-k/2\varepsilon_0$; fuera es un dipolo
puro. La cáscara cosinusoidal es el átomo del modelo de polarización: una esfera
cargada así es exactamente lo que produce el desplazamiento uniforme de dos
esferas de carga opuesta.

{{< /details >}}

## Problema 4

El potencial en la superficie de una esfera de radio $R$ es dado por
$\phi_0(\theta)=k\cos^3\theta$. Encuentre el potencial dentro y fuera de la
esfera.

{{< details "Solución" >}}

Todo el trabajo es expresar el dato en Legendre. Con $P_3(x)=(5x^3-3x)/2$ se
invierte: $x^3=\frac25P_3(x)+\frac35P_1(x)$. El potencial de superficie ya es
entonces una combinación de dos armónicos, y cada uno se propaga con su potencia
de $r$ dentro y fuera:

$$
\phi_{\text{int}}=k\left[\frac35\frac{r}{R}P_1(\cos\theta)+\frac25\left(\frac{r}{R}\right)^3P_3(\cos\theta)\right]
$$

$$
\phi_{\text{ext}}=k\left[\frac35\left(\frac{R}{r}\right)^2P_1(\cos\theta)+\frac25\left(\frac{R}{r}\right)^4P_3(\cos\theta)\right]
$$

No hay serie que cortar ni integrales que hacer: cuando el dato de contorno es
un polinomio en $\cos\theta$, el problema es literalmente álgebra. Es el caso
construido para enseñar que cada armónico vive su propia vida radial.

{{< /details >}}

## Problema 5

Suponga que el potencial $\phi_0(\theta)$ en la superficie de una esfera de
radio $R$ es especificado y que no existen cargas dentro ni fuera de la esfera.
Demuestre que la densidad de carga en la esfera está dada por

$$
\sigma(\theta)=\frac{\varepsilon_0}{2R}\sum_{l=0}^{\infty}(2l+1)^2C_lP_l(\cos\theta),
\qquad
C_l=\int_0^\pi\phi_0(\theta)P_l(\cos\theta)\operatorname{sen}\theta\,d\theta
$$

{{< details "Solución" >}}

Es el problema 3 leído al revés. El potencial interior y exterior se escriben
como series de Legendre; imponer el valor en la superficie fija
$A_lR^l=C_l(2l+1)/2$ por la ortogonalidad, es decir $A_l=(2l+1)C_l/(2R^l)$. La
densidad es el salto de la derivada radial como antes:

$$
\sigma=\varepsilon_0\sum_l\left(\frac{(l+1)B_l}{R^{l+2}}+lA_lR^{l-1}\right)P_l=\frac{\varepsilon_0}{2R}\sum_l(2l+1)^2C_lP_l
$$

El factor $(2l+1)^2$ es la firma del problema inverso: los armónicos altos del
potencial piden densidades amplificadas cuadráticamente. Por eso los detalles
finos de $\phi_0$ cuestan tanta carga superficial —los multipolos altos decaen
rápido lejos pero son caros de mantener en la superficie.

{{< /details >}}

## Problema 6

Se tiene un paralelepípedo de lados $a,b,c$ cuyas caras están a potencial cero
menos la cara $z=c$ la cual está a potencial $V(x,y)$. Calcular el potencial en
los puntos interiores del paralelepípedo.

{{< details "Solución" >}}

Separación de variables en cartesianas con cinco caras nulas: las funciones en
$x$ e $y$ son senos que mueren en $0,a$ y $0,b$, y la de $z$ es el seno
hiperbólico que muere en $z=0$:

$$
\phi=\sum_{n,m}A_{nm}\operatorname{sen}\frac{n\pi x}{a}\operatorname{sen}\frac{m\pi y}{b}\operatorname{senh}\left(\pi\sqrt{\frac{n^2}{a^2}+\frac{m^2}{b^2}}\,z\right)
$$

Los coeficientes son la transformada de Fourier doble del dato en el techo:

$$
A_{nm}=\frac{4}{ab\operatorname{senh}\left(\pi c\sqrt{n^2/a^2+m^2/b^2}\right)}\int_0^a\int_0^bV(x,y)\operatorname{sen}\frac{n\pi x}{a}\operatorname{sen}\frac{m\pi y}{b}\,dy\,dx
$$

La estructura es universal: las dimensiones horizontales ponen los nodos y la
vertical pone el crecimiento hiperbólico. Cuanto más alto el modo $(n,m)$, más
rápido decae hacia el fondo —otra vez la lección de que los detalles finos no
llegan lejos.

{{< /details >}}

## Problema 7

Dos cargas iguales que están separadas una distancia $2b$ ($a\ll b$). Calcular
el radio $a$ de una esfera conductora tal que ubicada en el medio y conectada a
tierra anule la repulsión entre las cargas puntuales.

{{< details "Solución" >}}

La esfera a tierra se reemplaza por las cargas imagen: la carga $q$ en $x=b$
crea una imagen $-qa/b$ en $x=a^2/b$, y la de la izquierda su simétrica en
$-a^2/b$. Sobre la carga de la derecha actúan la repulsión de la otra real y las
atracciones de ambas imágenes. Dividiendo todo por $q^2/4\pi\varepsilon_0$, la
condición de fuerza nula es

$$
\frac{1}{4b^2}=\frac{a/b}{(b-a^2/b)^2}+\frac{a/b}{(b+a^2/b)^2}
$$

Con $u=a/b$ la ecuación es algebraica pura:

$$
\frac14=\frac{u}{(1-u^2)^2}+\frac{u}{(1+u^2)^2}=\frac{2u(1+u^4)}{(1-u^4)^2}
\quad\Rightarrow\quad
8u(1+u^4)=(1-u^4)^2
$$

Para $u$ pequeño la ecuación es $8u\approx1$ y la solución exacta es $u=0.1249$
—indistinguible de la aproximación:

$$
\boxed{a\approx\frac{b}{8}}
$$

La física del resultado: la esfera a tierra atrae cada carga hacia el centro con
una fuerza que crece cúbicamente con su tamaño relativo, y hay exactamente un
radio donde compensa la repulsión mutua. Una esfera de un octavo de la media
separación basta para sostener dos cargas en equilibrio inestable —equilibrio,
porque el teorema de Earnshaw no aplica cuando hay conductores conectados a
tierra.

{{< /details >}}

## Problema 8

Una lámina conductora infinita sobre la cual se ha hecho una protuberancia
hemisférica está conectada a tierra. A una distancia $d$ del centro del
hemisferio se coloca una carga puntual $q$. Determinar:

**(a)** La fuerza sobre la carga $q$.

**(b)** La densidad superficial de carga sobre el hemisferio.

{{< details "Solución" >}}

Con la carga sobre el eje de la protuberancia a distancia $d$ del centro, el
método de imágenes necesita tres imágenes: la esférica $q_1=-qa/d$ a $a^2/d$ del
centro sobre el mismo eje, y las dos especulares en el plano —$-q$ a distancia
$d$ detrás de la lámina y $+qa/d$ a $a^2/d$ detrás. Las cuatro cargas juntas
dejan tanto el plano como la esfera a potencial cero, como pide la tierra.

**(a)** La fuerza sobre $q$ es la suma de Coulomb con las tres imágenes. Tomando
positivo hacia la lámina: atracción hacia la imagen esférica a distancia
$d-a^2/d$, atracción hacia la especular $-q$ a $2d$ y repulsión de la imagen de
la imagen a $d+a^2/d$:

$$
F=\frac{q^2}{4\pi\varepsilon_0}\left[\frac{a/d}{(d-a^2/d)^2}-\frac{a/d}{(d+a^2/d)^2}+\frac{1}{4d^2}\right]
$$

hacia la lámina. El primer paréntesis es la contribución de la protuberancia
—los dos términos casi se cancelan cuando $d\gg a$, porque una esfera pequeña y
lejana es casi neutra vista de cerca— y el último es lo que la lámina plana sola
ejercería.

**(b)** La densidad sobre el hemisferio es la derivada normal del potencial
total en la superficie esférica, $\sigma=-\varepsilon_0\partial\phi/\partial r$
en $r=a$: una cuenta larga pero puramente mecánica una vez construido el sistema
de imágenes, máxima en la punta de la protuberancia que mira a la carga. El
método convierte el problema de contorno en aritmética: todo el arte está en la
construcción de las imágenes, no en la cuenta.

{{< /details >}}
