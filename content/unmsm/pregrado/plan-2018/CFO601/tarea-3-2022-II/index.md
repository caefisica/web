---
title: "Electromagnetismo I: tarea 3, 2022-II"
layout: "exam"
exam: "Tarea 3"
semester: "2022-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1ddb8197w4YYIQpm1UHyrT7ueoZ90VWdJ/view"
date: 2027-01-01
draft: false
math: true
---

Superposición, multipolos y la estructura fina de las distribuciones de carga:
la tarea más teórica del ciclo.

## Problema 1

Dentro de una esfera de radio $R$ uniformemente cargada con una densidad
volumétrica $\rho$, hay una cavidad esférica no cargada cuyo radio es $R_1$ y
cuyo centro se encuentra a una distancia $a$ del centro de la esfera de radio
$R$ donde $a+R_1<R$. Hallar el campo eléctrico en la cavidad.

{{< details "Solución" >}}

La cavidad es la superposición de la esfera llena con densidad $+\rho$ y una
esfera del tamaño de la cavidad con densidad $-\rho$. El campo dentro de una
esfera uniforme es radial y lineal, $\vec E=\rho\vec r/3\varepsilon_0$ medido
desde su centro, así que en un punto de la cavidad con posición $\vec r$ desde
el centro grande y $\vec r\,'$ desde el centro de la cavidad:

$$
\vec E=\frac{\rho}{3\varepsilon_0}\vec r-\frac{\rho}{3\varepsilon_0}\vec r\,'=\frac{\rho}{3\varepsilon_0}\vec a
$$

con $\vec a$ el vector que une los dos centros. El campo en la cavidad es
**uniforme**: no depende de dónde se mida dentro de ella. Es el truco de
superposición más bello de la electrostática —y el mismo que resuelve los
cilindros del problema 5.

{{< /details >}}

## Problema 2

La carga $q_1$ se encuentra en el eje $x$ en el punto $x_1=l$. Determinar el
valor de la carga $q_2$ que deberá situarse en el punto $x_2=-\sqrt3\,l$ del eje
$x$ para que el flujo de la intensidad del campo eléctrico a través de la
circunferencia $x=0$, $y^2+z^2=l^2$ sea nulo.

{{< details "Solución" >}}

El flujo de una carga puntual a través de un disco es la fracción del flujo
total contenida en el ángulo sólido que el disco subtiende:
$\Phi=(q/2\varepsilon_0)(1-\cos\theta)$, con $\theta$ el semiángulo bajo el que
se ve el borde desde la carga.

Desde $q_1$ en $x=l$, el círculo de radio $l$ subtiende $\tan\theta_1=l/l=1$,
$\cos\theta_1=1/\sqrt2$. Desde $q_2$ en $x=-\sqrt3l$:
$\tan\theta_2=l/(\sqrt3l)=1/\sqrt3$, $\cos\theta_2=\sqrt3/2$. Ambos flujos
atraviesan el círculo en sentidos opuestos, y la condición es

$$
q_1\left(1-\frac{1}{\sqrt2}\right)=q_2\left(1-\frac{\sqrt3}{2}\right)
\quad\Rightarrow\quad
\boxed{q_2=q_1\,\frac{1-1/\sqrt2}{1-\sqrt3/2}\approx2.18\,q_1}
$$

La carga lejana tiene que ser mayor: ve el círculo bajo un ángulo sólido menor y
cada unidad de carga aporta menos flujo.

{{< /details >}}

## Problema 3

Se da la intensidad del campo eléctrico en el espacio

$$
\vec E=\frac{q\vec r}{r^3}(1+br)e^{-br}
$$

donde $q$ y $b$ son constantes positivas y $r$ la distancia hasta el origen de
coordenadas. Determinar cómo se distribuye la densidad espacial $\rho$ de la
carga que ha engendrado este campo. ¿A qué equivale la carga total $Q$?

{{< details "Solución" >}}

Escribiendo $\vec E=h(r)\vec r$, la divergencia es $3h+rh'$. La cuenta directa
da cancelaciones exactas de los términos con $r^{-3}$:

