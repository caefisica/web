---
title: "Electricidad y Magnetismo: examen final 2020-II"
layout: "exam"
exam: "Examen final"
semester: "2020-II"
original: "https://drive.google.com/file/d/1NqpxoYVIEkzk87bqbI_aCCohfT02QbK1/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

La figura muestra una porción de un potencial bidimensional ($E_z = 0$). Las
líneas de la cuadrícula tienen una separación de 1 mm en el campo real. Trazar
líneas de campo eléctrico y determinar de manera aproximada los valores para
$\vec E$ en coordenadas cartesianas en los puntos:

- a) $a$
- b) $b$
- c) $c$

{{< img src="mapa.png" alt="Equipotenciales de 102 a 112 voltios sobre una cuadrícula de 1 mm. El potencial crece hacia arriba. El punto a está sobre la curva de 104 V, b sobre la de 106 V y c entre las de 106 y 108 V" >}}

{{< details "Solución" >}}

Es el mismo problema de la
[práctica calificada 2, problema 5](../practica-2-2020-ii/#problema-5), donde
está el procedimiento. Las líneas de campo bajan y cortan a las equipotenciales
en ángulo recto:

{{< img src="mapa-campo.png" alt="El mismo mapa con ocho líneas de campo que bajan y cortan las equipotenciales en ángulo recto" >}}

Los valores aproximados, en kV/m, son

$$
\begin{aligned} \vec E_a &\approx -0{,}05\,\hat x-1{,}04\,\hat y\\ \vec E_b &\approx -0{,}65\,\hat x-0{,}72\,\hat y\\ \vec E_c &\approx -0{,}53\,\hat x-0{,}68\,\hat y \end{aligned}
$$

{{< /details >}}

## Problema 2

De la ley de Gauss, el campo eléctrico creado por una línea cargada
uniformemente es:

$$
\vec E = \left(\frac{\lambda}{2\pi\varepsilon_0r}\right)\hat r
$$

donde $\hat r$ es un vector unitario que apunta radialmente hacia fuera,
alejándose de la línea cargada, y $\lambda$ es la densidad de carga lineal a lo
largo de la línea. Encontrar una expresión para la diferencia de potencial entre
$r = r_1$ y $r = r_2$.

{{< details "Solución" >}}

La diferencia de potencial es la integral de línea del campo. Como $\vec E$ es
radial, basta integrar en $r$:

$$
V(r_2)-V(r_1) = -\int_{r_1}^{r_2}\vec E\cdot d\vec r = -\frac{\lambda}{2\pi\varepsilon_0}\int_{r_1}^{r_2}\frac{dr}{r}
$$

Entonces

$$
V(r_1)-V(r_2) = \frac{\lambda}{2\pi\varepsilon_0}\ln\frac{r_2}{r_1}
$$

Si $\lambda>0$ y $r_2>r_1$, el punto más cercano a la línea tiene el potencial
mayor. No se puede tomar $V = 0$ en el infinito, porque el logaritmo diverge.

{{< /details >}}

## Problema 3

Los puntos $a$ y $b$ se encuentran conectados a una batería de 12 V. Si todas
las capacidades están expresadas en µF, encontrar la capacitancia equivalente
del circuito entre $a$ y $b$ y la carga en el capacitor de 30 µF.

{{< img src="red.png" alt="Red de condensadores entre a y b con capacidades de 8, 6, 1, 5, 2, 0,5, 15, 0,5 y 30 microfaradios" >}}

{{< details "Solución" >}}

La red se reduce desde la derecha hacia los terminales.

1. Los dos condensadores de 0,5 µF están en serie: 0,25 µF. Ese grupo está en
   paralelo con el de 2 µF: 2,25 µF.
2. El resultado está en serie con el de 8 µF: $\dfrac{8\cdot2{,}25}{8+2{,}25} =
   1{,}756$ µF.
3. En paralelo con el de 1 µF, el de la diagonal: 2,756 µF.
4. Los de 5 µF y 15 µF están en paralelo: 20 µF. En serie con lo anterior:
   $\dfrac{2{,}756\cdot20}{2{,}756+20} = 2{,}422$ µF.
5. En paralelo con el de 6 µF: 8,422 µF.
6. En serie con el de 30 µF:

$$
C_{ab} = \frac{8{,}422\cdot30}{8{,}422+30} = 6{,}58\ \text{μF}
$$

El condensador de 30 µF está en serie con todo el resto, así que lleva toda la
carga de la batería:

$$
Q_{30} = C_{ab}V = (6{,}58\ \text{μF})(12\ \text{V}) = 78{,}9\ \text{μC}
$$

{{< /details >}}

## Problema 4

Se tiene un condensador plano cuyas placas tienen longitud $L$, ancho $a$, y
separación entre placas $d$, relleno con un bloque de dieléctrico de constante
$\kappa$. Determinar la fuerza que se opone a que se extraiga el bloque cuando
solo quede una longitud $x$ de dieléctrico entre las placas, en los casos en
que:

- (a) las placas del condensador se mantienen a una diferencia de potencial
  constante $V$ por medio de una batería.
- (b) se ha introducido una carga $Q$ en el condensador y se ha aislado
  posteriormente.

{{< img src="dielectrico.png" alt="Bloque de dieléctrico que sobresale por la izquierda de un condensador plano, con una longitud x entre las placas. En (a) hay una batería V conectada. En (b) las placas tienen cargas +Q y -Q" >}}

{{< details "Solución" >}}

**Capacidad.** El condensador equivale a dos en paralelo: uno de longitud $x$
con dieléctrico y otro de longitud $L-x$ vacío:

$$
C(x) = \frac{\varepsilon_0a}{d}\left[\kappa x+(L-x)\right] = \frac{\varepsilon_0a}{d}\left[L+(\kappa-1)x\right]
$$

$$
\frac{dC}{dx} = \frac{\varepsilon_0a(\kappa-1)}{d}
$$

**(a) Potencial constante.** Cuando $x$ crece $dx$, la batería entrega la
energía $V\,dQ = V^2dC$. La energía del condensador sube solo $\frac12V^2dC$. La
otra mitad es el trabajo de la fuerza eléctrica:

$$
F = \frac12V^2\frac{dC}{dx} = \frac{\varepsilon_0a(\kappa-1)V^2}{2d}
$$

**(b) Carga constante.** El condensador está aislado y el trabajo sale de su
energía $U = Q^2/(2C)$:

$$
F = -\frac{dU}{dx} = \frac{Q^2}{2C^2}\frac{dC}{dx}
$$

$$
F = \frac{Q^2d\,(\kappa-1)}{2\varepsilon_0a\left[L+(\kappa-1)x\right]^2}
$$

En los dos casos $F$ es positiva: tira del bloque hacia dentro y se opone a que
se extraiga. En (a) no depende de $x$. En (b) aumenta a medida que sale el
bloque.

{{< /details >}}

## Problema 5

En la figura, las resistencias son $R_1 = 1$ Ω, $R_2 = 2$ Ω y las fem ideales
$\varepsilon_1 = 2$ V, $\varepsilon_2 = \varepsilon_3 = 4$ V. Calcular:

- a) Intensidad y dirección de la corriente en la batería 1.
- b) Intensidad y dirección de la corriente en la batería 2.
- c) Intensidad y dirección de la corriente en la batería 3.
- d) La diferencia de potencial $V_a-V_b$.

