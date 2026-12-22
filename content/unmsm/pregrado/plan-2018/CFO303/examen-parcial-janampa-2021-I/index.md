---
title: "Física Molecular: examen parcial 2021-I (Janampa)"
layout: "exam"
exam: "Examen parcial (Janampa)"
semester: "2021-I"
author: "garin-fedor-janampa-ananos"
original: "https://drive.google.com/file/d/1-fgkf5qL4Q-Cfb_aec7DH7pQBAoq1kqY/view"
date: 2026-12-22
draft: false
math: true
---

Examen parcial del 16 de julio de 2021.

## Problema 1

(4 puntos) Un objeto de masa $m_1$ está en equilibrio, conectado a un resorte de
constante $k$ que se encuentra sujeto a una pared. Un segundo objeto de masa
$m_2$ se empuja lentamente contra $m_1$, lo que provoca la compresión del
resorte en $L_0$ metros; luego el sistema se libera y ambos objetos empiezan a
moverse hacia la derecha sobre la superficie sin fricción. Cuando $m_1$ alcanza
el punto de equilibrio, $m_2$ pierde contacto con $m_1$ y se mueve a la derecha
con cierta rapidez. Si $m_1 = 4m_2$, calcule la distancia de separación entre
los objetos cuando el resorte se estira por completo, por segunda vez.

{{< img src="dos-bloques.png" alt="Resorte unido a una pared, seguido de los bloques m1 y m2 en contacto; se marca la distancia L0" >}}

{{< details "Solución" >}}

Los dos objetos llegan juntos al equilibrio, con masa total $5m_2$:

$$
\tfrac{1}{2}kL_0^2 = \tfrac{1}{2}(5m_2)v^2, \qquad v = L_0\sqrt{\frac{k}{5m_2}}
$$

Después $m_1$ oscila sola, con $\omega = \sqrt{k/4m_2}$. Su amplitud es

$$
A = \frac{v}{\omega} = \frac{2L_0}{\sqrt 5}
$$

El resorte se estira por completo por primera vez en $T/4$ y por segunda vez en
$5T/4$:

$$
t = \frac{5}{4}\,\frac{2\pi}{\omega} = 5\pi\sqrt{\frac{m_2}{k}}
$$

En ese tiempo $m_2$ avanza $vt = \sqrt 5\,\pi L_0$. La separación es

$$
d = \sqrt 5\,\pi L_0 - \frac{2L_0}{\sqrt 5} \approx 6{,}13\,L_0
$$

{{< /details >}}

## Problema 2

(5 puntos) Unas ondas transversales que viajan en la dirección $-x$ tienen en el
extremo $x = 0$ su máximo desplazamiento para $t = 0{,}00\ \text{s}$. Si las
ondas tienen una amplitud de $9{,}00\ \text{cm}$, una rapidez de
$7{,}96\ \text{m/s}$ y longitud de onda $(\pi/25)\ \text{m}$, calcule:

- **a)** el desplazamiento transversal de una partícula en $x =
  0{,}112\ \text{m}$ en el instante $t = 0{,}150\ \text{s}$;
- **b)** el tiempo que pasa después de $t = 0{,}150\ \text{s}$ para que la
  partícula vuelva a tener un desplazamiento máximo hacia arriba.

{{< details "Solución" >}}

El número de onda es $k = 2\pi/\lambda = 50{,}0\ \text{rad/m}$ y $\omega = kv =
398\ \text{rad/s}$. La onda viaja hacia $-x$ y es máxima en $x = 0$, $t = 0$:

$$
y(x, t) = (9{,}00\ \text{cm})\cos(50{,}0x + 398t)
$$

**a)** La fase es $50{,}0(0{,}112) + 398(0{,}150) = 65{,}3\ \text{rad}$, y $y =
9{,}00\cos(65{,}3) = -7{,}04\ \text{cm}$.

**b)** El siguiente máximo ocurre cuando la fase llega al siguiente múltiplo de
$2\pi$, que es $22\pi = 69{,}12\ \text{rad}$:

$$
\Delta t = \frac{69{,}12 - 65{,}3}{398} = 9{,}59\times 10^{-3}\ \text{s}
$$

{{< /details >}}

## Problema 3

(2 puntos) Para las siguientes funciones indique, con sustento, aquellas que
satisfacen la ecuación de onda (1 punto):

- **I)** $y(x, t) = A\cos(kx + \omega t)$
- **II)** $y(x, t) = A\operatorname{sen}(kx + \omega t)$
- **III)** $y(x, t) = A(\cos kx + \cos\omega t)$