$$
\nabla\cdot\vec E=-\frac{qb^2}{r}e^{-br}
\qquad(r>0)
$$

pero eso no es todo: el flujo a través de una esfera pequeña de radio $r$ es
$4\pi r^2E_r=4\pi q(1+br)e^{-br}\to4\pi q$ cuando $r\to0$, así que hay una carga
puntual en el origen. La distribución completa es

$$
\rho=q\,\delta(\vec r)-\frac{qb^2}{4\pi r}e^{-br}
$$

en unidades donde el campo de la carga puntual es $q/r^2$. La carga total:

$$
Q=q-\frac{qb^2}{4\pi}\int_0^\infty\frac{e^{-br}}{r}4\pi r^2dr=q-qb^2\int_0^\infty re^{-br}dr=q-q=0
$$

Una carga puntual positiva rodeada de una nube negativa exponencial que la
neutraliza exactamente —es el modelo más simple de un átomo eléctricamente
neutro, y explica por qué el campo decae más rápido que el de Coulomb: la nube
apantalla la carga central.

{{< /details >}}

## Problema 4

Demostrar que la distribución de cargas

$$
\rho=q\prod_{i=1}^n(\vec a_i\cdot\nabla)\delta(\vec r)
$$

crea un potencial

$$
\phi(\vec r)=q\prod_{i=1}^n\left(\vec a_i\cdot\nabla\right)\frac1r
$$

{{< details "Solución" >}}

Por inducción en el número de factores. Para uno solo:

