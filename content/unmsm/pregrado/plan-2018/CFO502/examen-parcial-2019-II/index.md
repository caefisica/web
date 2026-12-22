---
title: "Física Computacional II: examen parcial 2019-II"
layout: "exam"
exam: "Examen parcial"
semester: "2019-II"
author: "chachi-rojas-ayala"
original: "https://drive.google.com/file/d/1ho3_ScQinf_n-B__Qfs9WEQDhVYPOZ6n/view"
date: 2026-12-22
draft: false
math: true
---

Fecha: 24 de octubre de 2019. El examen lleva el título "Examen parcial Análisis
Numérico". Observaciones de la hoja:

- Las respuestas a los problemas se deben presentar en un documento PDF.
- En la solución a cada pregunta se debe explicar la metodología que se utiliza.
- Se tomará en cuenta el análisis de errores (gráficos).
- Deben poner el código fuente como anexo, para poder compilarlo y verificar las
  respuestas.

## Problema 1

(Problema de la tabla en el pasillo) En una construcción, dos pasillos con
anchos $w_1 = 9$ pies y $w_2 = 7$ pies se intersecan y se encuentran a un ángulo
$\alpha = 125^\circ$, como se muestra:

{{< img src="pasillos.png" alt="Dos pasillos de anchos w1 y w2 que se unen en una esquina de ángulo α. La tabla toca la esquina interior y las dos paredes exteriores, con ángulos β y γ, y queda dividida en los tramos l1 y l2" >}}

Suponiendo una situación bidimensional, ¿cuál es la tabla más larga que puede
girar? Ignore el espesor de la tabla. La relación entre los ángulos $\theta$ y
la longitud de la tabla $l = l_1 + l_2$ es $l_1 = w_1\csc(\beta)$, $l_2 =
w_2\csc(\gamma)$, $\beta = \pi-\alpha$ y $l = w_1\csc(\pi-\alpha-\gamma) +
w_2\csc(\gamma)$. La longitud máxima de la tabla que puede girar se encuentra al
minimizar $l$ como una función de $\gamma$.

**Nota:** la hoja dice $\beta=\pi-\alpha$, pero la fórmula de $l$ usa
$\beta=\pi-\alpha-\gamma$, que es la relación correcta: los tres ángulos en la
esquina interior suman $\pi$.

{{< details "Solución" >}}

Para cada ángulo $\gamma$, $l(\gamma)$ es la longitud del segmento que toca las
dos paredes exteriores y la esquina interior. Al girar, la tabla pasa por todos
los ángulos, así que debe caber en el más estrecho. Por eso la tabla más larga
mide el mínimo de $l(\gamma)$.

En el mínimo la derivada se anula:

$$
\frac{dl}{d\gamma} = w_1\csc\beta\cot\beta - w_2\csc\gamma\cot\gamma = 0, \qquad \beta = 55^\circ-\gamma
$$

La función $l$ crece sin límite cuando $\gamma\to0$ y cuando
$\gamma\to55^\circ$, de modo que hay un mínimo entre los dos extremos. Este
programa lo busca:

```python
import numpy as np
from scipy.optimize import minimize_scalar

w1, w2, alfa = 9.0, 7.0, np.radians(125)

def largo(gamma):
    return w1 / np.sin(np.pi - alfa - gamma) + w2 / np.sin(gamma)

r = minimize_scalar(largo, bounds=(0.05, np.pi - alfa - 0.05), method="bounded")
print(np.degrees(r.x), r.fun)
```

El resultado es $\gamma = 25{,}85^\circ$ y $\beta = 29{,}15^\circ$. La tabla más
larga que puede girar mide

$$
l = 34{,}53\ \text{pies}
$$

{{< /details >}}

## Problema 2

Un automóvil con masa $M = 5400$ kg se mueve a una velocidad de 30 m/seg. El
motor se apaga súbitamente a los $t = 0$ seg. Suponga que la ecuación de
movimiento después de $t = 0$ está dada por

$$
5400\,\nu\frac{d\nu}{dx} = -8{,}276\,\nu^2 - 2000
$$

