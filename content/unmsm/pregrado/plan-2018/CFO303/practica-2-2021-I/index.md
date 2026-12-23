---
title: "Física Molecular: práctica 2, 2021-I"
layout: "exam"
exam: "Práctica 2"
semester: "2021-I"
author: "garin-fedor-janampa-ananos"
original: "https://drive.google.com/file/d/1uxsC1xiLc_AQga8t0ut2ZracXRFFMR8K/view"
date: 2026-12-22
draft: false
math: true
---

Práctica calificada del 16 de junio de 2021, sobre oscilaciones. En las
soluciones se usa $g = 9{,}80\ \text{m/s}^2$.

## Problema 1

Una persona de $65{,}0\ \text{kg}$ hace puénting y salta desde una plataforma
con una cuerda ligera y elástica amarrada a ella y al soporte de la plataforma.
La longitud no estirada de la cuerda es $11{,}0\ \text{m}$. La persona alcanza
el fondo de su movimiento $36{,}0$ metros debajo de la plataforma antes de
rebotar de regreso y comenzar un movimiento armónico simple.

- **a)** Calcule el tiempo de caída libre de la persona.
- **b)** Calcule la constante de elasticidad de la cuerda.
- **c)** Indique la posición de equilibrio respecto a la posición de la
  plataforma.
- **d)** Calcule la frecuencia angular de la oscilación.
- **e)** Calcule el tiempo requerido para que la cuerda se estire $25{,}0$
  metros.
- **f)** Calcule el tiempo total de caída para todo el salto de $36{,}0$ metros.

{{< details "Solución" >}}

**a)** La caída es libre durante los primeros $11{,}0\ \text{m}$:

$$
t_1 = \sqrt{\frac{2(11{,}0)}{9{,}80}} = 1{,}50\ \text{s}
$$

**b)** En el fondo la persona está en reposo y la cuerda se estiró
$25{,}0\ \text{m}$. Se conserva la energía:

$$
mg(36{,}0) = \tfrac{1}{2}k(25{,}0)^2, \qquad k = 73{,}4\ \text{N/m}
$$

**c)** En el equilibrio la cuerda se estira $mg/k = 8{,}68\ \text{m}$. La
posición está a $11{,}0 + 8{,}68 = 19{,}7\ \text{m}$ debajo de la plataforma.

**d)** La frecuencia angular es

$$
\omega = \sqrt{\frac{k}{m}} = 1{,}06\ \text{rad/s}
$$

**e)** La amplitud es $A = 36{,}0 - 19{,}7 = 16{,}3\ \text{m}$. La cuerda
empieza a estirarse $8{,}68\ \text{m}$ encima del equilibrio. Desde ahí hasta el
equilibrio la fase avanza $\operatorname{arcsen}(8{,}68/16{,}3) =
0{,}561\ \text{rad}$, y del equilibrio al fondo avanza $\pi/2$:

$$
t_2 = \frac{0{,}561 + \pi/2}{1{,}06} = 2{,}01\ \text{s}
$$

**f)** El tiempo total es $t_1 + t_2 = 3{,}50\ \text{s}$.

{{< /details >}}

## Problema 2

Un objeto de $0{,}500\ \text{kg}$, unido a un resorte con constante de fuerza de
$8{,}0\ \text{N/m}$, vibra en movimiento armónico simple con una amplitud de
$10{,}0\ \text{cm}$. Calcule:

- **a)** el máximo valor de su rapidez y aceleración,
- **b)** la rapidez y aceleración cuando el objeto está a $6{,}00\ \text{cm}$ de
  la posición de equilibrio, y
- **c)** el intervalo de tiempo requerido para que el objeto se mueva de $x =
  0\ \text{cm}$ a $x = 8{,}00\ \text{cm}$.

{{< details "Solución" >}}

La frecuencia angular es $\omega = \sqrt{8{,}0/0{,}500} = 4{,}0\ \text{rad/s}$.

**a)** Los valores máximos son

$$
v_{\text{máx}} = \omega A = 0{,}40\ \text{m/s}, \qquad a_{\text{máx}} = \omega^2 A = 1{,}6\ \text{m/s}^2
$$

**b)** A $6{,}00\ \text{cm}$ del equilibrio,

$$
v = \omega\sqrt{A^2 - x^2} = 4{,}0(0{,}0800) = 0{,}32\ \text{m/s}, \qquad |a| = \omega^2 x = 0{,}96\ \text{m/s}^2
$$

**c)** Con $x = A\operatorname{sen}\omega t$,

$$
t = \frac{\operatorname{arcsen}(0{,}800)}{4{,}0} = 0{,}23\ \text{s}
$$

{{< /details >}}

## Problema 3

Un deslizador de $1{,}00\ \text{kg}$, unido a un resorte con constante de fuerza
de $25{,}0\ \text{N/m}$, oscila sobre una pista de aire horizontal sin fricción.
En $t = 0$, el deslizador se libera desde el reposo en $x = -3{,}00\ \text{cm}$.
Calcule:

- **a)** el periodo de su movimiento,
- **b)** los valores máximos de su rapidez y aceleración, y
- **c)** la posición, velocidad y aceleración como funciones del tiempo.

{{< details "Solución" >}}

**a)** La frecuencia angular es $\omega = \sqrt{25{,}0/1{,}00} =
5{,}00\ \text{rad/s}$, y el periodo es $T = 2\pi/\omega = 1{,}26\ \text{s}$.

**b)** La amplitud es $3{,}00\ \text{cm}$, porque parte del reposo:

