---
title: "Física Matemática II: examen parcial 2022-I"
layout: "exam"
exam: "Examen parcial"
semester: "2022-I"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/12vIBTp4kKfHXdISRCVE5X0YnfSuE7Vkl/view"
date: 2026-12-22
draft: false
math: true
---

Los puntos de cada problema van entre paréntesis.

## Problema 1

(2 ptos.) La placa interna de un condensador cilíndrico de radio $R_2$ tiene un
potencial $\varphi_0$. La placa externa de radio $R_1$ se encuentra puesta a
tierra. Entre las placas del condensador se encuentra una carga distribuida
homogéneamente con densidad de carga $\rho$. Halle la distribución del potencial
$\varphi$ entre las placas del condensador.

{{< details "Solución" >}}

Por simetría $\varphi$ depende solo de $r$. La ecuación de Poisson en
coordenadas cilíndricas es

$$
\frac1r\frac{d}{dr}\left(r\frac{d\varphi}{dr}\right) = -\frac{\rho}{\epsilon_0} \quad\Rightarrow\quad \varphi = -\frac{\rho r^2}{4\epsilon_0}+A\ln r+B
$$

Las condiciones son $\varphi(R_1)=0$ y $\varphi(R_2)=\varphi_0$. La primera se
cumple al escribir

$$
\varphi = \frac{\rho}{4\epsilon_0}(R_1^2-r^2)+A\ln\frac{r}{R_1}
$$

y la segunda fija $A$:

$$
\varphi(r) = \frac{\rho}{4\epsilon_0}(R_1^2-r^2)+\left[\varphi_0-\frac{\rho}{4\epsilon_0}(R_1^2-R_2^2)\right]\frac{\ln(r/R_1)}{\ln(R_2/R_1)}
$$

Con $\rho=0$ queda el potencial logarítmico del condensador vacío.

{{< /details >}}

## Problema 2

(2 ptos.) La ecuación de equilibrio de los líquidos tiene la forma

$$
\varrho\,\mathbf f = \nabla p
$$

donde $\mathbf f$ es la intensidad de las fuerzas volumétricas (en el campo
gravitacional de la Tierra $\mathbf f=\mathbf g$).

Demostrar que el equilibrio de los líquidos se puede dar solo en aquellos campos
donde las líneas de fuerza (líneas vectoriales del campo $\mathbf f$) son
ortogonales a las líneas vectoriales del campo $\operatorname{rot}\mathbf f$.

{{< details "Solución" >}}

El rotacional de un gradiente es cero. Al aplicarlo a la ecuación de equilibrio:

$$
\operatorname{rot}(\varrho\,\mathbf f) = \nabla\varrho\times\mathbf f+\varrho\operatorname{rot}\mathbf f = 0
$$

Se multiplica escalarmente por $\mathbf f$. El vector
$\nabla\varrho\times\mathbf f$ es perpendicular a $\mathbf f$, así que el primer
término desaparece:

$$
\varrho\,\mathbf f\cdot\operatorname{rot}\mathbf f = 0
$$

La densidad no es cero, por lo que $\mathbf f\cdot\operatorname{rot}\mathbf
f=0$. En cada punto las dos direcciones son perpendiculares, o bien el campo
$\mathbf f$ es irrotacional, como el gravitatorio.

{{< /details >}}

## Problema 3

(2 ptos.) Calcule la fuerza con la que el cilindro homogéneo $V$ ($x^2+y^2\le
a^2$, $0\le z\le H$) atrae a un punto de masa unitaria cuyas coordenadas son
$(0,0,z)$. La densidad de los puntos del cilindro $\Gamma_0$ es constante.

{{< details "Solución" >}}

Por simetría la fuerza va a lo largo del eje. Se corta el cilindro en discos de
espesor $dz'$. Con $s=z'-z$, un disco atrae al punto con

$$
dF_z = 2\pi G\Gamma_0\left[\frac{s}{|s|}-\frac{s}{\sqrt{s^2+a^2}}\right]ds
$$

