---
title: "Electromagnetismo I: examen final 2018-II"
layout: "exam"
exam: "Examen final"
semester: "2018-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1WGtG8kD5xF1HrZ4SH2EHlH_fSsE6kYd_/view"
date: 2026-12-22
draft: false
math: true
---

La hoja lleva el título «Segundo examen parcial».

## Problema 1

Una esfera conductora de radio $R$ y carga neta $Q$ está sumergida en un medio
dieléctrico de gran extensión cuya permitividad puede expresarse en la forma:

$$
\varepsilon(r)=\varepsilon_0\left(1+\frac ar\right)
$$

donde $r$ es la distancia desde el centro de la esfera a cualquier punto del
espacio.

- a) Determine el potencial electrostático en cualquier punto del espacio.
- b) Halle las cargas de polarización.

{{< details "Solución" >}}

**a)** La ley de Gauss para $\vec D$ solo ve la carga libre. Para $r\gt R$,

$$
\vec D=\frac{Q}{4\pi r^2}\,\hat r,\qquad \vec E=\frac{\vec D}{\varepsilon(r)}=\frac{Q}{4\pi\varepsilon_0}\,\frac{1}{r(r+a)}\,\hat r.
$$

El potencial, con cero en el infinito, es

$$
\phi(r)=\int_r^\infty E\,dr'=\frac{Q}{4\pi\varepsilon_0a}\int_r^\infty\left(\frac{1}{r'}-\frac{1}{r'+a}\right)dr'=\frac{Q}{4\pi\varepsilon_0a}\ln\left(1+\frac ar\right).
$$

Dentro del conductor, $r\le R$, el campo es nulo y el potencial es constante:

$$
\phi=\frac{Q}{4\pi\varepsilon_0a}\ln\left(1+\frac aR\right).
$$

Cuando $a\to0$ se recupera $\phi=Q/(4\pi\varepsilon_0r)$.

**b)** La polarización del medio es

$$
\vec P=\vec D-\varepsilon_0\vec E=\frac{Q}{4\pi}\left[\frac{1}{r^2}-\frac{1}{r(r+a)}\right]\hat r=\frac{Q}{4\pi}\,\frac{a}{r^2(r+a)}\,\hat r.
$$

La densidad de volumen de la carga de polarización es

$$
\rho_P=-\nabla\cdot\vec P=-\frac{1}{r^2}\frac{d}{dr}\left(r^2P\right)=\frac{Q}{4\pi}\,\frac{a}{r^2(r+a)^2}.
$$

En la superficie del medio que toca a la esfera, la normal exterior del
dieléctrico es $-\hat r$:

$$
\sigma_P=-P(R)=-\frac{Q}{4\pi}\,\frac{a}{R^2(R+a)}.
$$

**Comprobación:** la carga de la superficie es $4\pi R^2\sigma_P=-Qa/(R+a)$ y la
del volumen es

$$
\int_R^\infty4\pi r^2\rho_P\,dr=Qa\int_R^\infty\frac{dr}{(r+a)^2}=\frac{Qa}{R+a}.
$$

La suma es cero, como debe ser en un dieléctrico neutro.

{{< /details >}}

## Problema 2

Un cilindro conductor largo de radio $a$ está orientado paralelamente a un plano
conductor infinito. El eje del cilindro está a una distancia $h$ del plano.
Demuestre que la capacidad del sistema por unidad de longitud es:

$$
C=\frac{2\pi\varepsilon_0}{\cosh^{-1}\dfrac ha}
$$

{{< details "Solución" >}}

Se usa el método de las imágenes. El plano es $x=0$ y está a potencial cero. Una
línea con carga $\lambda$ por unidad de longitud en $x=d$ y su imagen $-\lambda$
en $x=-d$ producen

$$
\phi=\frac{\lambda}{2\pi\varepsilon_0}\ln\frac{r_2}{r_1},
$$

donde $r_1$ es la distancia a la línea $\lambda$ y $r_2$ la distancia a su
imagen. En el plano $r_1=r_2$ y $\phi=0$.

**El cilindro es una equipotencial.** Las superficies $r_2/r_1=m$, con $m\gt1$,
cumplen

$$
(x+d)^2+y^2=m^2\left[(x-d)^2+y^2\right]\quad\Rightarrow\quad x^2+y^2-2d\,\frac{m^2+1}{m^2-1}\,x+d^2=0.
$$

Son cilindros con centro en $x=h$ y radio $a$, donde

$$
h=d\,\frac{m^2+1}{m^2-1},\qquad a^2=h^2-d^2=\left(\frac{2dm}{m^2-1}\right)^2.
$$