$$
v_{\text{máx}} = \omega A = 0{,}150\ \text{m/s}, \qquad a_{\text{máx}} = \omega^2 A = 0{,}750\ \text{m/s}^2
$$

**c)** En el SI,

$$
x(t) = -0{,}0300\cos(5{,}00t)
$$

$$
v(t) = 0{,}150\operatorname{sen}(5{,}00t)
$$

$$
a(t) = 0{,}750\cos(5{,}00t)
$$

{{< /details >}}

## Problema 4

Un péndulo simple tiene $5{,}00\ \text{m}$ de longitud.

- **a)** ¿Cuál es el periodo de oscilaciones pequeñas para este péndulo, si se
  ubica en un elevador que acelera hacia arriba a $5{,}00\ \text{m/s}^2$?
- **b)** ¿Cuál es su periodo si el elevador acelera hacia abajo a
  $5{,}00\ \text{m/s}^2$?
- **c)** ¿Cuál es el periodo de este péndulo si se coloca en un camión que
  acelera horizontalmente a $5{,}00\ \text{m/s}^2$?

{{< details "Solución" >}}

En un sistema que acelera, el péndulo oscila con la gravedad efectiva $\vec
g_{\text{ef}} = \vec g - \vec a$, y $T = 2\pi\sqrt{L/g_{\text{ef}}}$.

**a)** Al subir acelerando, $g_{\text{ef}} = 9{,}80 + 5{,}00 =
14{,}8\ \text{m/s}^2$ y $T = 3{,}65\ \text{s}$.

**b)** Al bajar acelerando, $g_{\text{ef}} = 9{,}80 - 5{,}00 =
4{,}80\ \text{m/s}^2$ y $T = 6{,}41\ \text{s}$.

**c)** En el camión, $g_{\text{ef}} = \sqrt{9{,}80^2 + 5{,}00^2} =
11{,}0\ \text{m/s}^2$ y $T = 4{,}24\ \text{s}$. El péndulo oscila alrededor de
una posición inclinada hacia atrás.

{{< /details >}}

## Problema 5

Una regla de madera de $1{,}00\ \text{m}$ de longitud está suspendida de un
extremo de una barra rígida muy ligera de $0{,}500\ \text{m}$ de longitud, como
se puede apreciar en la figura. La barra está fija a un pivote $O$. Si el
sistema se pone en oscilación:

- **a)** Determine el periodo de oscilación.
- **b)** ¿En qué porcentaje difiere del periodo de un péndulo simple de
  $1{,}00\ \text{m}$ de largo?

{{< svg src="regla.typ" alt="Barra ligera que sale del pivote O y continúa en línea con una regla; el conjunto está inclinado respecto de la vertical" >}}

{{< details "Solución" >}}

**a)** El centro de la regla está a $d = 0{,}500 + 0{,}500 = 1{,}00\ \text{m}$
del pivote. Por el teorema de los ejes paralelos,

$$
I = \tfrac{1}{12}m(1{,}00)^2 + m(1{,}00)^2 = \tfrac{13}{12}m
$$

$$
T = 2\pi\sqrt{\frac{I}{mgd}} = 2\pi\sqrt{\frac{13}{12(9{,}80)}} = 2{,}09\ \text{s}
$$

**b)** El péndulo simple de $1{,}00\ \text{m}$ tiene $T_0 = 2{,}01\ \text{s}$.
La razón es

$$
\frac{T}{T_0} = \sqrt{\frac{13}{12}} = 1{,}0408
$$

El periodo es $4{,}08\%$ mayor.

{{< /details >}}

## Problema 6

Considere el péndulo físico de la figura, donde $m$ es la masa del sistema e
$I_{CM}$ el momento de inercia del sistema respecto a su centro de masa ($CM$).

- **A)** Determine el periodo de las oscilaciones del sistema.
- **B)** Determine el periodo $T_1$ de las oscilaciones si $d$ es muy grande.
- **C)** Determine el periodo $T_2$ de las oscilaciones si $d$ es muy pequeño.
- **D)** Teniendo en cuenta sus respuestas a los ítems anteriores, halle las
  condiciones que se tienen que dar para obtener un valor mínimo del periodo.

{{< svg src="pendulo-fisico.typ" alt="Cuerpo de forma irregular colgado de un pivote O, con el centro de masa a una distancia d del pivote" >}}

{{< details "Solución" >}}

**A)** El momento de inercia respecto del pivote es $I_{CM} + md^2$. Para
ángulos pequeños,

$$
T = 2\pi\sqrt{\frac{I_{CM} + md^2}{mgd}}
$$

**B)** Si $md^2 \gg I_{CM}$, el sistema se comporta como un péndulo simple:

$$
T_1 = 2\pi\sqrt{\frac{d}{g}}
$$

**C)** Si $md^2 \ll I_{CM}$,

$$
T_2 = 2\pi\sqrt{\frac{I_{CM}}{mgd}}
$$

**D)** El periodo crece sin límite cuando $d \to \infty$ y también cuando $d \to
0$, así que tiene un mínimo entre los dos casos. Se anula la derivada de $T^2$
respecto de $d$:

$$
\frac{d}{dd}\left(\frac{I_{CM}}{mgd} + \frac{d}{g}\right) = -\frac{I_{CM}}{mgd^2} + \frac{1}{g} = 0
$$

$$
d = \sqrt{\frac{I_{CM}}{m}}, \qquad T_{\text{mín}} = 2\pi\sqrt{\frac{2d}{g}}
$$

El mínimo ocurre cuando $I_{CM} = md^2$, es decir, cuando $T_1 = T_2$.

{{< /details >}}
