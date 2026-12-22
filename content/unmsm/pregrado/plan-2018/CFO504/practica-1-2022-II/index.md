---
title: "Física Matemática III: primera práctica 2022-II"
layout: "exam"
exam: "Práctica domiciliaria N° 1"
semester: "2022-II"
author: "renato-tovar-landeo"
original: "https://drive.google.com/file/d/1TWm9mtwYZngdP92Iwc_MSl5yg8A9ItYe/view"
date: 2026-12-22
draft: false
math: true
---

Práctica para resolver en casa. En los cables, $R$, $L$, $C$ y $G$ son la
resistencia, la inductancia, la capacidad y la conductancia de fuga por unidad
de longitud.

## Problemas 1 a 8

**Potencial en un cable finito.** Plantee el problema para hallar el potencial
en un cable conductor de longitud $l$ ($0 < x < l$), con condiciones iniciales
nulas, en los casos 1 a 8:

1. El extremo ($x = 0$) del cable conductor, con parámetros $L$, $C$ ($R = G =
   0$), se encuentra puesto a tierra, a través de un condensador $C_0$ y el otro
   extremo se conecta a una batería con f. e. m. $E(t)$.
2. Uno de sus extremos ($x = l$) del cable conductor, con parámetros $L$, $C$
   ($R = G = 0$), está puesto a tierra y el otro extremo se conecta mediante una
   bobina de inductancia $L_0$ a una batería con f. e. m. $E(t)$.
3. El extremo $x = 0$ del cable conductor, con parámetros $L$, $C$ ($R = G =
   0$), se encuentra puesto a tierra y en el otro extremo se tiene un
   condensador $C_0$ con carga $q_0$. En el instante $t = 0$ el extremo $x = 0$
   se aísla y el condensador se conecta a tierra.
4. El extremo $x = l$ del cable conductor, con parámetros $L$, $C$ ($R = G =
   0$), se encuentra puesto a tierra a través de la resistencia $R_0$ y al otro
   extremo, en el instante $t = 0$ se conecta la batería con f. e. m. $E(t)$.
5. El extremo $x = 0$ del cable conductor, con parámetros $L$, $C$ ($R = G =
   0$), se encuentra puesto a tierra a través de la resistencia $R_1$ y el otro
   extremo se conecta, a través de la resistencia $R_2$ a una batería con f. e.
   m. $E(t)$.
6. El extremo $x = 0$ del cable conductor se conecta sin fugas a una batería con
   f. e. m. $E(t)$ y el otro extremo se conecta a tierra a través de la
   resistencia $R_0$.
7. En el extremo $x = l$ de un cable conductor sin distorsión ($RC = LG$) se
   encuentra puesto a tierra a través de la resistencia $R_0$ y el otro extremo
   se conecta a una batería con f. e. m. $E(t)$, a través de una bobina con
   inductancia $L_0$. Analizar el caso particular con $E(t) = E_0$.
8. En el punto $x_0 \in (0, l)$ de un cable conductor con inductancia
   despreciable, se coloca la carga $q_0$. Los extremos del conductor se
   encuentran conectados a tierra.

{{< details "Solución de 1, 2, 4 y 8" >}}

El potencial $v$ y la corriente $i$ del cable cumplen

$$
v_x = -L\,i_t - R\,i, \qquad i_x = -C\,v_t - G\,v
$$

Con $R = G = 0$, el potencial cumple la ecuación de onda $v_{tt} = a^2v_{xx}$,
con $a^2 = 1/LC$, y las condiciones iniciales son $v(x,0) = v_t(x,0) = 0$.

**1.** La corriente que carga el condensador es $-i(0,t)$, así que
$C_0v_t(0,t) = -i(0,t)$. Al derivar en $t$ y usar $i_t = -v_x/L$,

$$
v_x(0,t) = LC_0\,v_{tt}(0,t), \qquad v(l,t) = E(t)
$$

**2.** La caída de potencial en la bobina es $E - v(0,t) = L_0i_t(0,t) =
-\frac{L_0}{L}v_x(0,t)$. Entonces

$$
v(0,t) - \frac{L_0}{L}\,v_x(0,t) = E(t), \qquad v(l,t) = 0
$$

**4.** En la resistencia, $v(l,t) = R_0i(l,t)$. Al derivar en $t$,

$$
v(0,t) = E(t), \qquad v_x(l,t) + \frac{L}{R_0}\,v_t(l,t) = 0
$$

**8.** Con $L = 0$ la ecuación es de difusión y la carga entra como condición
inicial:

