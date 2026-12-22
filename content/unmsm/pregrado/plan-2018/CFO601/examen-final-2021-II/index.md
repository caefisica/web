---
title: "Electromagnetismo I: examen final 2021-II"
layout: "exam"
exam: "Examen final"
semester: "2021-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1tfSRaTYHE92-F5pMkFC3dW3XnMbEfeuE/view"
date: 2026-12-22
draft: false
math: true
---

Solo se permite el uso de calculadora y tablas de integración.

## Problema 1

Una esfera conductora de radio $R$ y carga neta $Q$ está sumergida en un medio
dieléctrico de gran extensión cuya permitividad puede expresarse en la forma

$$\varepsilon(r)=\varepsilon_0(1+ar),$$

donde $r$ es la distancia desde el centro de la esfera a cualquier punto del
espacio.

1. Determine el potencial electrostático en cualquier punto del espacio.
2. Halle las cargas de polarización.

{{< details "Solución" >}}

**1.** La simetría es esférica, así que la ley de Gauss para $\vec D$ da, fuera
de la esfera,

$$
\vec D=\frac{Q}{4\pi r^2}\,\hat r,\qquad
\vec E=\frac{\vec D}{\varepsilon(r)}=\frac{Q}{4\pi\varepsilon_0 r^2(1+ar)}\,\hat r.
$$

Con el potencial nulo en el infinito,