Una primitiva del corchete es $|s|-\sqrt{s^2+a^2}$. Se integra de $s=-z$ a
$s=H-z$:

$$
F_z = 2\pi G\Gamma_0\left[|H-z|-|z|+\sqrt{z^2+a^2}-\sqrt{(H-z)^2+a^2}\right]
$$

Aquí $G$ es la constante de gravitación. En el centro, $z=H/2$, la fuerza es
cero. Para un punto por encima del cilindro, $z>H$, los dos primeros términos
suman $-H$ y la fuerza apunta hacia abajo.

{{< /details >}}

## Problema 4

(1 pto.) ¿Son regiones los lugares geométricos de los puntos determinados por:

a) $|z^2-1|\le1$,

b) $\cos\varphi<r<2\cos\varphi$; $-\pi\le\varphi<\pi$ ($r$ y $\varphi$ son
coordenadas polares)?

{{< details "Solución" >}}

Una región es un conjunto abierto y conexo.

a) No. La frontera $|z^2-1|=1$ es la lemniscata $r^2=2\cos2\varphi$, con forma
de ocho. El conjunto incluye su frontera, así que no es abierto. Su interior
tampoco es conexo: son dos lóbulos que solo se tocan en $z=0$.

b) Sí. Se necesita $\cos\varphi>0$. Las curvas $r=\cos\varphi$ y
$r=2\cos\varphi$ son circunferencias de radios $\frac12$ y $1$, tangentes en el
origen. El conjunto es el espacio entre ellas, sin los bordes: es abierto y
cualquier par de sus puntos se une por una curva interior.

{{< /details >}}

## Problema 5

(1 pto.) Halle el límite de la sucesión

$$
z_n = \sum_{k=0}^n\frac{i^k}{2^k}
$$

{{< details "Solución" >}}

Es una suma geométrica de razón $i/2$, con $|i/2|<1$:

$$
\lim_{n\to\infty}z_n = \frac{1}{1-i/2} = \frac{2}{2-i} = \frac{4+2i}{5}
$$

{{< /details >}}

## Problema 6

(1 pto.) ¿Qué curvas describen las funciones complejas de variable real:

a) $z = \alpha e^{it}+\beta e^{-it}$ ($\alpha$ y $\beta$ son reales),

b) $z = e^{at}$ ($a$ es complejo)?

{{< details "Solución" >}}

a) Se separan las partes: $x = (\alpha+\beta)\cos t$, $y =
(\alpha-\beta)\operatorname{sen} t$. Es la elipse

$$
\frac{x^2}{(\alpha+\beta)^2}+\frac{y^2}{(\alpha-\beta)^2} = 1
$$

Si $\alpha=0$ o $\beta=0$ es una circunferencia. Si $\alpha=\beta$ es un
segmento del eje real, y si $\alpha=-\beta$ es un segmento del eje imaginario.

b) Con $a=p+iq$ queda $r=e^{pt}$ y $\varphi=qt$. Al eliminar $t$, $r =
e^{p\varphi/q}$: una espiral logarítmica. Si $p=0$ es la circunferencia de
radio 1. Si $q=0$ y $p\ne0$ es el semieje real positivo. Si $a=0$ es el punto
$z=1$.

{{< /details >}}

## Problema 7

(2 ptos.) Una transformación realizada por el par de funciones reales:

$$
\begin{aligned} u &= \alpha_1x+\beta_1y+\gamma_1,\\ v &= \alpha_2x+\beta_2y+\gamma_2 \end{aligned}
$$

($\alpha_1\beta_2-\alpha_2\beta_1\ne0$) se denomina afín. Demostrar que:

a) una transformación afín convierte un cuadrado del plano $z=x+iy$ en un
paralelogramo del plano $\omega=u+iv$;

b) si la imagen de por lo menos un cuadrado es de nuevo un cuadrado, entonces
$u+iv$ es una función lineal de la variable $z=x+iy$.

