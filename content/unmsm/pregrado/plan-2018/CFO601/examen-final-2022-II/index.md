---
title: "Electromagnetismo I: examen final 2022-II"
layout: "exam"
exam: "Examen final"
semester: "2022-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1DX-druJ5i4LkNqYmw93OqdxcpBZUK8e8/view"
date: 2026-12-22
draft: false
math: true
---

Solo se permite el uso de calculadora y tablas de integración.

## Problema 1

Una esfera conductora de radio $R$ y carga neta $Q$ está sumergida en un medio
dieléctrico de gran extensión cuya permitividad puede expresarse en la forma

$$\varepsilon(r)=\varepsilon_0\left(1+\frac ar\right),$$

donde $r$ es la distancia desde el centro de la esfera a cualquier punto del
espacio.

1. Determine el potencial electrostático en cualquier punto del espacio.
2. Halle las cargas de polarización.

{{< details "Solución" >}}

**1.** La ley de Gauss para $\vec D$ da, fuera de la esfera,

$$
\vec D=\frac{Q}{4\pi r^2}\,\hat r,\qquad
\vec E=\frac{\vec D}{\varepsilon(r)}=\frac{Q}{4\pi\varepsilon_0\,r(r+a)}\,\hat r.
$$

Con el potencial nulo en el infinito, para $r\ge R$,

$$
V(r)=\frac{Q}{4\pi\varepsilon_0}\int_r^\infty\frac{dr'}{r'(r'+a)}
=\frac{Q}{4\pi\varepsilon_0a}\left[\ln\frac{r'}{r'+a}\right]_r^\infty
=\frac{Q}{4\pi\varepsilon_0a}\ln\left(1+\frac ar\right).
$$

Dentro del conductor el potencial es constante:

$$V(r\le R)=\frac{Q}{4\pi\varepsilon_0a}\ln\left(1+\frac aR\right).$$

Si $a\to0$ se recupera $Q/4\pi\varepsilon_0r$.

**2.** La polarización es

$$
\vec P=\vec D-\varepsilon_0\vec E
=\frac{Q}{4\pi r^2}\left(1-\frac{r}{r+a}\right)\hat r
=\frac{aQ}{4\pi r^2(r+a)}\,\hat r.
$$

La densidad volumétrica de carga de polarización es

$$
\rho_p=-\frac{1}{r^2}\frac{d}{dr}\left(r^2P\right)
=-\frac{1}{r^2}\frac{d}{dr}\left[\frac{aQ}{4\pi(r+a)}\right]
=\frac{aQ}{4\pi r^2(r+a)^2}.
$$

En $r=R$ la normal que sale del dieléctrico es $-\hat r$:

$$\sigma_p=-P(R)=-\frac{aQ}{4\pi R^2(R+a)}.$$

Las cargas totales son

$$
Q_\text{sup}=4\pi R^2\sigma_p=-\frac{aQ}{R+a},\qquad
Q_\text{vol}=\int_R^\infty\rho_p\,4\pi r^2\,dr=\frac{aQ}{R+a}.
$$

Su suma es cero, porque lejos de la esfera el medio se comporta como el vacío.

{{< /details >}}

## Problema 2

Un cilindro conductor largo de radio $a$ está orientado paralelamente a un plano
conductor infinito. El eje del cilindro está a una distancia $h$ del plano.
Demuestre que la capacidad del sistema por unidad de longitud es

$$C=\frac{2\pi\varepsilon_0}{\cosh^{-1}(h/a)}.$$

{{< details "Solución" >}}

Usamos el método de las imágenes. Ponemos el plano conductor en $x=0$ y el eje
del cilindro en $x=h$. Reemplazamos el cilindro por una línea con carga
$\lambda$ por unidad de longitud en $x=s$, y el plano por una línea imagen con
carga $-\lambda$ en $x=-s$. Si $r_1$ y $r_2$ son las distancias de un punto a la
línea y a su imagen, el potencial es

$$V=\frac{\lambda}{2\pi\varepsilon_0}\ln\frac{r_2}{r_1}.$$

En el plano $x=0$ se tiene $r_1=r_2$ y $V=0$, como se pide. Falta elegir $s$
para que el cilindro sea una equipotencial. Un punto de su superficie está en
$x=h+a\cos\phi$, $y=a\sin\phi$, y

$$
r_1^2=a^2+(h-s)^2+2a(h-s)\cos\phi,\qquad
r_2^2=a^2+(h+s)^2+2a(h+s)\cos\phi.
$$

Tomamos $s=\sqrt{h^2-a^2}$, de modo que $(h-s)(h+s)=a^2$. Entonces
$a^2+(h-s)^2=(h-s)(h+s)+(h-s)^2=2h(h-s)$ y, del mismo modo,
$a^2+(h+s)^2=2h(h+s)$. Por lo tanto

$$
\frac{r_2^2}{r_1^2}=\frac{2(h+s)(h+a\cos\phi)}{2(h-s)(h+a\cos\phi)}
=\frac{h+s}{h-s}=\frac{(h+s)^2}{a^2}.
$$

El cociente no depende de $\phi$, así que el cilindro es una equipotencial con

$$
V=\frac{\lambda}{2\pi\varepsilon_0}\ln\frac{h+\sqrt{h^2-a^2}}{a}
=\frac{\lambda}{2\pi\varepsilon_0}\cosh^{-1}\frac ha,
$$

donde usamos $\cosh^{-1}u=\ln\left(u+\sqrt{u^2-1}\right)$. Por unicidad, este es
el potencial del problema original fuera del cilindro, y la carga del cilindro
por unidad de longitud es $\lambda$. La capacidad por unidad de longitud es

$$C=\frac{\lambda}{V}=\frac{2\pi\varepsilon_0}{\cosh^{-1}(h/a)}.$$

{{< /details >}}

## Problema 3

Una esfera de radio $a$ centrada en el origen está hecha de un material óhmico
de conductividad $g$. El potencial en la superficie se mantiene en los valores
expresados en coordenadas esféricas por $\varphi=\varphi_0\cos\theta$. Encuentre
la densidad de corriente en cualquier punto del interior de la esfera.

Este problema también se tomó en 2021-II; su solución está en el
[problema 3 del examen final 2021-II](../examen-final-2021-ii/#problema-3).

## Problema 4

Dos electrodos planos semiinfinitos están dispuestos paralelamente, separados
una distancia $d$. Entre ellos existe un medio de conductividad $g$. Si la
diferencia de potencial entre los electrodos es $\varphi_0$, halle:

1. el vector densidad de corriente en cualquier punto del medio de conductividad
   $g$;
2. el valor de la densidad superficial de carga en cualquier punto de la
   armadura conectada a tierra.

Este problema también se tomó en 2021-II; su solución está en el
[problema 4 del examen final 2021-II](../examen-final-2021-ii/#problema-4).