$$V(r)=\frac{Q}{4\pi\varepsilon_0}\int_r^\infty\frac{dr'}{r'^2(1+ar')}.$$

Separamos en fracciones parciales:

$$\frac{1}{r^2(1+ar)}=\frac{1}{r^2}-\frac{a}{r}+\frac{a^2}{1+ar}.$$

Al integrar, para $r\ge R$,

$$V(r)=\frac{Q}{4\pi\varepsilon_0}\left[\frac1r-a\ln\left(1+\frac{1}{ar}\right)\right].$$

Dentro del conductor el campo es nulo y el potencial es el de la superficie:

$$V(r\le R)=\frac{Q}{4\pi\varepsilon_0}\left[\frac1R-a\ln\left(1+\frac{1}{aR}\right)\right].$$

Si $a\to0$ se recupera el potencial en el vacío, $Q/4\pi\varepsilon_0 r$.

**2.** La polarización es

$$
\vec P=\vec D-\varepsilon_0\vec E
=\frac{Q}{4\pi r^2}\left(1-\frac{1}{1+ar}\right)\hat r
=\frac{aQ}{4\pi r(1+ar)}\,\hat r.
$$

La densidad volumétrica de carga de polarización es

$$
\rho_p=-\nabla\cdot\vec P=-\frac{1}{r^2}\frac{d}{dr}\left(r^2P\right)
=-\frac{1}{r^2}\frac{d}{dr}\left[\frac{aQr}{4\pi(1+ar)}\right]
=-\frac{aQ}{4\pi r^2(1+ar)^2}.
$$

En la superficie $r=R$ la normal que sale del dieléctrico es $-\hat r$, de modo
que

$$\sigma_p=\vec P\cdot(-\hat r)=-\frac{aQ}{4\pi R(1+aR)}.$$

Las cargas totales son

$$
Q_\text{sup}=4\pi R^2\sigma_p=-\frac{aRQ}{1+aR},\qquad
Q_\text{vol}=\int_R^\infty\rho_p\,4\pi r^2\,dr=-\frac{Q}{1+aR}.
$$

Su suma es $-Q$. La permitividad crece sin límite al alejarse, y por eso el
medio apantalla por completo la carga de la esfera.

{{< /details >}}

## Problema 2

Un condensador de placas paralelas conductoras tiene sus dos placas
perpendiculares a la dirección del eje $z$. Una de las placas, localizada en
$z=0$, tiene un potencial $V=0$; la otra placa, localizada en $z=d$, tiene un
potencial $V=V_0$, donde $V_0$ es una constante. El espacio entre las placas
está lleno de un dieléctrico de permitividad $\varepsilon$, y la densidad de
carga libre está dada por $\rho(z)=\rho_0e^{-\alpha z}$, donde $\rho_0$ y
$\alpha$ son constantes.

1. Demuestre que el potencial entre las placas está dado
   por $$V(z)=A+Bz-\frac{\rho_0}{\varepsilon\alpha^2}e^{-\alpha z},$$ donde $A$
   y $B$ son constantes.
2. Determine las constantes $A$ y $B$.
3. Determine el vector campo eléctrico entre las placas.

{{< details "Solución" >}}

**1.** Si se desprecian los efectos de borde, el potencial solo depende de $z$ y
la ecuación de Poisson queda

$$\frac{d^2V}{dz^2}=-\frac{\rho_0}{\varepsilon}e^{-\alpha z}.$$

Integramos una vez,

$$\frac{dV}{dz}=B+\frac{\rho_0}{\varepsilon\alpha}e^{-\alpha z},$$

y otra vez,

$$V(z)=A+Bz-\frac{\rho_0}{\varepsilon\alpha^2}e^{-\alpha z}.$$

**2.** De $V(0)=0$ se obtiene

$$A=\frac{\rho_0}{\varepsilon\alpha^2}.$$

De $V(d)=V_0$ se obtiene

$$B=\frac1d\left[V_0-\frac{\rho_0}{\varepsilon\alpha^2}\left(1-e^{-\alpha d}\right)\right].$$

**3.** El campo es $\vec E=-\dfrac{dV}{dz}\,\hat z$:

$$
\vec E=\left[-\frac{V_0}{d}
+\frac{\rho_0}{\varepsilon\alpha^2d}\left(1-e^{-\alpha d}\right)
-\frac{\rho_0}{\varepsilon\alpha}e^{-\alpha z}\right]\hat z.
$$

Sin carga libre ($\rho_0=0$) queda el campo uniforme $-V_0/d$ del condensador
ordinario.

{{< /details >}}

## Problema 3

Una esfera de radio $a$ centrada en el origen está hecha de un material óhmico
de conductividad $g$. El potencial en la superficie se mantiene en los valores
expresados en coordenadas esféricas por $\varphi=\varphi_0\cos\theta$. Encuentre
la densidad de corriente en cualquier punto del interior de la esfera.

{{< details "Solución" >}}

En régimen estacionario $\nabla\cdot\vec J=0$. Como $\vec J=g\vec
E=-g\nabla\varphi$ y $g$ es constante, el potencial cumple la ecuación de
Laplace dentro de la esfera:

$$\nabla^2\varphi=0.$$

La solución con simetría axial que es finita en el origen es

$$\varphi(r,\theta)=\sum_{l=0}^{\infty}A_l r^lP_l(\cos\theta).$$

En $r=a$ el potencial es $\varphi_0P_1(\cos\theta)$, así que solo sobrevive
$l=1$, con $A_1=\varphi_0/a$:

$$\varphi(r,\theta)=\varphi_0\,\frac{r}{a}\cos\theta=\frac{\varphi_0}{a}\,z.$$

La densidad de corriente es

$$\vec J=-g\nabla\varphi=-\frac{g\varphi_0}{a}\,\hat z.$$

Es uniforme. En coordenadas esféricas, $\vec
J=-\dfrac{g\varphi_0}{a}\left(\cos\theta\,\hat r-\sin\theta\,\hat\theta\right)$.

{{< /details >}}

## Problema 4

Dos electrodos planos semiinfinitos están dispuestos paralelamente, separados
una distancia $d$. Entre ellos existe un medio de conductividad $g$. Si la
diferencia de potencial entre los electrodos es $\varphi_0$, halle:

1. el vector densidad de corriente en cualquier punto del medio de conductividad
   $g$;
2. el valor de la densidad superficial de carga en cualquier punto de la
   armadura conectada a tierra.

{{< details "Solución" >}}

Tomamos la armadura conectada a tierra en $z=0$, con $\varphi=0$, y la otra en
$z=d$, con $\varphi=\varphi_0$. Consideramos puntos alejados del borde de los
electrodos, donde el potencial solo depende de $z$.

**1.** En régimen estacionario $\nabla^2\varphi=0$, es decir,
$\dfrac{d^2\varphi}{dz^2}=0$. Con las condiciones en las armaduras,

$$\varphi(z)=\varphi_0\frac zd,\qquad \vec E=-\frac{\varphi_0}{d}\,\hat z.$$

La ley de Ohm da

$$\vec J=g\vec E=-\frac{g\varphi_0}{d}\,\hat z.$$

La corriente es uniforme y va de la armadura de mayor potencial a la que está
conectada a tierra.

**2.** En la armadura $z=0$ la normal que apunta hacia el medio es $\hat z$. Si
$\varepsilon$ es la permitividad del medio,

$$\sigma=\varepsilon\,\vec E\cdot\hat z=-\frac{\varepsilon\varphi_0}{d}.$$

El enunciado no da la permitividad; si se toma la del vacío,
$\sigma=-\varepsilon_0\varphi_0/d$.

{{< /details >}}