$$
v_{xx} = RC\,v_t + RG\,v, \qquad v(0,t) = v(l,t) = 0, \qquad
v(x,0) = \frac{q_0}{C}\,\delta(x-x_0)
$$

{{< /details >}}

## Problema 9

**Cable de dos secciones.** Un cable conductor muy largo ($-\infty < x <
\infty$) se encuentra compuesto de dos secciones. Los parámetros de los cables
son $L(x) = G(x) = 0$,

$$
R(x) = \begin{cases} R_1, & x < 0, \\ R_2, & 0 < x, \end{cases} \qquad
C(x) = \begin{cases} C_1, & x < 0, \\ C_2, & 0 < x. \end{cases}
$$

Plantee el problema para hallar el potencial del condensador si en el instante
$t = 0$ el potencial es igual a $u_0(x)$.

{{< details "Solución" >}}

Interpretamos el potencial pedido como el del cable. En cada sección $v_x = -Ri$
e $i_x = -Cv_t$, así que

$$
R_1C_1\,v_t = v_{xx} \quad (x < 0), \qquad R_2C_2\,v_t = v_{xx} \quad (x > 0)
$$

En la unión son continuos el potencial y la corriente:

$$
v(0^-,t) = v(0^+,t), \qquad \frac{1}{R_1}v_x(0^-,t) = \frac{1}{R_2}v_x(0^+,t)
$$

La condición inicial es $v(x,0) = u_0(x)$, y $v$ debe ser acotada cuando $|x|
\to \infty$.

{{< /details >}}

## Problema 10

**Cable semiinfinito.** El extremo de un cable conductor semiinfinito ($0 < x$)
se encuentra conectado a través de un condensador de capacidad $C_0$ y carga
inicial $q_0$. Plantee el problema para hallar la carga $q(t)$ del condensador
si los parámetros de la línea son $L$, $C$ ($R = G = 0$).

## Problema 11

**Cable semiinfinito.** El extremo de un cable conductor semiinfinito ($0 < x$)
se encuentra conectado a través de un condensador de capacidad $C_0$ y carga
inicial $q_0$. Plantee el problema para hallar la carga $q(t)$ del condensador
si los parámetros de la línea son $R$, $C$ ($L = G = 0$).

## Problemas 12 a 19

**Corriente en un cable.** Plantee el problema para hallar la corriente en un
cable conductor de longitud $l$ ($0 < x < l$), en los casos 12 a 19:

- **12.** Los extremos $x = 0$ y $x = l$ de un cable, con inductancia de
  magnitud muy pequeña ($L = 0$), se encuentran aislados. El potencial en el
  conductor es constante $u_0$. En el instante $t = 0$ el extremo $x = l$ se
  conecta a tierra.
- **13.** El extremo $x = 0$ de un cable conductor, con parámetros $R$, $C$, $G$
  ($L = 0$) se conecta a tierra a través de un condensador de capacitancia $C_0$
  y al extremo $x = l$ en el instante $t = 0$ se conecta, a través de una
  resistencia puntual $R_0$, una batería con f. e. m. $E_0$.
- **14.** El extremo $x = 0$ de un conductor sin pérdida ($G = 0$) se encuentra
  puesto a tierra y el extremo $x = l$, en el instante $t = 0$ se conecta a una
  batería con f. e. m. $E(t)$ a través de una resistencia puntual $R_0$.
- **15.** El extremo $x = 0$ de un conductor sin pérdida ($G = 0$) se encuentra
  puesto a tierra y el extremo $x = l$, en el instante $t = 0$ se conecta a una
  batería con f. e. m. $E(t)$ a través de una bobina con inductancia $L_0$.
- **16.** El extremo $x = 0$ de un conductor sin pérdida ($G = 0$) se encuentra
  puesto a tierra y el extremo $x = l$, en el instante $t = 0$ se conecta a una
  batería con f. e. m. $E(t)$ a través de un condensador con capacidad $C_0$.
- **17.** El extremo $x = 0$ de un conductor, con parámetros $R$, $C$ ($L = G =
  0$) se encuentra puesto a tierra y el extremo $x = 0$ se conecta, en el
  instante $t = 0$, a través de la resistencia $R_0$, a una batería con f. e. m.
  $E_0$.
- **18.** Al extremo $x = 0$ de un cable conductor ($0 < x < l$) con parámetros
  $L$, $R$, $C$, $G$ se conecta a través de la resistencia $R_0$ a una batería
  con f. e. m. $E(t)$, y el otro extremo se pone a tierra a través del
  condensador $C_0$.