Para el inciso (II) halle la velocidad y aceleración transversal de una
partícula en el punto $x$ (1 punto).

{{< details "Solución" >}}

La ecuación de onda es

$$
\frac{\partial^2 y}{\partial x^2} = \frac{1}{v^2}\,\frac{\partial^2 y}{\partial t^2}
$$

**I y II** la satisfacen. En ambas $\partial^2 y/\partial x^2 = -k^2y$ y
$\partial^2 y/\partial t^2 = -\omega^2y$, así que la ecuación se cumple con $v =
\omega/k$.

**III** no la satisface. Se obtiene $-k^2A\cos kx$ a la izquierda y
$-(\omega^2/v^2)A\cos\omega t$ a la derecha. Una depende solo de $x$ y la otra
solo de $t$, y no pueden ser iguales para todo $x$ y $t$.

Para el inciso (II), la velocidad y la aceleración transversales son

$$
v_y = \frac{\partial y}{\partial t} = A\omega\cos(kx + \omega t)
$$

$$
a_y = \frac{\partial^2 y}{\partial t^2} = -A\omega^2\operatorname{sen}(kx + \omega t)
$$

{{< /details >}}

## Problema 4

(3 puntos) Un péndulo de longitud $L = 2{,}00\ \text{m}$ efectúa oscilaciones en
la superficie terrestre. Determine el número de oscilaciones que realiza el
péndulo en $1{,}00\times 10^3$ segundos si el ángulo inicial del movimiento es
de $50{,}0°$ respecto de la vertical. Considere $g = 9{,}81\ \text{m/s}^2$ y
tres cifras significativas para su respuesta.

{{< details "Solución" >}}

Para oscilaciones pequeñas, $T_0 = 2\pi\sqrt{2{,}00/9{,}81} =
2{,}837\ \text{s}$. Con $50{,}0°$ hay que corregir por la amplitud:

$$
T = T_0\left(1 + \frac{1}{4}\operatorname{sen}^2 25° + \frac{9}{64}\operatorname{sen}^4 25° + \cdots\right) = 2{,}837(1{,}0498) = 2{,}978\ \text{s}
$$

$$
N = \frac{1000}{2{,}978} \approx 336
$$

Son $335$ oscilaciones completas y la mayor parte de la siguiente. La fórmula
sin corregir daría $352$.

{{< /details >}}

## Problema 5

(3 puntos) Una balsa de área $A$ y espesor $L$ tiene una masa $m$. La balsa
flota en aguas tranquilas con una inmersión $L_0$. Cuando se coloca una carga
sobre ella, la inmersión es $L_1$. Calcule la masa de la carga.

{{< details "Solución" >}}

Sin carga, $m = \rho AL_0$. Con una carga de masa $M$, $m + M = \rho AL_1$. Al
dividir,

$$
\frac{m + M}{m} = \frac{L_1}{L_0}, \qquad M = m\,\frac{L_1 - L_0}{L_0}
$$

El resultado vale mientras la balsa no se hunda, es decir, si $L_1 \le L$.

{{< /details >}}

## Problema 6

(3 puntos) Considere el sistema de la figura, donde el tubo está lleno de
aceite, cuya densidad es $0{,}850\ \text{g·cm}^{-3}$. Uno de los recipientes
está abierto a la atmósfera y el otro está cerrado y contiene aire. Determine la
presión en los puntos $A$ y $B$ si la presión atmosférica es de
$1{,}00\ \text{atm}$.

{{< img src="sifon.png" alt="Un tubo en U invertida une un recipiente abierto con aceite y otro cerrado con aire; el nivel del cerrado está 0,5 m más arriba y el punto A está 2 m encima de ese nivel" >}}

{{< details "Solución" >}}

El aceite está en reposo y la presión solo depende de la altura. Se parte de la
superficie libre del recipiente abierto, donde la presión es $1{,}013\times
10^5\ \text{Pa}$, con $g = 9{,}81\ \text{m/s}^2$.

El punto $B$ está en el aire, sobre la superficie del recipiente cerrado, a
$0{,}5\ \text{m}$ de altura:

$$
p_B = p_0 - \rho g(0{,}5) = 1{,}013\times 10^5 - 4{,}17\times 10^3 = 9{,}72\times 10^4\ \text{Pa} = 0{,}959\ \text{atm}
$$

El punto $A$ está a $2{,}5\ \text{m}$ de altura:

$$
p_A = p_0 - \rho g(2{,}5) = 1{,}013\times 10^5 - 2{,}08\times 10^4 = 8{,}05\times 10^4\ \text{Pa} = 0{,}794\ \text{atm}
$$

{{< /details >}}