**Nota:** la parte b) necesita que la transformación conserve la orientación,
$\alpha_1\beta_2-\alpha_2\beta_1>0$. La reflexión $u=x$, $v=-y$ lleva cuadrados
a cuadrados y no es lineal en $z$, sino en $\bar z$.

{{< details "Solución" >}}

Con $x=(z+\bar z)/2$ e $y=(z-\bar z)/(2i)$, la transformación se escribe

$$
\omega = Az+B\bar z+c
$$

con $A$, $B$ y $c$ complejos. El determinante es $|A|^2-|B|^2$. La parte lineal
es $L(h) = Ah+B\bar h$.

a) Un cuadrado tiene vértices $z_0$, $z_0+h$, $z_0+h+ih$ y $z_0+ih$. Sus
imágenes son

$$
\omega_0,\quad \omega_0+L(h),\quad \omega_0+L(h)+L(ih),\quad \omega_0+L(ih)
$$

Los lados opuestos son iguales y paralelos. Como el determinante no es cero,
$L(h)$ y $L(ih)$ no son paralelos entre sí, y la figura es un paralelogramo.

b) Si la imagen es un cuadrado, sus lados son perpendiculares y de igual
longitud: $L(ih) = \pm iL(h)$. Como $L(ih) = i(Ah-B\bar h)$, hay dos casos:

- Signo $+$: $Ah-B\bar h = Ah+B\bar h$, de donde $B=0$ y $\omega = Az+c$, lineal
  en $z$.
- Signo $-$: $A=0$ y $\omega = B\bar z+c$. Aquí el determinante es negativo y la
  orientación se invierte.

Con la orientación conservada solo queda el primer caso.

{{< /details >}}

## Problema 8

(4 ptos.) Calcule las siguientes integrales:

a) $\displaystyle\int_{(0,1)}^{(2,3)}(z+\text{Im}\,z)\,dz$, por la recta que une
los puntos.

b) $\displaystyle\int_0^{1+i}(1-2\bar z)\,dz$, por la parábola $y=x^2$.

c) $\displaystyle\int_{(0,0)}^{(1,1)}\text{Re}\,z\bar z\,dz$, por el cuarto de
circunferencia $x=\cos t$, $y-1=\operatorname{sen} t$.

d) $\displaystyle\int_L\frac{dz}{z^3+2iz+3z}$ donde $L$ es la elipse
$16x^2+y^2=16$.

{{< details "Solución" >}}

a) La parte $\int z\,dz$ no depende del camino: $\frac12[(2+3i)^2-i^2] = -2+6i$.
Para la otra se usa $z=2t+i(1+2t)$, con $t$ de 0 a 1:

$$
\int_0^1(1+2t)(2+2i)\,dt = 4+4i
$$

La suma es $2+10i$.

b) Con $z=x+ix^2$ y $dz=(1+2ix)\,dx$:

$$
\int_0^1\left[(1-2x-4x^3)+i(2x-2x^2)\right]dx = -1+\frac i3
$$

c) El arco va de $t=-\pi/2$ a $t=0$, y $dz=(-\operatorname{sen} t+i\cos t)\,dt$.
Si se lee $\text{Re}(z\bar z)=|z|^2 = 2+2\operatorname{sen} t$:

$$
\int_{-\pi/2}^0(2+2\operatorname{sen} t)(-\operatorname{sen} t+i\cos t)\,dt = 2-\frac\pi2+i
$$

La notación también admite la lectura $(\text{Re}\,z)\,\bar z$. En ese caso el
resultado es $\dfrac\pi4+\dfrac i2$.

d) El denominador es $z(z^2+3+2i)$. Sus raíces son $0$ y $\pm\sqrt{-3-2i}
\approx \pm(0{,}55-1{,}82i)$. La elipse tiene semiejes 1 y 4, y las tres raíces
están dentro. No hay más polos, así que el camino se puede agrandar hasta un
círculo de radio $R\to\infty$. Allí el integrando decrece como $1/R^3$, y la
integral vale 0.

{{< /details >}}