Al dividir se elimina $d$:

$$
\frac ha=\frac{m^2+1}{2m}=\frac12\left(m+\frac1m\right)=\cosh(\ln m).
$$

Se escoge $d=\sqrt{h^2-a^2}$ para que una de esas superficies sea el cilindro
dado. Por unicidad, el potencial fuera del cilindro es el de las dos líneas.

**Capacidad.** La diferencia de potencial entre el cilindro y el plano es

$$
\Delta\phi=\frac{\lambda}{2\pi\varepsilon_0}\ln m=\frac{\lambda}{2\pi\varepsilon_0}\cosh^{-1}\frac ha.
$$

La carga del cilindro por unidad de longitud es $\lambda$, así que

$$
C=\frac{\lambda}{\Delta\phi}=\frac{2\pi\varepsilon_0}{\cosh^{-1}(h/a)}.
$$

{{< /details >}}

## Problema 3

Una esfera de radio $a$ centrada en el origen está hecha de un material óhmico
de conductividad $g$. El potencial en la superficie es mantenido a los valores
expresados en coordenadas esféricas por $\phi=\phi_0\cos\theta$. Encontrar la
densidad de corriente en cualquier punto en el interior de la esfera.

{{< details "Solución" >}}

En régimen estacionario $\nabla\cdot\vec J=0$. Como $\vec J=g\vec
E=-g\nabla\phi$ y $g$ es uniforme, el potencial cumple $\nabla^2\phi=0$ dentro
de la esfera.

La solución finita en el origen es $\phi=\sum A_lr^lP_l(\cos\theta)$. En $r=a$
debe valer $\phi_0\cos\theta=\phi_0P_1$, así que solo queda $l=1$:

$$
\phi=\phi_0\,\frac ra\cos\theta=\frac{\phi_0}{a}\,z.
$$

La densidad de corriente es uniforme:

$$
\vec J=-g\nabla\phi=-\frac{g\phi_0}{a}\,\hat z=-\frac{g\phi_0}{a}\left(\cos\theta\,\hat r-\operatorname{sen}\theta\,\hat\theta\right).
$$

La corriente entra por el hemisferio superior, que está a mayor potencial, y
sale por el inferior.

{{< /details >}}

## Problema 4

Dos electrodos planos semiinfinitos están dispuestos como se muestra en la
figura. Entre ellos existe un medio de conductividad $g$. Si la diferencia de
potencial entre los electrodos es $\phi_0$, hallar:

- a) el vector densidad de corriente en cualquier punto del medio de
  conductividad $g$;
- b) el valor de la densidad superficial de carga en cualquier punto de la
  armadura conectada a tierra.

{{< svg src="electrodos.typ" alt="Un electrodo vertical a potencial phi cero y un electrodo horizontal conectado a tierra forman un ángulo recto. El medio, de permitividad épsilon y conductividad g, llena el espacio entre ellos" >}}

{{< details "Solución" >}}

Se ponen los electrodos en los ejes: el horizontal en $\theta=0$, con potencial
$0$, y el vertical en $\theta=\pi/2$, con potencial $\phi_0$. Una pequeña
separación en la esquina los aísla.

**a)** En régimen estacionario $\nabla^2\phi=0$. Las condiciones de contorno no
dependen de $r$, así que se busca una solución que solo dependa de $\theta$:

$$
\frac{1}{r^2}\frac{d^2\phi}{d\theta^2}=0\quad\Rightarrow\quad\phi=\frac{2\phi_0}{\pi}\,\theta.
$$

El campo es $\vec E=-\nabla\phi=-\dfrac{2\phi_0}{\pi r}\,\hat\theta$, y la
densidad de corriente

$$
\vec J=g\vec E=-\frac{2g\phi_0}{\pi r}\,\hat\theta=\frac{2g\phi_0}{\pi}\,\frac{y\,\hat x-x\,\hat y}{x^2+y^2}.
$$

Las líneas de corriente son arcos de circunferencia que van del electrodo
vertical al horizontal.

**b)** En la armadura conectada a tierra, $\theta=0$, la normal que apunta al
medio es $\hat y=\hat\theta$. Si $\varepsilon$ es la permitividad del medio,

$$
\sigma=\varepsilon\,\vec E\cdot\hat y=-\frac{2\varepsilon\phi_0}{\pi x},
$$

donde $x$ es la distancia a la esquina. La carga es negativa si $\phi_0\gt0$ y
es mayor cerca de la esquina.

{{< /details >}}
