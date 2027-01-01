---
title: "Electromagnetismo I: tarea 2, 2022-II"
layout: "exam"
exam: "Tarea 2"
semester: "2022-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1sjCngBSv3sFo6r5vp7ZQjRFlUFUiCMTg/view"
date: 2027-01-01
draft: false
math: true
---

Electrostática por integración directa: barras, placas, esferas, anillos,
cilindros y un cono. Aquí no hay trucos de contorno todavía —solo la ley de
Coulomb sumada con paciencia, y la geometría hace todo el trabajo.

## Problema 1

Una barra cargada con densidad lineal de carga $\lambda=\lambda_0+kx$, siendo
$\lambda_0$ y $k$ constantes, se extiende desde $x=-a$ hasta $x=b$ sobre el eje
$x$.

**(a)** Calcular el potencial eléctrico a una distancia $R$ sobre el eje $y$.

**(b)** Calcular el campo eléctrico en el mismo punto.

{{< details "Solución" >}}

**(a)** Cada elemento $dx$ aporta
$dV=(4\pi\varepsilon_0)^{-1}(\lambda_0+kx)dx/\sqrt{x^2+R^2}$. Las dos integrales
necesarias son elementales:

$$
\int\frac{dx}{\sqrt{x^2+R^2}}=\ln\left(x+\sqrt{x^2+R^2}\right),
\qquad
\int\frac{x\,dx}{\sqrt{x^2+R^2}}=\sqrt{x^2+R^2}
$$

y evaluando entre $-a$ y $b$:

$$
V=\frac{1}{4\pi\varepsilon_0}\left[\lambda_0\ln\frac{b+\sqrt{b^2+R^2}}{-a+\sqrt{a^2+R^2}}+k\left(\sqrt{b^2+R^2}-\sqrt{a^2+R^2}\right)\right]
$$

**(b)** Las componentes del campo se integran por separado. Con $\vec r=(0,R)$ y
el elemento en $(x,0)$, la distancia al cuadrado es $x^2+R^2$ y el vector
desplazamiento $(-x,R)$:

$$
E_x=-\frac{1}{4\pi\varepsilon_0}\int_{-a}^{b}\frac{(\lambda_0+kx)x}{(x^2+R^2)^{3/2}}dx,
\qquad
E_y=\frac{R}{4\pi\varepsilon_0}\int_{-a}^{b}\frac{\lambda_0+kx}{(x^2+R^2)^{3/2}}dx
$$

Las integrales que aparecen son

$$
\int\frac{x\,dx}{(x^2+R^2)^{3/2}}=-\frac{1}{\sqrt{x^2+R^2}},
\quad
\int\frac{dx}{(x^2+R^2)^{3/2}}=\frac{x}{R^2\sqrt{x^2+R^2}},
\quad
\int\frac{x^2dx}{(x^2+R^2)^{3/2}}=\ln\left(x+\sqrt{x^2+R^2}\right)-\frac{x}{\sqrt{x^2+R^2}}
$$

y la evaluación entre los extremos es aritmética. De comprobación: derivando el
potencial de (a), $E_y=-\partial V/\partial R$ reproduce el mismo resultado,
como debe ser.

{{< /details >}}

## Problema 2

Una placa infinita de espesor $a$ está uniformemente cargada con una densidad
volumétrica de carga $\rho$. Halle la intensidad de campo eléctrico y el
potencial eléctrico en cualquier punto.

{{< details "Solución" >}}

Por simetría todo depende de la coordenada $z$ perpendicular a la placa, con la
placa ocupando $-a/2<z<a/2$. Una superficie gaussiana de pastilla centrada da,
dentro y fuera:

$$
E=\frac{\rho z}{\varepsilon_0}\quad(|z|<a/2),
\qquad
E=\pm\frac{\rho a}{2\varepsilon_0}\quad(|z|>a/2)
$$

El campo crece linealmente dentro —cada capa intermedia solo siente la carga por
debajo de ella— y se satura al valor de la placa delgada equivalente fuera.
Integrando, con la referencia $V(0)=0$:

$$
V=-\frac{\rho z^2}{2\varepsilon_0}\quad(|z|<a/2),
\qquad
V=-\frac{\rho a}{2\varepsilon_0}\left(|z|-\frac{a}{4}\right)\quad(|z|>a/2)
$$

continuo en $z=\pm a/2$ como exige la física: solo el campo salta cuando hay
carga superficial, y aquí la carga es volumétrica.

