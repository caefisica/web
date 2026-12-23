---
title: "Mecánica Clásica II: práctica dirigida 3, 2020-I"
layout: "exam"
exam: "Práctica dirigida 3"
semester: "2020-I"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1IimFMVxH1Gdtae1oZw9oDDyplZ47IucW/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Hallar las extremales de la funcional

$$
J=\int_{x_1}^{x_2}\left(y'^2+y^2+2ye^x\right)dx
$$

{{< details "Solución" >}}

Sustituimos $f=y'^2+y^2+2ye^x$ en la ecuación de Euler:

$$
\frac{\partial f}{\partial y}-\frac{d}{dx}\left(\frac{\partial f}{\partial y'}\right)=2y+2e^x-2y''=0\quad\Rightarrow\quad y''-y=e^x
$$

La solución homogénea es $c_1e^x+c_2e^{-x}$. Como $e^x$ ya está en ella, la
solución particular es de la forma $Axe^x$, con $A=\frac12$. La familia de
extremales es

$$
y=c_1e^x+c_2e^{-x}+\frac12xe^x
$$

{{< /details >}}

## Problema 2

Hallar la extremal de la funcional

$$
J=\int_1^2\frac{y'^2}{4x}\,dx
$$

que satisfaga las condiciones de frontera $y(1)=5$ y $y(2)=11$. La extremal
encontrada, ¿maximiza o minimiza a $J$?

{{< details "Solución" >}}

Con $f=y'^2/4x$, que no depende de $y$, la ecuación de Euler da

$$
\frac{d}{dx}\left(\frac{y'}{2x}\right)=0\quad\Rightarrow\quad y'=c_1x\quad\Rightarrow\quad y=\frac{c_1}2x^2+c_2
$$

Las condiciones de frontera dan $c_1=4$ y $c_2=3$. La extremal es

$$
y_e=2x^2+3
$$

Para saber si es un máximo o un mínimo, le sumamos una variación $\eta(x)$ con
$\eta(1)=\eta(2)=0$. Como $y_e'=4x$,

$$
J(y_e+\eta)-J(y_e)=\frac14\int_1^2\frac{(4x+\eta')^2-16x^2}x\,dx
$$

$$
=2\Big[\eta\Big]_1^2+\frac14\int_1^2\frac{\eta'^2}x\,dx=\frac14\int_1^2\frac{\eta'^2}x\,dx\ge0
$$

La extremal **minimiza** a $J$. El valor mínimo es

$$
J(y_e)=\int_1^2\frac{16x^2}{4x}\,dx=6
$$

{{< /details >}}

## Problema 3

**Distancia más corta entre dos puntos de un plano.** Hallar la curva más corta
que une los puntos $(x_1,y_1)$ y $(x_2,y_2)$ de un plano.

{{< details "Solución" >}}

El elemento de arco es $ds=\sqrt{dx^2+dy^2}$, así que la longitud es la
funcional

$$
J=\int_{x_1}^{x_2}\sqrt{1+y'^2}\,dx
$$

El camino más corto hace mínima a $J$. Con $f=\sqrt{1+y'^2}$, que no depende de
$y$, la ecuación de Euler da

$$
\frac{d}{dx}\left(\frac{y'}{\sqrt{1+y'^2}}\right)=0\quad\Rightarrow\quad\frac{y'}{\sqrt{1+y'^2}}=c_1
$$

Al despejar, $y'$ es una constante que llamamos $m$:

$$
y'^2=\frac{c_1^2}{1-c_1^2}=m^2\quad\Rightarrow\quad y=mx+b
$$

La curva es una **recta**.

{{< /details >}}

## Problema 4

**Superficie de revolución mínima.** Una curva que pasa por los puntos
$(x_1,y_1)$ y $(x_2,y_2)$ describe una superficie de revolución al girar
alrededor del eje $y$. El problema consiste en encontrar la curva para la cual
es mínima el área de la superficie engendrada.

{{< svg src="revolucion.typ" alt="Superficie en forma de copa que se obtiene al girar alrededor del eje y la curva que va de (x₁, y₁) a (x₂, y₂); una franja de radio x y ancho ds está resaltada" >}}

{{< details "Solución" >}}

El área de una franja de radio $x$ es $2\pi x\,ds$, con $ds=\sqrt{1+y'^2}\,dx$.
El área total es

$$
A=2\pi\int_{x_1}^{x_2}x\sqrt{1+y'^2}\,dx
$$

Con $f=x\sqrt{1+y'^2}$, que no depende de $y$, la ecuación de Euler da

$$
\frac{d}{dx}\left(\frac{xy'}{\sqrt{1+y'^2}}\right)=0\quad\Rightarrow\quad\frac{xy'}{\sqrt{1+y'^2}}=a
$$

De aquí se despeja $y'$ y se integra:

$$
\frac{dy}{dx}=\frac a{\sqrt{x^2-a^2}}\quad\Rightarrow\quad y=a\,\operatorname{arccosh}\frac xa+b
$$

$$
x=a\cosh\frac{y-b}a
$$

La curva es una **catenaria**. Las constantes $a$ y $b$ salen de los dos puntos
dados.

{{< /details >}}

## Problema 5

Hallar las geodésicas del cilindro de radio $R$.

{{< svg src="cilindro.typ" alt="Cilindro de radio R con eje en z y una curva sobre su superficie que une dos puntos" >}}

{{< details "Solución" >}}

El cilindro es $x^2+y^2=R^2$. El elemento de línea $ds^2=dx^2+dy^2+dz^2$ da la
longitud

$$
s=\int_{x_1}^{x_2}\sqrt{1+y'^2+z'^2}\,dx
$$

Sobre el cilindro $y=\pm\sqrt{R^2-x^2}$, y entonces

$$
y'^2=\frac{x^2}{R^2-x^2}\quad\Rightarrow\quad f=\left(\frac{R^2}{R^2-x^2}+z'^2\right)^{1/2}
$$

Como $f$ no depende de $z$, la ecuación de Euler da

$$
\frac{z'}{\left(\dfrac{R^2}{R^2-x^2}+z'^2\right)^{1/2}}=c_1
$$

$$
z'=\pm\frac{c_2R}{\sqrt{R^2-x^2}},\qquad c_2=\frac{c_1}{\sqrt{1-c_1^2}}
$$

Al integrar:

$$
z=\pm c_2R\,\arctan\left(\frac x{\sqrt{R^2-x^2}}\right)+c_3
$$

El arco tangente es el ángulo $\varphi$ medido alrededor del eje, así que $z=\pm
c_2R\,\varphi+c_3$: la curva es una **hélice**.

Los casos límite son la circunferencia horizontal ($c_2=0$) y la recta vertical
($c_1=1$).

{{< svg src="helice.typ" alt="Hélice que sube alrededor de un cilindro vertical" >}}

{{< /details >}}