{{< img src="circuito.png" alt="Tres ramas entre a, arriba, y b, abajo. La izquierda tiene dos resistencias R1 y la fem 1, la central R2 y la fem 2, y la derecha dos resistencias R1 y la fem 3. Las tres fem tienen el terminal positivo arriba" >}}

{{< details "Solución" >}}

Las tres ramas unen $b$ con $a$, y cada una tiene 2 Ω en total: $R_1+R_1$ a los
lados y $R_2$ en el centro. Conviene empezar por la parte d).

**d)** Sea $V_{ab} = V_a-V_b$ y sean $I_1$, $I_2$, $I_3$ las corrientes que
suben por cada rama. Entonces $I_j = (\varepsilon_j-V_{ab})/2$. En el nudo $a$
la suma es cero:

$$
\frac{2-V_{ab}}{2}+\frac{4-V_{ab}}{2}+\frac{4-V_{ab}}{2} = 0
$$

$$
V_a-V_b = \frac{10}{3} = 3{,}33\ \text{V}
$$

**a)** $I_1 = (2-3{,}33)/2 = -0{,}67$ A. El signo indica que la corriente
**baja** por la batería 1: entra por su terminal positivo y la carga.

**b)** $I_2 = (4-3{,}33)/2 = 0{,}33$ A, hacia arriba.

**c)** $I_3 = (4-3{,}33)/2 = 0{,}33$ A, hacia arriba.

Las corrientes de las baterías 2 y 3 se juntan en $a$ y suman los 0,67 A que
bajan por la batería 1.

{{< /details >}}