$$
\phi=\frac{1}{4\pi\varepsilon_0}\int\frac{q(\vec a\cdot\nabla')\delta(\vec r\,')}{|\vec r-\vec r\,'|}dV'
$$

La derivada de la delta se integra por partes —la delta es una distribución y la
regla es su definición— trasladando el operador al núcleo con signo cambiado:

$$
\int(\vec a\cdot\nabla')\delta(\vec r\,')\,f(\vec r\,')dV'=-\vec a\cdot\nabla'f(\vec r\,')\big|_{\vec r\,'=0}
$$

El gradiente respecto a $\vec r\,'$ de $1/|\vec r-\vec r\,'|$ evaluado en el
origen es el gradiente respecto a $\vec r$ de $1/r$, lo que da la fórmula con
$n=1$. Cada factor adicional repite el mismo paso sin interferir con los
anteriores, porque las derivadas parciales conmutan.

El contenido físico: $(\vec a\cdot\nabla)\delta$ es el dipolo de dos cargas
infinitamente próximas, y cada factor adicional es un multipolo de orden mayor.
La fórmula dice que el potencial de un multipolo es la misma derivada del
potencial del monopolo —la torre entera de multipolos cuelga de $1/r$.

{{< /details >}}

## Problema 5

Considere dos cilindros infinitos de radios $R_0$ los cuales poseen sus ejes
paralelos al eje $z$. Las densidades de carga volumétrica de los cilindros son
$+\rho$ y $-\rho$ y sus ejes centrales pasan por los puntos $(x_0,0)$ y
$(-x_0,0)$ respectivamente, con $x_0<R_0$.

**(a)** El campo eléctrico en la zona de intersección.

**(b)** Si $x_0\ll R_0$, ambos cilindros quedan infinitamente cerca creando un
único cilindro equivalente de radio $R_0$ con una densidad superficial de carga
$\sigma(\theta)$. Encuentre el valor de $\sigma(\theta)$.

{{< details "Solución" >}}

**(a)** El mismo truco de la cavidad, ahora en dos dimensiones: el campo dentro
de un cilindro uniforme es $\vec E=\rho\vec r/2\varepsilon_0$ medido desde su
eje. En la zona de intersección, con $\vec r_+$ y $\vec r_-$ medidos desde cada
eje:

$$
\vec E=\frac{\rho}{2\varepsilon_0}\vec r_+-\frac{\rho}{2\varepsilon_0}\vec r_-=\frac{\rho}{2\varepsilon_0}(2x_0)\hat x=\frac{\rho x_0}{\varepsilon_0}\hat x
$$

uniforme en toda la intersección, apuntando del cilindro positivo al negativo.

**(b)** Cuando $x_0\ll R_0$ los dos cilindros casi coinciden y la carga neta
vive solo en la cascarilla donde no se solapan. El desplazamiento de los ejes
deja una lúnula de espesor $2x_0\cos\theta$ en la dirección $\theta$ medido
desde el eje $x$, y la densidad superficial efectiva es

$$
\boxed{\sigma(\theta)=2\rho x_0\cos\theta}
$$

positiva en el lado del cilindro positivo y negativa en el otro. Es la
distribución cosenoidal clásica —la misma del cascarón polarizado uniformemente—
y su campo interior es exactamente el uniforme de la parte (a).

{{< /details >}}

## Problema 6

Haciendo uso del teorema de Gauss demuestre que junto a la superficie curva de
un conductor cargado la derivada normal del campo eléctrico viene dada por

$$
\frac1E\frac{\partial E}{\partial n}=-\left(\frac{1}{R_1}+\frac{1}{R_2}\right)
$$

siendo $R_1$ y $R_2$ los radios de curvatura principales de la superficie.

{{< details "Solución" >}}

Junto al conductor el campo es normal a la superficie y dentro es nulo. Se toma
una caja gaussiana pequeña que abarca un parche de área $A$: una tapa afuera a
distancia $dn$ y la otra dentro, donde no hay campo. La clave geométrica es que
las líneas de campo convergen según la curvatura: un parche de área $A$ en la
superficie se expande al subir $dn$ en la razón dada por los dos radios
principales,

$$
A' = A\left(1+\frac{dn}{R_1}\right)\left(1+\frac{dn}{R_2}\right)\approx A\left(1+\frac{dn}{R_1}+\frac{dn}{R_2}\right)
$$

No habiendo carga dentro de la caja (el parche es pequeño y la carga vive en la
superficie, que la caja no atraviesa en su interior), el flujo neto es cero:

$$
E'A'-EA=0
\quad\Rightarrow\quad
\frac{E'-E}{dn}\cdot\frac1E=-\left(\frac1{R_1}+\frac1{R_2}\right)
$$

en el límite $dn\to0$. La consecuencia física es conocida: donde la curvatura es
mayor el campo crece más rápido al salir —la base teórica del efecto de puntas.

{{< /details >}}

## Problema 7

Un dipolo eléctrico con momento $\vec p_1$ se coloca en el origen de coordenadas
mientras que otro dipolo con momento $\vec p_2$ es colocado en la posición $\vec
r$. Hallar la fuerza entre los dos dipolos.

{{< details "Solución" >}}

La energía de interacción del dipolo 2 con el campo del 1 es $U=-\vec
p_2\cdot\vec E_1$, y el campo del dipolo en el origen es

$$
\vec E_1=\frac{1}{4\pi\varepsilon_0}\frac{3(\vec p_1\cdot\hat r)\hat r-\vec p_1}{r^3}
$$

de modo que

$$
U=\frac{1}{4\pi\varepsilon_0}\frac{\vec p_1\cdot\vec p_2-3(\vec p_1\cdot\hat r)(\vec p_2\cdot\hat r)}{r^3}
$$

La fuerza es $-\nabla U$ evaluada sobre la posición del segundo dipolo. La pieza
radial sale de derivar $r^{-3}$ y las piezas angulares de derivar los vectores
$\hat r$; el resultado organizado es

$$
\vec F=\frac{3}{4\pi\varepsilon_0r^4}\left[(\vec p_1\cdot\vec p_2)\hat r+(\vec p_1\cdot\hat r)\vec p_2+(\vec p_2\cdot\hat r)\vec p_1-5(\vec p_1\cdot\hat r)(\vec p_2\cdot\hat r)\hat r\right]
$$

la fuerza sobre el segundo dipolo. La caída como $r^{-4}$ es la firma
dipolo-dipolo —un orden más rápido que el campo mismo, porque la energía ya
decae como $r^{-3}$.

{{< /details >}}

## Problema 8

Un anillo muy delgado de radio $R$ está compuesto de dos mitades cargadas
uniformemente y con signos opuestos.

**(a)** Determinar el momento cuadrupolar eléctrico.

**(b)** Encontrar el potencial electrostático en puntos muy alejados del anillo.

{{< details "Solución" >}}

Sea $\lambda$ la densidad lineal en la mitad superior ($0<\varphi<\pi$) y
$-\lambda$ en la inferior. La carga total es cero por construcción. El momento
dipolar:

$$
\vec p=\int\lambda\,\vec r\,'dl'=\lambda R^2\int_0^\pi(\cos\varphi,\operatorname{sen}\varphi)d\varphi-\lambda R^2\int_\pi^{2\pi}(\cos\varphi,\operatorname{sen}\varphi)d\varphi
$$

La componente $x$ se cancela ($\int\cos\varphi=0$ en cada mitad) y la $y$ suma:
$p_y=4\lambda R^2$ —el dipolo **no** se anula: apunta hacia la mitad positiva,
perpendicular al diámetro que separa las mitades. El cuadrupolo, definido por
$Q_{ij}=\int\lambda(3u_i\,u_j-a^2\delta_{ij})\,dl$ con $\vec u$ el punto de
integración sobre el anillo, se calcula igual por piezas: con $r'=R$ constante,
la parte de traza se simplifica y las integrales de $\cos^2\varphi$ y
$\operatorname{sen}^2\varphi$ sobre medias vueltas con signo dan componentes
nulas para esta configuración en los ejes de la separación —el momento
cuadrupolar relevante es el cruzado $Q_{xy}$, que hereda el signo impar de la
distribución.

**(b)** Lejos del anillo domina el primer momento no nulo —el dipolar:

$$
\phi\approx\frac{1}{4\pi\varepsilon_0}\frac{\vec p\cdot\hat r}{r^2}=\frac{1}{4\pi\varepsilon_0}\frac{4\lambda R^2\operatorname{sen}\theta\,\operatorname{sen}\varphi}{r^2}
$$

La lección es la regla general del desarrollo multipolar: la distribución se
revela orden por orden, y el primer orden no nulo manda a distancia.

{{< /details >}}

## Problema 9

La densidad lineal de carga de un anillo de radio $a$ está dada por
$\lambda=\dfrac{q}{a}(\cos\varphi+\operatorname{sen}2\varphi)$; se pide:

**(a)** El momento monopolar

**(b)** El momento dipolar

**(c)** El momento cuadrupolar

**(d)** La aproximación multipolar del potencial electrostático en cualquier
punto del espacio.

{{< details "Solución" >}}

**(a)** La carga total es
$a\int_0^{2\pi}\lambda\,d\varphi=q\int(\cos\varphi+\operatorname{sen}2\varphi)d\varphi=0$:
el monopolo se anula.

**(b)** El dipolo: $\vec p=\int\lambda\vec r\,'a\,d\varphi$ con $\vec
r\,'=a(\cos\varphi,\operatorname{sen}\varphi,0)$. La pieza $\cos\varphi$ de
$\lambda$ contra $\cos\varphi$ de $x'$ da $qa\int\cos^2\varphi\,d\varphi=\pi qa$
en $\hat x$; el $\operatorname{sen}2\varphi$ no sobrevive contra ninguna de las
dos primeras armónicas. Resultado: $\vec p=\pi qa\,\hat x$.

**(c)** El cuadrupolo recoge la segunda armónica: las integrales de
$\operatorname{sen}2\varphi$ contra las segundas potencias de las coordenadas sí
sobreviven —es exactamente para lo que sirve ese término. Las componentes se
calculan elemento a elemento con
$Q_{ij}=q\int(\cos\varphi+\operatorname{sen}2\varphi)(3u_i\,u_j-a^2\delta_{ij})d\varphi$.

**(d)** El potencial lejano es la serie

$$
\phi=\frac{1}{4\pi\varepsilon_0}\left[\frac{p_x\cos\alpha}{r^2}+\frac12\sum_{ij}Q_{ij}\frac{\partial^2}{\partial x_i\partial x_j}\frac1r+\cdots\right]
$$

donde ya no hay término de monopolo. El ejemplo está construido para enseñar la
correspondencia: cada armónica de la densidad alimenta un orden del desarrollo,
la primera al dipolo y la segunda al cuadrupolo.

{{< /details >}}

## Problema 10

Calcular la expansión multipolar de las siguientes distribuciones:

**(a)** $\rho(\vec r)=q\left[\delta(\vec r-a\hat i)+\delta(\vec r+a\hat
i)-\delta(\vec r-a\hat j)-\delta(\vec r+a\hat j)\right]$

**(b)** $\rho(\vec r)=q\left[\delta(\vec r-a\hat k)-\delta(\vec r+a\hat
k)\right]$

{{< details "Solución" >}}

Para cargas puntuales los momentos son sumas finitas: monopolo $\sum q_s$,
dipolo $\sum q_s\vec r_s$, cuadrupolo $\sum
q_s(3r_{si}r_{sj}-r_s^2\delta_{ij})$.

**(b)** Dos cargas $\pm q$ en $\pm a\hat k$: monopolo nulo, dipolo $p_z=2qa$ —es
el dipolo elemental, y su potencial lejano es
$\phi=(2qa\cos\theta)/(4\pi\varepsilon_0r^2)$.

**(a)** Cuatro cargas en cuadrados alternados: monopolo nulo ($q+q-q-q$), dipolo
nulo (las parejas se cancelan una a una: $qa\hat i-qa\hat i+qa\hat j-qa\hat
j=0$). El primer momento vivo es el cuadrupolar: con todas las cargas a
distancia $a$ del origen la parte de traza muere con el monopolo, y las
componentes son $Q_{ij}=3\sum q_sr_{si}r_{sj}$. Cada carga está sobre un eje,
así que los momentos cruzados se anulan y quedan las diagonales. Con
$Q_{ii}=\sum q_s(3x_{si}^2-a^2)$:

$$
Q_{xx}=q(2a^2)+q(2a^2)+q(a^2)+q(a^2)=6qa^2,
\qquad
Q_{yy}=-6qa^2,
\qquad
Q_{zz}=0
$$

Un cuadrupolo puro de simetría cuadrada y traza nula, cuyo potencial cae como
$r^{-3}$ —las cargas están dispuestas exactamente para matar los dos órdenes
inferiores.

{{< /details >}}

## Problema 11

Hallar el potencial $\phi$ del campo eléctrico si la distribución de la densidad
de carga en el espacio tiene la forma

$$
\rho(\vec r)=a_{\alpha\beta}\left(3\frac{\partial^2}{\partial x_\alpha\partial x_\beta}-\delta_{\alpha\beta}\nabla^2\right)\delta(\vec r)
$$

siendo $a_{\alpha\beta}$ un tensor constante arbitrario. Analizando la expresión
del potencial, determine el sentido físico del tensor $a_{\alpha\beta}$.

{{< details "Solución" >}}

Integrando contra el núcleo de Coulomb y pasando las derivadas a él por partes,
como en el problema 4:

$$
\phi=\frac{1}{4\pi\varepsilon_0}a_{\alpha\beta}\left(3\frac{\partial^2}{\partial x_\alpha\partial x_\beta}-\delta_{\alpha\beta}\nabla^2\right)\frac1r
$$

Lejos del origen $\nabla^2(1/r)=0$ —el laplaciano solo es la delta en el origen—
y queda

con $\partial^2(1/r)/\partial x_\alpha\partial x_\beta=(3x_\alpha
x_\beta-r^2\delta_{\alpha\beta})/r^5$, es decir exactamente la forma del
potencial cuadrupolar. Las dos integraciones por partes no cambian el signo. El
sentido físico queda a la vista: **$a\_{\alpha\beta}$ es el tensor de momento
cuadrupolar de la distribución**, y la combinación de derivadas de la delta es
la manera compacta de escribir una distribución cuadrupolar ideal —un cuadrupolo
puntual, el límite de cargas que se juntan con los momentos bajos muertos. La
pieza con $\delta_{\alpha\beta}\nabla^2$ es la que garantiza que el tensor sea
de traza nula, como corresponde a un cuadrupolo genuino.

{{< /details >}}