donde $\nu = \nu(t)$ es la velocidad (m/seg) del automóvil al tiempo $t$. El
lado izquierdo representa $M\nu(d\nu/dx)$. El primer término del lado derecho es
la fuerza aerodinámica y el segundo término es la resistencia de las llantas al
rodaje. Calcule la distancia que recorre el auto hasta que la velocidad se
reduce a 15 m/seg. Utilice la regla de Simpson.

{{< details "Solución" >}}

Se despeja $dx$ y se integra desde $\nu=30$ hasta $\nu=15$. El signo menos
invierte los límites:

$$
x = \int_{15}^{30}\frac{5400\,\nu}{8{,}276\,\nu^2+2000}\,d\nu
$$

```python
def simpson(f, a, b, n):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3

def f(v):
    return 5400 * v / (8.276 * v**2 + 2000)

for n in (2, 4, 10, 20):
    print(n, simpson(f, 15, 30, n))
```

La integral también tiene solución exacta, que sirve para medir el error:

$$
x = \frac{5400}{2(8{,}276)}\ln\frac{8{,}276(30)^2+2000}{8{,}276(15)^2+2000} = 291{,}8696\ \text{m}
$$

| Intervalos | Simpson (m) | Error (m)        |
| ---------- | ----------- | ---------------- |
| 2          | 291,5901    | 0,2795           |
| 4          | 291,8509    | 0,0187           |
| 10         | 291,8691    | 0,0005           |
| 20         | 291,8696    | menor que 0,0001 |

Al pasar de 2 a 4 intervalos el error baja unas 15 veces, como corresponde a un
método de orden 4. El auto recorre 291,87 m.

{{< /details >}}

## Problema 3

Escriba una tabla de diferencias divididas para la siguiente tabla de valores.

| $T$ (°C) | $\mu$, viscosidad del agua (N·s/m²) × 10⁻³ |
| -------- | ------------------------------------------ |
| 0        | 1,792                                      |
| 10       | 1,308                                      |
| 30       | 0,801                                      |
| 50       | 0,549                                      |
| 70       | 0,406                                      |
| 90       | 0,317                                      |
| 100      | 0,284                                      |

Obtenga los polinomios de interpolación ajustados a los siguientes puntos del
cuadro, con $i = 2, 3, 4$ y $i = 0, 1, 2, 3$.

{{< details "Solución" >}}

Cada diferencia dividida se obtiene de las dos anteriores:

$$
f[x_i,\dots,x_{i+k}] = \frac{f[x_{i+1},\dots,x_{i+k}]-f[x_i,\dots,x_{i+k-1}]}{x_{i+k}-x_i}
$$

La fila $i$ contiene las diferencias que empiezan en $T_i$.

| $i$ | $T_i$ | $\mu_i$ | Orden 1  | Orden 2                 | Orden 3                  | Orden 4                 | Orden 5                   | Orden 6                  |
| --- | ----- | ------- | -------- | ----------------------- | ------------------------ | ----------------------- | ------------------------- | ------------------------ |
| 0   | 0     | 1,792   | −0,0484  | $7{,}6833\times10^{-4}$ | $-8{,}9917\times10^{-6}$ | $8{,}5\times10^{-8}$    | $-6{,}8113\times10^{-10}$ | $5{,}0711\times10^{-12}$ |
| 1   | 10    | 1,308   | −0,02535 | $3{,}1875\times10^{-4}$ | $-3{,}0417\times10^{-6}$ | $2{,}3698\times10^{-8}$ | $-1{,}7402\times10^{-10}$ |                          |
| 2   | 30    | 0,801   | −0,0126  | $1{,}3625\times10^{-4}$ | $-1{,}1458\times10^{-6}$ | $8{,}0357\times10^{-9}$ |                           |                          |
| 3   | 50    | 0,549   | −0,00715 | $6{,}75\times10^{-5}$   | $-5{,}8333\times10^{-7}$ |                         |                           |                          |
| 4   | 70    | 0,406   | −0,00445 | $3{,}8333\times10^{-5}$ |                          |                         |                           |                          |
| 5   | 90    | 0,317   | −0,0033  |                         |                          |                         |                           |                          |
| 6   | 100   | 0,284   |          |                         |                          |                         |                           |                          |