- **19.** Un cable conductor muy largo ($-\infty < x < \infty$) está compuesto
  de dos secciones. Los parámetros del cable son $R(x) = G(x) = 0$, con $L(x) =
  L_1$ y $C(x) = C_1$ para $x < 0$, y $L(x) = L_2$ y $C(x) = C_2$ para $0 < x$.

**Nota:** en el caso 17 el original escribe $x = 0$ para los dos extremos. La
batería debe ir en $x = l$.

## Problema 20

**Forma canónica.** Lleve las siguientes ecuaciones a su forma canónica, en cada
una de las regiones que corresponda.

- **20.1.** $u_{xx} - 8u_{xy} + 16u_{yy} + 4u_x + 16u_y = 0$
- **20.2.** $x^2u_{xx} + 2xyu_{xy} + y^2u_{yy} + yu_x = 0$
- **20.3.** $y^3u_{xx} - 2xy^2u_{xy} + x^2yu_{yy} - x2u_y = 0$
- **20.4.** $e^2yu_{xx} + 2e^yu_{xy} + u_{yy} + u_x + u_y = 0$
- **20.5.** $x^2u_{xx} + 2x\operatorname{sen}2y\,u_{xy} +
  \operatorname{sen}^22y\,u_{yy} - \operatorname{sen}4y\,u_y = 0$
- **20.6.** $u_{xx} + 4u_{xy} - 5u_{yy} - 6u_x + 42u_y = 0$
- **20.7.** $y^2u_{xx} - 2xyu_{xy} + x^2u_{yy} - xu_x + yu_y = 0$
- **20.8.** $y^2u_{xx} - x^2u_{yy} + yu_x + xu_y = 0$
- **20.9.** $\operatorname{sen}^2y\,u_{xx} - x^2u_{yy} +
  x\operatorname{sen}^2y\,u_x + x^2\cot y\,u_y = 0$
- **20.10.** $2\operatorname{senh}y\,u_{xy} - \sqrt{\cosh y}\,u_{yy} -
  \operatorname{senh}y\tanh y\,u_x + \sqrt{\cosh y}\coth y\,u_y = 0$
- **20.11.** $(1 + x^2)u_{xx} + yu_{xy} + u_y = 0$
- **20.12.** $(1 + y^2)u_{xx} + xu_{xy} + x^2u_x + u_y = 0$
- **20.13.** $(1 + y)u_{xx} + xu_{xy} + u_y = 0$
- **20.14.** $(1 + \cos2x)u_{xx} - u_{xy} + \operatorname{sen}2x\,u_x - yu_y +
  u = 0$
- **20.15.** $5u_{xx} + 6u_{xy} + 18u_{yy} + 45u_x - 54u_y = 0$
- **20.16.** $xy^3u_{xx} + 2x^3y^2u_{xy} + 2x^5yu_{yy}\ \ 2y^3u_x + 2x^5u_y = 0$
- **20.17.** $u_{xx} + 2\cos y\,u_{xy} + u_{yy} - \csc y\,u_x - \cot y\,u_y = 0$
- **20.18.** $u_{xx} + 4y^2u_{yy} + 2u_x + 8yu_y = 0$
- **20.19.** $x^2u_{xx} + 2xyu_{xy} + 2y^2u_{yy} + 2xu_x + yu_y = 0$

**Nota:** hay tres erratas en el original. En 20.3, $x2u_y$ es $x^2u_y$. En
20.4, $e^2y$ es $e^{2y}$, como aparece en el examen parcial de este ciclo. En
20.16 falta el signo antes de $2y^3u_x$.

{{< details "Solución de 20.1, 20.2, 20.4, 20.5, 20.6 y 20.15" >}}

El signo de $B^2-AC$ decide el tipo de cada ecuación
$Au_{xx}+2Bu_{xy}+Cu_{yy}+\cdots = 0$.

**20.1.** Parabólica. Con $\xi = y+4x$, $\eta = x$:

$$
u_{\eta\eta} + 4u_\eta + 32u_\xi = 0
$$

**20.2.** Parabólica. Con $\xi = y/x$, $\eta = x$, para $x \neq 0$:

$$
\eta^2u_{\eta\eta} + \xi\eta\,u_\eta - \xi^2u_\xi = 0
$$

**20.4 y 20.5.** Son parabólicas y están resueltas en el problema 1 del examen
parcial 2022-II.

**20.6.** Hiperbólica. Con $\xi = y-5x$, $\eta = y+x$:

$$
u_{\xi\eta} - 2u_\xi - u_\eta = 0
$$

**20.15.** Elíptica. Con $\xi = 5y-3x$, $\eta = 9x$:

$$
u_{\xi\xi} + u_{\eta\eta} - u_\xi + u_\eta = 0
$$

{{< /details >}}
