---
title: "Física Matemática II: examen parcial 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
original: "https://drive.google.com/file/d/1yeUklrnc3R5as_Av94uvJuo6M_SlSG3_/view"
date: 2026-12-22
draft: false
math: true
---

Tiempo: 2 horas.

## Problema 1

Un vector $\vec V$ se llama irrotacional si $\nabla\times\vec V=\vec0$.
Encuentre los valores de las constantes $a$, $b$ y $c$ (respectivamente), de
modo que:

$$
\vec V = (-4x-3y+az)\,\hat\imath+(bx+3y+5z)\,\hat\jmath+(4x+cy+3z)\,\hat k
$$

sea irrotacional.

{{< details "Solución" >}}

El rotacional es

$$
\nabla\times\vec V = (c-5)\,\hat\imath+(a-4)\,\hat\jmath+(b+3)\,\hat k
$$

Se anula con $a=4$, $b=-3$ y $c=5$.

{{< /details >}}

## Problema 2

Determine el ángulo $\theta$ que forman los gradientes de las funciones
escalares $f(x,y,z)=\sqrt{x^2+y^2}$ y $g(x,y,z)=x+y+2\sqrt{xy}$ en el punto
$P=(1,1)$.

{{< details "Solución" >}}

Los gradientes son

$$
\nabla f = \frac{(x,y)}{\sqrt{x^2+y^2}}, \qquad \nabla g = \left(1+\sqrt{\frac yx},\ 1+\sqrt{\frac xy}\right)
$$

En $P$ valen $\nabla f = (1,1)/\sqrt2$ y $\nabla g = (2,2)$. Son paralelos y del
mismo sentido, así que $\theta=0$.

{{< /details >}}

## Problema 3

Si un campo vectorial $\vec A$ está representado gráficamente por:

{{< img src="campo.png" alt="Campo de flechas paralelas, del mismo sentido, de igual longitud y separadas por igual" >}}

hallar $\nabla\times\vec A$.

{{< details "Solución" >}}

Las flechas tienen la misma dirección y el mismo tamaño en todo punto. El campo
es constante, todas sus derivadas son cero y

$$
\nabla\times\vec A = \vec0
$$

{{< /details >}}

## Problema 4

Hallar en el punto $P=(1,1,1)$ la dirección de la máxima variación del campo
escalar $f(x,y,z)=xy+yz+zx$.

{{< details "Solución" >}}

La dirección de máxima variación es la del gradiente:

$$
\nabla f = (y+z,\ x+z,\ x+y) \quad\Rightarrow\quad \nabla f(P) = (2,2,2)
$$

La dirección unitaria es $\hat u = \dfrac{1}{\sqrt3}(1,1,1)$, y en ella $f$
crece a razón de $|\nabla f| = 2\sqrt3$.

{{< /details >}}

## Problema 5

Si el flujo de cierto campo vectorial $\vec A$ que pasa a través de un
paraboloide de revolución está representado gráficamente por:

{{< img src="paraboloide.png" alt="Paraboloide de revolución atravesado de lado a lado por flechas horizontales paralelas e iguales" >}}

hallar $\nabla\cdot\vec A$.

{{< details "Solución" >}}

Las líneas de campo entran por un lado y salen por el otro, paralelas y con la
misma intensidad. Lo que entra es igual a lo que sale, y dentro no hay fuentes
ni sumideros. El campo es constante y

$$
\nabla\cdot\vec A = 0
$$

{{< /details >}}

## Problema 6

Dada la siguiente integral:

$$
\iiint_Vz\,dx\,dy\,dz
$$

A. Determine los límites de integración para las coordenadas cartesianas $x$,
$y$, $z$.

B. Calcular el valor de la integral usando coordenadas cartesianas donde la
región $V$ es la parte común a las superficies

$$
x^2+y^2+z^2\le1 \quad\text{y}\quad x^2+y^2+(z-1)^2\le1
$$

{{< details "Solución" >}}

A. Las dos esferas se cortan donde $z^2=(z-1)^2$, es decir, en $z=\frac12$,
sobre el círculo $x^2+y^2=\frac34$. La esfera de arriba da el piso de la región
y la de abajo da el techo:

$$
\begin{aligned} -\frac{\sqrt3}{2}\le{}&x\le\frac{\sqrt3}{2}\\ -\sqrt{\tfrac34-x^2}\le{}&y\le\sqrt{\tfrac34-x^2}\\ 1-\sqrt{1-x^2-y^2}\le{}&z\le\sqrt{1-x^2-y^2} \end{aligned}
$$

B. Primero se integra en $z$:

$$
\int z\,dz = \frac12\left[(1-x^2-y^2)-\left(1-\sqrt{1-x^2-y^2}\right)^2\right] = \sqrt{1-x^2-y^2}-\frac12
$$

La integral que queda en $x$ e $y$ es sobre un círculo, y se hace más rápido con
$r^2=x^2+y^2$:

$$
I = 2\pi\int_0^{\sqrt3/2}\left(\sqrt{1-r^2}-\frac12\right)r\,dr = 2\pi\left(\frac{7}{24}-\frac{3}{16}\right) = \frac{5\pi}{24}
$$

{{< /details >}}

## Problema 7

El valor de la integral:

$$
\oint_C\frac{z}{z+i}\,dz
$$

donde la curva $C$ está dada por

{{< img src="contorno.png" alt="Contorno poligonal antihorario en el plano complejo, con vértices en −2, −2−2i, −2i, 3, 1 e i" >}}

es $2\pi$.

Si se aplica el principio de deformación de contorno y se elige un contorno
circunferencial de radio $a$ se obtiene el valor de la integral $2\pi$.
Determine el máximo valor que puede tomar $a$ para que pueda seguir aplicándose
el principio de deformación de contornos y obtener el valor de $2\pi$.

{{< details "Solución" >}}

La única singularidad es $z=-i$, que está dentro de $C$. Su residuo es $-i$, y
$2\pi i(-i) = 2\pi$.

El principio permite cambiar $C$ por otro contorno mientras no se cruce una
singularidad. Fuera de $z=-i$ la función es analítica en todo el plano, así que
cualquier circunferencia que encierre ese punto da $2\pi$, por grande que sea.
En sentido estricto, $a$ no tiene un valor máximo.

Hay un máximo si se pide que la circunferencia, centrada en $-i$, quede dentro
de $C$. Entonces $a$ es la distancia de $-i$ al lado más cercano. Ese lado es el
que va de $-2i$ a $3$, sobre la recta $2x-3y-6=0$:

$$
a = \frac{|2(0)-3(-1)-6|}{\sqrt{13}} = \frac{3}{\sqrt{13}} \approx 0{,}83
$$

{{< /details >}}
