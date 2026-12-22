---
title: "Física Experimental I: Examen parcial 2021-II"
layout: "exam"
exam: "Examen parcial"
semester: "2021-II"
original: "https://drive.google.com/file/d/1SBWWVPORZZco7sBe6LG8PW9aC_MiQW0O/view"
date: 2026-12-22
draft: false
math: true
---

Primer examen, 1 de diciembre de 2021. Cada pregunta vale 5 puntos. Tiene que
dar su respuesta con 4 decimales en las unidades pedidas.

## Problema 1

Explicar un método distinto al de la gota de aceite para medir la carga del
electrón.

{{< details "Solución" >}}

Un método es la **electrólisis**, que usa las leyes de Faraday.

1. Se hace pasar una corriente constante $I$ durante un tiempo $t$ por una
   solución de sulfato de cobre. La carga que circula es $Q=It$.
2. En el cátodo se deposita cobre. Se pesa el electrodo antes y después para
   hallar la masa depositada $m$.
3. Cada ion $\text{Cu}^{2+}$ necesita $z=2$ electrones para depositarse. Si $M$
   es la masa molar del cobre y $N_A$ el número de Avogadro, se depositan
   $N=mN_A/M$ átomos.

La carga total es $Q=zeN$, de donde

$$
e=\frac{ItM}{z\,m\,N_A}
$$

El método necesita un valor de $N_A$ obtenido por otra vía, por ejemplo con
difracción de rayos X en un cristal de densidad conocida.

Como ejemplo, una corriente de 1 A durante una hora deposita 1,1855 g de cobre,
con $M=63{,}546$ g/mol:

$$
e=\frac{(1)(3600)(63{,}546)}{2(1{,}1855)(6{,}0221\times10^{23})}=1{,}602\times10^{-19}\ \text{C}
$$

Otro método es medir el **ruido de disparo**: la corriente $I$ de un diodo de
vacío saturado fluctúa porque la carga llega en unidades $e$. En un ancho de
banda $\Delta f$ se cumple $\langle i^2\rangle=2eI\,\Delta f$, y de ahí se
despeja $e$.

{{< /details >}}

## Problema 2

Un electrón de 10 eV está circulando en un plano perpendicular a un campo
magnético de 1 gauss. Calcular el tiempo en s que necesita para dar una vuelta
completa.

{{< details "Solución" >}}

La fuerza magnética es la fuerza centrípeta:

$$
evB=\frac{mv^2}{r}\quad\Rightarrow\quad r=\frac{mv}{eB}
$$

El tiempo de una vuelta no depende de la rapidez, así que la energía de 10 eV no
interviene:

$$
T=\frac{2\pi r}{v}=\frac{2\pi m}{eB}
$$

Con $B=1\ \text{gauss}=10^{-4}$ T:

$$
T=\frac{2\pi(9{,}1094\times10^{-31})}{(1{,}6022\times10^{-19})(10^{-4})}=3{,}5724\times10^{-7}\ \text{s}
$$

La aproximación no relativista es válida porque 10 eV es mucho menor que la
energía en reposo del electrón, 511 keV.

{{< /details >}}

## Problema 3

En un experimento fotoeléctrico la frecuencia de corte vale
$4{,}39\times10^{14}$ Hz. Determinar la función de trabajo en eV.

{{< details "Solución" >}}

A la frecuencia de corte $\nu_0$ el fotón apenas arranca al electrón, que sale
sin energía cinética:

$$
\phi=h\nu_0=(4{,}135668\times10^{-15}\ \text{eV·s})(4{,}39\times10^{14}\ \text{Hz})=1{,}8156\ \text{eV}
$$

{{< /details >}}

## Problema 4

Se tiene una carga $q$ de 20 C a 100 m de profundidad. Considerar que la corteza
terrestre tiene una constante dieléctrica $\kappa$ igual a 2,8
($\kappa=\varepsilon/\varepsilon_0$). Determinar el campo eléctrico en V/m en un
punto P sobre la superficie terrestre, justamente por encima de $q$ ($r=0$).

{{< img src="carga-enterrada.png" alt="Carga q enterrada a una profundidad d en un medio de permitividad ε. En la superficie terrestre, el punto P está a una distancia horizontal r de la vertical de la carga. Sobre la superficie se dibuja la densidad de carga σ, máxima encima de q." >}}

{{< details "Solución" >}}

Se usa el método de las imágenes para la frontera plana entre la corteza, de
permitividad $\varepsilon=\kappa\varepsilon_0$, y la atmósfera, de permitividad
$\varepsilon_0$.

En la atmósfera, el campo es el de una carga efectiva $q'$ situada en la
posición de $q$, en el vacío. En la corteza, es el de $q$ más una imagen $q''$ a
la altura $d$, ambas en un medio $\varepsilon$. En la superficie, a una
distancia $s=\sqrt{r^2+d^2}$ de las cargas, se piden dos condiciones.

La componente tangencial de $\vec{E}$ es continua:

$$
\frac{q'}{\varepsilon_0}=\frac{q+q''}{\varepsilon}
$$

La componente normal de $\vec{D}$ es continua, porque no hay carga libre en la
superficie:

$$
q'=q-q''
$$

Al resolver el sistema:

$$
q'=\frac{2q}{\kappa+1},\qquad q''=\frac{\kappa-1}{\kappa+1}\,q
$$

El campo en la atmósfera, justo encima de la carga ($r=0$), es vertical hacia
arriba y vale

$$
E=\frac{1}{4\pi\varepsilon_0}\,\frac{2q}{(\kappa+1)d^2}=\frac{(8{,}98755\times10^{9})(2)(20)}{(3{,}8)(100)^2}=9{,}4606\times10^{6}\ \text{V/m}
$$

Justo debajo de la superficie el campo es $\kappa$ veces menor,
$3{,}3788\times10^{6}$ V/m. El salto se debe a la carga de polarización $\sigma$
que muestra la figura.

{{< /details >}}