{{< /details >}}

## Problema 3

El plano $z=0$ está cargado con una densidad de carga periódica
$\sigma=\sigma_0\operatorname{sen}\alpha x\operatorname{sen}\beta y$, donde
$\sigma_0,\alpha,\beta$ son constantes. Hallar el potencial de este sistema de
cargas en cualquier punto.

{{< details "Solución" >}}

La periodicidad del plano obliga al ansatz $\phi=f(z)\operatorname{sen}\alpha
x\operatorname{sen}\beta y$. Fuera del plano no hay carga y Laplace exige

$$
f''=(\alpha^2+\beta^2)f
\quad\Rightarrow\quad
f\propto e^{-\kappa|z|},
\qquad
\kappa=\sqrt{\alpha^2+\beta^2}
$$

La condición de salto del campo en la superficie cargada,
$E_z(0^+)-E_z(0^-)=\sigma/\varepsilon_0$, fija la amplitud:

$$
\boxed{\phi=\frac{\sigma_0}{2\varepsilon_0\sqrt{\alpha^2+\beta^2}}\,e^{-\sqrt{\alpha^2+\beta^2}|z|}\operatorname{sen}\alpha x\operatorname{sen}\beta y}
$$

El potencial imita la forma de la carga y decae exponencialmente con la
distancia, tanto más rápido cuanto más fino es el patrón: los detalles
espaciales pequeños de una distribución no se ven de lejos. Es la razón por la
que los multipolos altos importan solo de cerca.

{{< /details >}}

## Problema 4

El espacio entre dos esferas concéntricas de radios $R_1$ y $R_2$ ($R_1<R_2$)
está cargado con una densidad volumétrica de carga $\rho=\alpha r^{-2}$. Hallar
la carga total $q$, el potencial y la intensidad de campo eléctrico en cualquier
punto del espacio.

{{< details "Solución" >}}

La carga total sale directo:

$$
q=\int_{R_1}^{R_2}\frac{\alpha}{r^2}4\pi r^2dr=4\pi\alpha(R_2-R_1)
$$

Por la simetría esférica el campo es radial y Gauss lo da en cada región. La
carga encerrada hasta radio $r$ dentro de la cáscara es $4\pi\alpha(r-R_1)$, así
que

$$
E=0\quad(r<R_1),
\qquad
E=\frac{\alpha(r-R_1)}{\varepsilon_0r^2}\quad(R_1<r<R_2),
\qquad
E=\frac{\alpha(R_2-R_1)}{\varepsilon_0r^2}\quad(r>R_2)
$$

El potencial se obtiene integrando el campo desde el infinito:

$$
V(r>R_2)=\frac{\alpha(R_2-R_1)}{\varepsilon_0r}
$$

$$
V(R_1<r<R_2)=\frac{\alpha(R_2-R_1)}{\varepsilon_0R_2}+\frac{\alpha}{\varepsilon_0}\ln\frac{R_2}{r}-\frac{\alpha R_1}{\varepsilon_0}\left(\frac1r-\frac1{R_2}\right)
$$

y dentro de la cavidad el potencial es constante, su valor en $R_1$. La densidad
$1/r^2$ es la que hace que la carga crezca linealmente con el radio —cada
cáscara esférica aporta exactamente lo mismo.

{{< /details >}}

## Problema 5

Una espira de alambre de forma circular de radio $a$ tiene una carga eléctrica
uniformemente distribuida con densidad lineal $\lambda$.

**(a)** Demostrar que el potencial y el campo eléctrico en un punto fuera del
eje vertical que pasa por el centro de la espira puede ser expresado en función
de las integrales elípticas de primera y segunda clase.

**(b)** A partir de las consideraciones anteriores analizar el caso en el cual
el punto de análisis se encuentra sobre el eje vertical y perpendicular a la
espira.

{{< details "Solución" >}}

**(a)** En coordenadas cilíndricas con la espira en el plano $z=0$, el punto
$(\rho,z)$ dista $\sqrt{\rho^2+a^2-2\rho a\cos\varphi'+z^2}$ del elemento en
azimut $\varphi'$:

$$
V=\frac{\lambda a}{4\pi\varepsilon_0}\int_0^{2\pi}\frac{d\varphi'}{\sqrt{\rho^2+a^2+z^2-2\rho a\cos\varphi'}}
$$

