---
title: "Física Computacional I: examen parcial 2020-I (Arbañil)"
layout: "exam"
exam: "Examen parcial (Arbañil)"
semester: "2020-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1PhRd5c14rfgBmPW0Ws1UalgqrNNMezIZ/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

**Interpolaciones.** Utilizar los métodos de Lagrange y de Newton hacia adelante
para hallar el valor de $y(10)$ (5-5 puntos):

| $x$ | 5   | 6   | 9   | 11  |
| --- | --- | --- | --- | --- |
| $y$ | 12  | 13  | 14  | 16  |

{{< details "Solución" >}}

**Lagrange.** Con cuatro puntos, $P(x)=\sum_i y_iL_i(x)$, donde cada $L_i$ vale
1 en $x_i$ y 0 en los demás puntos. En $x=10$:

$$
L_0=\frac{(10-6)(10-9)(10-11)}{(5-6)(5-9)(5-11)}=\frac{-4}{-24}=\frac16
$$

$$
L_1=\frac{(10-5)(10-9)(10-11)}{(6-5)(6-9)(6-11)}=\frac{-5}{15}=-\frac13
$$

$$
L_2=\frac{(10-5)(10-6)(10-11)}{(9-5)(9-6)(9-11)}=\frac{-20}{-24}=\frac56
$$

$$
L_3=\frac{(10-5)(10-6)(10-9)}{(11-5)(11-6)(11-9)}=\frac{20}{60}=\frac13
$$

La suma de los cuatro es 1, como debe ser. Entonces:

$$
y(10)=\frac{12}{6}-\frac{13}{3}+\frac{5\cdot14}{6}+\frac{16}{3}=\frac{44}{3}\approx14{,}667
$$

**Newton hacia adelante.** Los valores de $x$ no están igualmente espaciados,
así que se usan diferencias divididas, empezando por el primer punto:

| $x$ | $y$ | Primera | Segunda | Tercera |
| --- | --- | ------- | ------- | ------- |
| 5   | 12  | $1$     | $-1/6$  | $1/20$  |
| 6   | 13  | $1/3$   | $2/15$  |         |
| 9   | 14  | $1$     |         |         |
| 11  | 16  |         |         |         |

Los coeficientes son los de la primera fila:

$$
P(x)=12+(x-5)-\frac{(x-5)(x-6)}{6}+\frac{(x-5)(x-6)(x-9)}{20}
$$

$$
P(10)=12+5-\frac{20}{6}+\frac{20}{20}=\frac{44}{3}\approx14{,}667
$$

Los dos métodos coinciden porque el polinomio de grado 3 que pasa por cuatro
puntos es único.

{{< /details >}}

## Problema 2

**Raíces de polinomio.** Dado el siguiente polinomio (4-3-3 puntos):

$$
f(x)=x^3-\frac7x+2,\qquad x\gt0
$$

- a) Muestre que $f(x)$ tiene una raíz $\alpha$ entre 1,4 y 1,5.
- b) Comenzando desde el intervalo $[1{,}4,\ 1{,}5]$, use dos veces el método de
  la bisección para encontrar un intervalo de ancho 0,025 que contenga $\alpha$.
- c) Tomando 1,45 como una primera aproximación a $\alpha$, aplique una vez el
  proceso de Newton-Raphson a $f(x)$ para obtener una segunda aproximación. Dé
  su respuesta con tres decimales.

**Nota:** por el término $7/x$, $f$ no es un polinomio. Eso no cambia los
métodos, porque $f$ es continua y derivable para $x\gt0$.

{{< details "Solución" >}}

**a)** Se evalúa la función en los extremos:

$$
f(1{,}4)=2{,}744-5+2=-0{,}256,\qquad f(1{,}5)=3{,}375-4{,}6667+2=0{,}7083
$$

La función es continua en $[1{,}4,\ 1{,}5]$ y cambia de signo, así que tiene una
raíz en ese intervalo. Además $f'(x)=3x^2+7/x^2\gt0$, de modo que la raíz es
única.

**b)** Cada bisección divide el intervalo en dos y conserva la mitad donde $f$
cambia de signo:

| Paso | Intervalo          | Punto medio | $f$ en el punto medio | Nuevo intervalo      |
| ---- | ------------------ | ----------- | --------------------- | -------------------- |
| 1    | $[1{,}4,\ 1{,}5]$  | 1,45        | $0{,}2210$            | $[1{,}4,\ 1{,}45]$   |
| 2    | $[1{,}4,\ 1{,}45]$ | 1,425       | $-0{,}0186$           | $[1{,}425,\ 1{,}45]$ |

El intervalo pedido es $[1{,}425,\ 1{,}45]$, de ancho 0,025.

**c)** Con $f(1{,}45)=0{,}2210$ y $f'(1{,}45)=6{,}3075+3{,}3294=9{,}6369$:

$$
x_1=1{,}45-\frac{0{,}2210}{9{,}6369}\approx1{,}427
$$

La raíz es $\alpha=1{,}42695\ldots$, así que un solo paso ya da los tres
decimales correctos.

{{< /details >}}