**Puntos $i=2,3,4$.** Se usan los tres primeros valores de la fila 2:

$$
p(T) = 0{,}801-0{,}0126(T-30)+1{,}3625\times10^{-4}(T-30)(T-50)
$$

$$
p(T) = 1{,}383375-0{,}0235\,T+1{,}3625\times10^{-4}\,T^2
$$

**Puntos $i=0,1,2,3$.** Se usan los cuatro primeros valores de la fila 0:

$$
p(T) = 1{,}792-0{,}0484\,T+7{,}6833\times10^{-4}\,T(T-10)-8{,}9917\times10^{-6}\,T(T-10)(T-30)
$$

$$
p(T) = 1{,}792-0{,}0587808\,T+1{,}128\times10^{-3}\,T^2-8{,}9917\times10^{-6}\,T^3
$$

Los dos polinomios dan $\mu$ en unidades de $1\times10^{-3}$ N·s/m², con $T$ en
°C.

{{< /details >}}

## Problema 4

Resuelva los siguientes sistemas utilizando cualquier esquema o método numérico.
Para la figura 2, $V = 5{,}5$ volts.

**Figura 2:**

{{< img src="circuito-2.png" alt="Circuito con una fuente V entre A y G. Resistencias: AB 2 Ω, BF 5 Ω, BC 3 Ω, CE 2 Ω, CD 2 Ω, DE 1 Ω, EF 4 Ω y FG 3 Ω. Corrientes i1 en AB y FG, i2 en BF, i3 en BC y EF, i4 en CE, i5 en CD y DE" >}}

**Figura 3:**

{{< img src="circuito-3.png" alt="Fuente de 300 volts en serie con 7 Ω, conectada a un puente. Brazos superiores de 2 Ω y 5 Ω, centrales de 4 Ω y 1 Ω, inferiores de 6 Ω y 11 Ω, y 9 Ω del centro al nodo inferior. Corrientes de malla x1, x2, x3 y x4 en sentido horario" >}}

{{< details "Solución" >}}

**Figura 2.** Se aplica la ley de nodos en B y C, y la ley de mallas en ABFG,
BCEF y CDE:

$$
\begin{aligned} i_1-i_2-i_3 &= 0\\ i_3-i_4-i_5 &= 0\\ 5i_1+5i_2 &= 5{,}5\\ -5i_2+7i_3+2i_4 &= 0\\ -2i_4+3i_5 &= 0 \end{aligned}
$$

**Figura 3.** Cada ecuación es la suma de voltajes de una malla. Una resistencia
compartida lleva la diferencia de las dos corrientes:

$$
\begin{aligned} 15x_1-2x_2-6x_3 &= 300\\ -2x_1+12x_2-4x_3-x_4 &= 0\\ -6x_1-4x_2+19x_3-9x_4 &= 0\\ -x_2-9x_3+21x_4 &= 0 \end{aligned}
$$

Los dos sistemas se resuelven por eliminación gaussiana con pivoteo, que es lo
que hace `np.linalg.solve`:

```python
import numpy as np

A = [[1, -1, -1, 0, 0], [0, 0, 1, -1, -1], [5, 5, 0, 0, 0],
     [0, -5, 7, 2, 0], [0, 0, 0, -2, 3]]
print(np.linalg.solve(A, [0, 0, 5.5, 0, 0]))

B = [[15, -2, -6, 0], [-2, 12, -4, -1], [-6, -4, 19, -9], [0, -1, -9, 21]]
print(np.linalg.solve(B, [300, 0, 0, 0]))
```

Las corrientes, en amperios, son:

- Figura 2: $i_1=0{,}6785$, $i_2=0{,}4215$, $i_3=0{,}2570$, $i_4=0{,}1542$ e
  $i_5=0{,}1028$.
- Figura 3: $x_1=26{,}549$, $x_2=9{,}354$, $x_3=13{,}255$ y $x_4=6{,}126$.

{{< /details >}}