La sustitución $\varphi'=\pi-2\psi$ convierte el coseno en
$1-2\operatorname{sen}^2\psi$ y la integral toma la forma canónica

$$
V=\frac{\lambda a}{\pi\varepsilon_0\sqrt{(\rho+a)^2+z^2}}K(m),
\qquad
m=\frac{4\rho a}{(\rho+a)^2+z^2}
$$

donde $K(m)=\int_0^{\pi/2}(1-m\operatorname{sen}^2\psi)^{-1/2}d\psi$ es la
integral elíptica completa de primera clase. Al derivar para el campo aparece
$dK/dm=(E(m)-(1-m)K(m))/(2m(1-m))$, que introduce la de segunda clase $E(m)$: el
potencial vive en $K$ y el campo en la pareja $K,E$. No es capricho que no haya
forma elemental —la espira es el problema más simple de la electrostática que
escapa a las funciones de siempre.

**(b)** Sobre el eje, $\rho=0$ y $m=0$: $K(0)=\pi/2$ y la distancia es uniforme,
$\sqrt{a^2+z^2}$. Todo colapsa a la fórmula elemental

$$
V=\frac{\lambda a}{2\varepsilon_0\sqrt{a^2+z^2}}=\frac{q}{4\pi\varepsilon_0\sqrt{a^2+z^2}},
\qquad
E_z=\frac{qz}{4\pi\varepsilon_0(a^2+z^2)^{3/2}}
$$

con las demás componentes nulas por simetría —el límite en el que las elípticas
se vuelven innecesarias.

{{< /details >}}

## Problema 6

Un cilindro circular de radio $R$ y altura $L$ está orientado a lo largo del eje
$Z$. Tiene densidad volumétrica de carga $\rho(z)=\rho_0+\alpha z$ donde
$\rho_0$ y $\alpha$ son constantes positivas. Con respecto a un origen en el
centro del cilindro, encontrar el campo y el potencial eléctrico en la posición
$(0,0,z)$ con $z$ dentro y fuera del cilindro. Calcule el campo y el potencial
eléctrico en el centro del cilindro.

{{< details "Solución" >}}

El método es apilar discos: un disco de radio $R$ y carga superficial $\sigma$
crea sobre su eje, a distancia $d$, el campo
$E=(\sigma/2\varepsilon_0)(1-d/\sqrt{R^2+d^2})$ apuntando alejándose del disco.
Cada capa $dz'$ del cilindro es un disco con $\sigma=\rho(z')dz'$, y el campo en
el punto $z$ del eje es la suma con signos según la posición relativa:

$$
E(z)=\frac{1}{2\varepsilon_0}\int_{-L/2}^{L/2}\rho(z')\operatorname{sgn}(z-z')\left(1-\frac{|z-z'|}{\sqrt{R^2+(z-z')^2}}\right)dz'
$$

