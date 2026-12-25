---
title: "Física Molecular: examen parcial 3, 2021-I (Salazar)"
layout: "exam"
exam: "Examen parcial 3 (Salazar)"
semester: "2021-I"
author: "luis-salazar-de-paz"
original: "https://drive.google.com/file/d/1d9XPV7rabOMlak2322pxCUxlE2dQlUIa/view"
date: 2026-12-22
draft: false
math: true
---

Examen del 6 de agosto de 2021. Consta de dos partes. La primera corresponde a
preguntas conceptuales de respuesta corta. La segunda corresponde a la solución
de problemas.

## Parte A. Preguntas conceptuales

Enuncie, describa de manera concisa y justifique explícitamente cada una de sus
respuestas.

1. El coeficiente de tensión superficial ($\sigma$) es la relación de la fuerza
   tangencial por unidad de longitud del borde de la superficie libre de un
   líquido en equilibrio o no.
2. El agua jabonosa o con detergente actúa como "agente humectante".
3. La diferencia de presiones para una burbuja se calcula como $\Delta P =
   2\sigma/r$.
4. En equilibrio, las fuerzas debidas a las diferencias de presión se igualan
   con las de la tensión superficial.
5. ¿Cuál es la relación entre la diferencia de presiones y el radio en una
   burbuja?
6. Un fluido se mueve en régimen laminar, entonces la densidad en cualquier zona
   es constante diferente de cero.
7. En el fenómeno de capilaridad, una propiedad es la de atracción
   líquido-sólido, que hace subir por sus paredes hasta cierto límite el líquido
   que moja.
8. Un fluido se mueve en régimen laminar, entonces cada punto del fluido se
   mueve con aceleración constante.
9. La viscosidad de un fluido en movimiento genera gradiente de velocidades.
10. La ley de Stokes se aplica a flujos turbulentos.

{{< details "Solución" >}}

1. Es la fuerza tangente a la superficie por unidad de longitud del borde, pero
   se define para la superficie en equilibrio. La parte "o no" es falsa.
2. Verdadero. El detergente reduce la tensión superficial del agua, y así esta
   se extiende y moja mejor.
3. Vale para una gota o para una burbuja de gas dentro de un líquido, que tienen
   una sola superficie. Una pompa de jabón tiene dos, y $\Delta P = 4\sigma/r$.
4. Verdadero. De ese equilibrio sale la ley de Laplace.
5. Son inversamente proporcionales: cuanto más pequeña es la burbuja, mayor es
   la presión en su interior.
6. Falso. Laminar quiere decir que las capas de fluido se deslizan sin
   mezclarse. La densidad es constante si el fluido es incompresible, que es
   otra condición.
7. Verdadero. El líquido sube si la adhesión al sólido supera a la cohesión,
   hasta que el peso de la columna equilibra a la tensión superficial.
8. Falso. Si el flujo es además estacionario, la velocidad en cada punto no
   cambia con el tiempo, pero una partícula se acelera donde el tubo se estrecha
   o se curva, y esa aceleración varía.
9. Verdadero. El fluido se adhiere a las paredes y la viscosidad transmite ese
   frenado de capa en capa.
10. Falso. Se aplica a una esfera que se mueve despacio, en flujo laminar, con
    número de Reynolds mucho menor que $1$.

{{< /details >}}

## Problema 1

(3 puntos) La presión de aire que hay dentro de una pompa de jabón es
$1\ \text{mm Hg}$ mayor que la atmosférica. ¿Qué diámetro tiene la pompa? El
coeficiente de tensión superficial del agua jabonosa es $0{,}043\ \text{N/m}$.

{{< details "Solución" >}}

La pompa tiene dos superficies, así que $\Delta p = 8\sigma/d$. Con $1\ \text{mm
Hg} = 133{,}3\ \text{Pa}$:

$$
d = \frac{8\sigma}{\Delta p} = \frac{8(0{,}043)}{133{,}3} = 2{,}6\times10^{-3}\ \text{m} = 2{,}6\ \text{mm}
$$

{{< /details >}}

## Problema 2

(4 puntos) Un depósito cilíndrico de $1\ \text{m}^2$ de base, abierto por su
extremo superior, contiene $100\ \text{l}$ de agua y $500\ \text{l}$ de aceite
de densidad $0{,}8\ \text{g/cm}^3$. Si en su parte inferior se abre un orificio
de $10\ \text{cm}^2$ de sección, y el proceso de vaciado del agua obedece al
régimen de Bernoulli, ¿cuánto tiempo transcurre hasta que empiece a salir el
aceite?

{{< details "Solución" >}}

El agua ocupa los $0{,}10\ \text{m}$ de abajo y el aceite, los
$0{,}50\ \text{m}$ de encima. Mientras sale agua, el aceite ejerce la misma
presión que una capa de agua de $(0{,}8)(0{,}50) = 0{,}40\ \text{m}$. Si $h$ es
la altura del agua, la rapidez de salida es

$$
v = \sqrt{2g(h + 0{,}40)}
$$

La rapidez con que baja el nivel es despreciable, porque la base es $1000$ veces
mayor que el orificio. Por la continuidad, $-S\,dh = s\,v\,dt$:

$$
t = \frac{S}{s\sqrt{2g}}\int_0^{0{,}10}\frac{dh}{\sqrt{h + 0{,}40}} = \frac{S}{s}\sqrt{\frac{2}{g}}\left(\sqrt{0{,}50} - \sqrt{0{,}40}\right)
$$

$$
t = (1000)(0{,}452)(0{,}0747) = 33{,}7\ \text{s}
$$

{{< /details >}}

## Problema 3

(3 puntos) Por una tubería cilíndrica horizontal de $6\ \text{cm}$ de radio y
$25\ \text{m}$ de longitud circula un líquido de densidad $1076\ \text{kg/m}^3$
y un coeficiente de viscosidad de $180\ \text{cP}$. Si tiene un caudal de
$1\ \text{l/s}$, calcule:

- **a)** el número de Reynolds;
- **b)** la pérdida de presión en el tubo;
- **c)** la potencia que consumiría una bomba si se hiciera circular ese caudal.

{{< details "Solución" >}}

**a)** La viscosidad es $\eta = 0{,}180\ \text{Pa·s}$ y la rapidez media es

$$
v = \frac{Q}{\pi r^2} = \frac{1{,}0\times10^{-3}}{\pi(0{,}06)^2} = 0{,}0884\ \text{m/s}
$$

$$
\text{Re} = \frac{\rho v(2r)}{\eta} = \frac{(1076)(0{,}0884)(0{,}12)}{0{,}180} = 63
$$

El flujo es laminar.

**b)** Por eso se aplica la ley de Poiseuille:

$$
\Delta p = \frac{8\eta LQ}{\pi r^4} = \frac{8(0{,}180)(25)(1{,}0\times10^{-3})}{\pi(0{,}06)^4} = 884\ \text{Pa}
$$

**c)** La potencia es

$$
P = Q\,\Delta p = (1{,}0\times10^{-3})(884) = 0{,}88\ \text{W}
$$

{{< /details >}}
