---
title: "Física Matemática III: segunda práctica 2021-I"
layout: "exam"
exam: "Segunda práctica calificada"
semester: "2021-I"
author: "juan-carlos-gonzalez-gonzalez"
original: "https://drive.google.com/file/d/1qjnW8hhSIJXkHby9-rMJmOrJs8vyYltb/view"
date: 2026-12-22
draft: false
math: true
---

Práctica de agosto de 2021, sobre funciones especiales.

## Problema 1

**Polinomios de Legendre.** Determine el potencial $\varphi$ fuera de una esfera
conductora de radio $R$ en los siguientes casos (según la figura): a) tiene un
potencial electrostático $V_0$, b) inicialmente está descargada y conectada a
tierra, luego se acerca una carga puntual $q$ a una distancia $d > R$,
posteriormente se desconecta de tierra y se retira la carga puntual $q$.

{{< img src="esferas.png" alt="Dos esferas conductoras de radio R: la del caso a está al potencial V0 y la del caso b está conectada a tierra" >}}

{{< details "Solución" >}}

Fuera de la esfera $\nabla^2\varphi = 0$. Con simetría axial y $\varphi \to 0$
en el infinito,

$$
\varphi(r,\theta) = \sum_{l=0}^{\infty}\frac{B_l}{r^{l+1}}\,P_l(\cos\theta)
$$

**Caso a.** En $r = R$ el potencial es $V_0 = V_0P_0$. Solo queda el término
$l = 0$, con $B_0 = V_0R$:

$$
\varphi(r) = V_0\,\frac{R}{r}
$$

**Caso b.** Mientras la carga $q$ está sobre el eje a la distancia $d$ y la
esfera sigue a tierra, para $R < r < d$

$$
\varphi = \sum_{l=0}^{\infty}\left[q\,\frac{r^l}{d^{\,l+1}} + \frac{B_l}{r^{l+1}}\right]P_l(\cos\theta)
$$

La condición $\varphi(R,\theta) = 0$ da $B_l = -qR^{2l+1}/d^{\,l+1}$. El término
$l = 0$ de la parte inducida es el potencial de la carga total de la esfera:

$$
Q = B_0 = -\frac{qR}{d}
$$

Al desconectar la esfera de tierra, esa carga queda atrapada. Cuando se retira
$q$, la carga $Q$ se reparte de manera uniforme sobre la superficie y

$$
\varphi(r) = \frac{Q}{r} = -\frac{qR}{d\,r}
$$

en unidades gaussianas. En el SI se multiplica por $1/4\pi\varepsilon_0$.

{{< /details >}}

## Problema 2

**Funciones de Bessel.** Una membrana circular de radio $a$, fija en su borde,
está quieta en el instante $t = 0$. Entonces, de alguna manera se la perturba
imprimiéndole una velocidad inicial $v_0$, poniéndola a vibrar. Determine la
solución de las vibraciones en dicha membrana circular en los siguientes casos
(como se muestra en la figura): a) para un modo de vibración $m = 2$ y $n = 1$
(donde las líneas rojas son los nodos), y b) donde luego se realiza un corte
circular centrado en la membrana de radio igual a $b$, fijando este borde
interior al igual que su borde exterior, poniéndola a vibrar nuevamente.

{{< img src="membranas.png" alt="Caso a: membrana circular de radio a y, a su lado, el modo m=2, n=1 con dos diámetros nodales rojos perpendiculares. Caso b: membrana de radio exterior a con un agujero central de radio b" >}}

{{< details "Solución" >}}

Buscamos soluciones separadas de

$$
\frac{\partial^2u}{\partial t^2} = c^2\left[\frac{1}{r}\frac{\partial}{\partial r}\left(r\frac{\partial u}{\partial r}\right) + \frac{1}{r^2}\frac{\partial^2u}{\partial\theta^2}\right]
$$

La membrana parte de $u = 0$, así que la dependencia temporal es
$\operatorname{sen}\omega t$. Medimos $\theta$ de modo que las líneas nodales
estén en $\theta = \pm 45^\circ$. La parte radial obedece la ecuación de Bessel
de orden $m$.

**Caso a.** La solución finita en el centro es $J_2(kr)$ y el borde fijo exige
$J_2(ka) = 0$. El primer cero es $\mu_{21} \approx 5.1356$. Entonces

$$
u(r,\theta,t) = C\,J_2\!\left(\frac{\mu_{21}r}{a}\right)\cos 2\theta\,
\operatorname{sen}\omega_{21}t, \qquad \omega_{21} = \frac{\mu_{21}c}{a}
$$

La amplitud sale de proyectar la velocidad inicial $v_0(r,\theta)$ sobre el
modo:

$$
C = \frac{2}{\pi a^2\omega_{21}J_3^2(\mu_{21})}
\int_0^{2\pi}\!\!\int_0^a v_0(r,\theta)\,J_2\!\left(\frac{\mu_{21}r}{a}\right)
\cos 2\theta\;r\,dr\,d\theta
$$

Si $v_0$ es la misma en toda la membrana, la integral en $\theta$ es cero. Para
excitar este modo la velocidad inicial debe depender del ángulo.

**Caso b.** El centro ya no pertenece a la membrana, así que también se admite
la función $Y_m$. La combinación que se anula en $r = b$ es

$$
R_m(r) = J_m(kr)\,Y_m(kb) - J_m(kb)\,Y_m(kr)
$$

El borde exterior fijo, $R_m(a) = 0$, determina los valores $k_{mn}$:

$$
J_m(ka)\,Y_m(kb) - J_m(kb)\,Y_m(ka) = 0
$$

La vibración general que parte del reposo en la posición de equilibrio es

$$
u(r,\theta,t) = \sum_{m,n} R_{mn}(r)\left(A_{mn}\cos m\theta + B_{mn}\operatorname{sen}m\theta\right)\operatorname{sen}(k_{mn}ct)
$$

Los coeficientes se obtienen de $\partial u/\partial t = v_0$ en $t = 0$ por la
ortogonalidad de las $R_{mn}$ con peso $r$ entre $b$ y $a$.

{{< /details >}}