Las integrales son elementales —potencias de $(z-z')$ sobre la raíz— y se
evalúan por separado dentro y fuera.

En el centro la simetría hace el trabajo: la parte uniforme $\rho_0$ aporta
capas simétricas que se cancelan par a par, así que solo sobrevive el gradiente
$\alpha z'$, cuyas dos mitades empujan ambas hacia $-z$:

$$
E_z(0)=-\frac{\alpha}{\varepsilon_0}\int_0^{L/2}z'\left(1-\frac{z'}{\sqrt{R^2+z'^2}}\right)dz'
$$

La primera pieza integra a $L^2/8$ y la segunda es la tabla $\int
x^2/\sqrt{R^2+x^2}\,dx=\frac{x}{2}\sqrt{R^2+x^2}-\frac{R^2}{2}\ln\left(x+\sqrt{R^2+x^2}\right)$:

$$
E_z(0)=-\frac{\alpha}{\varepsilon_0}\left[\frac{L^2}{8}-\frac{L}{4}\sqrt{R^2+\frac{L^2}{4}}+\frac{R^2}{2}\ln\frac{\frac{L}{2}+\sqrt{R^2+\frac{L^2}{4}}}{R}\right]
$$

El signo es físico: el cilindro tiene más carga arriba que abajo y el centro
siente la diferencia. Para el potencial basta integrar el campo a lo largo del
eje; en el centro la parte uniforme sí contribuye, pues el potencial suma sin
cancelación de signos.

{{< /details >}}

## Problema 7

¿Cuál es el campo y el potencial eléctrico en el centro de un cascarón esférico
de radio $R$ si la mitad de su superficie tiene densidad superficial de carga
uniforme $+\sigma$ y la otra mitad $-2\sigma$?

{{< details "Solución" >}}

El potencial es la parte fácil: cada elemento del cascarón está a la misma
distancia $R$ del centro, así que el potencial solo depende de la carga total.
Con área $2\pi R^2$ por hemisferio:

$$
V=\frac{1}{4\pi\varepsilon_0R}\left(\sigma\cdot2\pi R^2-2\sigma\cdot2\pi R^2\right)=-\frac{\sigma R}{2\varepsilon_0}
$$

Para el campo se usa el resultado del hemisferio uniforme: integrando las
contribuciones sobre el eje de simetría, un hemisferio con densidad $\sigma_0$
produce en el centro $E=\sigma_0/4\varepsilon_0$ dirigido a lo largo de su eje,
alejándose de la carga positiva. El cascarón del problema es la superposición:
el hemisferio $+\sigma$ empuja hacia el hemisferio negativo con
$\sigma/4\varepsilon_0$ y el de $-2\sigma$ atrae en la misma dirección con
$2\sigma/4\varepsilon_0$:

$$
E=\frac{\sigma}{4\varepsilon_0}+\frac{2\sigma}{4\varepsilon_0}=\frac{3\sigma}{4\varepsilon_0}
$$

apuntando del hemisferio positivo al negativo. Que el potencial y el campo se
calculen por separado y no sean uno derivada del otro es la lección: la relación
$\vec E=-\nabla V$ vale en todo punto, pero el valor central del potencial no
decide el campo —lo decide toda la distribución.

{{< /details >}}

## Problema 8

Se tiene un cono regular de longitud $L$ y ángulo del vértice $2\theta=\pi/2$.
¿Cuál debe ser la densidad superficial de carga que debe poseer este cono, para
que en el centro de su base se mantenga en equilibrio una carga puntual $q$
($q>0$) de masa $m$?

{{< details "Solución" >}}

El equilibrio exige que el campo eléctrico en el centro de la base sostenga la
carga contra la gravedad: $qE=mg$, dirigido hacia arriba. Con el vértice abajo,
eso pide $\sigma>0$: la repulsión del manto cargado empuja la carga hacia
arriba.

Tomando $L$ como la longitud de la generatriz, un anillo del manto a distancia
$s$ del vértice tiene radio $s\operatorname{sen}\theta$ y altura $s\cos\theta$;
la base está a altura $L\cos\theta$. La distancia de todo elemento del anillo al
centro de la base es la misma, y la componente vertical del campo suma
coherentemente:

$$
dE_z=\frac{1}{4\pi\varepsilon_0}\frac{\sigma\,2\pi s\operatorname{sen}\theta\,ds}{d^2}\cos\alpha,
\qquad
d^2=s^2\operatorname{sen}^2\theta+(L-s)^2\cos^2\theta
$$

Para $2\theta=\pi/2$ los senos y cosenos valen $\sqrt2/2$ y todo se simplifica a

$$
E_z=\frac{\sigma\sqrt2}{2\varepsilon_0}\int_0^L\frac{s(L-s)}{\left(s^2+(L-s)^2\right)^{3/2}}ds
$$

La integral es adimensional —el campo no depende del tamaño del cono, solo de su
forma. Con $s=Lu$ y luego $v=u-1/2$ el integrando es $(1/4-v^2)/(v^2+1/4)^{3/2}$
salvo el factor $2^{3/2}$, y la primitiva
$2v/\sqrt{v^2+1/4}-\ln\left(v+\sqrt{v^2+1/4}\right)$ evaluada da

$$
E_z=\frac{\sigma}{4\varepsilon_0}\left(2\sqrt2-\ln(3+2\sqrt2)\right)=\frac{\sigma}{4\varepsilon_0}\left(2\sqrt2-2\ln(1+\sqrt2)\right)
$$

El paréntesis vale $2(1.414-0.881)\approx1.066$. La condición de equilibrio
$qE_z=mg$ fija la densidad pedida:

$$
\boxed{\sigma=\frac{2\varepsilon_0mg}{q\left(\sqrt2-\ln(1+\sqrt2)\right)}\approx3.75\,\frac{\varepsilon_0mg}{q}}
$$

La invarianza de escala es la firma de la geometría cónica: duplicar el cono no
cambia el campo en el centro de la base, igual que el ángulo sólido no crece.

{{< /details >}}
