---
title: "Cálculo I: práctica calificada 1, 2020-I (forma A)"
layout: "exam"
exam: "Práctica calificada 1, forma A"
semester: "2020-I"
original: "https://drive.google.com/file/d/1EjYIsh1_5MlB7YoSk4aB5I8Kg_ir26of/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(5 puntos) En $\mathbb{R}$ se dan las relaciones

$$
R = \{(x, y) \mid y \ge x^2\}, \qquad S = \{(x, y) \mid x^2 + y^2 \le 1\}
$$

**a)** Grafique $R \cap S$.

**b)** Encuentre $R^{-1}$.

**c)** Encuentre $S^{-1}$.

**d)** Determine $\operatorname{Dom}(R \cap S)$.

{{< details "Solución" >}}

**a)** Es la parte del disco de radio 1 que queda sobre la parábola $y = x^2$.

{{< img src="relaciones.png" alt="Disco de radio 1 centrado en el origen y parábola y igual a x al cuadrado; la región entre la parábola y el arco superior está sombreada" >}}

**b)** La relación inversa intercambia las coordenadas de cada par:

$$
R^{-1} = \{(x, y) \mid x \ge y^2\}
$$

**c)** La condición $x^2 + y^2 \le 1$ no cambia al intercambiar $x$ con $y$.
Entonces $S^{-1} = S$.

**d)** La parábola corta a la circunferencia donde $y + y^2 = 1$, es decir, en
$y = \dfrac{\sqrt5 - 1}{2}$. Allí $x^2 = y$.

Si $|x|$ es menor o igual que la raíz cuadrada de ese número, el punto $(x,
x^2)$ está en las dos relaciones. Si es mayor, la parábola ya salió del disco y
no hay ningún $y$. Por lo tanto,

$$
\operatorname{Dom}(R \cap S) = \left[-\sqrt{\frac{\sqrt5 - 1}{2}},\ \sqrt{\frac{\sqrt5 - 1}{2}}\right] \approx [-0{,}786;\ 0{,}786]
$$

{{< /details >}}

## Problema 2

(5 puntos) Establezca el dominio, el rango y la gráfica de la siguiente función:

$$
f(x) = \begin{cases} 5 - x, & \text{si } -2 \lt x \lt 3 \\[2ex] x + \left[\!\left[\dfrac{2}{1 - x}\right]\!\right], & \text{si } 3 \le x \le 5 \end{cases}
$$

{{< details "Solución" >}}

Primero se simplifica el máximo entero. Para $3 \le x \le 5$, el cociente
$\dfrac{2}{1-x}$ crece desde $-1$ hasta $-\dfrac12$. Su máximo entero es siempre
$-1$, así que $f(x) = x - 1$ en ese tramo.

- El dominio es $\langle -2, 5]$.
- En $\langle -2, 3\rangle$, $5 - x$ toma los valores de $\langle 2, 7\rangle$.
- En $[3, 5]$, $x - 1$ toma los valores de $[2, 4]$.

El rango es la unión: $[2, 7\rangle$. Los dos tramos se unen en $(3, 2)$.

{{< img src="tramos.png" alt="Gráfica de f: recta que baja desde el punto abierto (-2, 7) hasta (3, 2) y recta que sube desde (3, 2) hasta (5, 4)" >}}

{{< /details >}}

## Problema 3

(5 puntos) Estudie el crecimiento y el decrecimiento de la siguiente función:

$$
f(x) = \begin{cases} x^2 - 2x, & \text{si } x \le 0 \\[2ex] \dfrac1x, & \text{si } 0 \lt x \lt 1 \\[2ex] \ln x, & \text{si } x \ge 1 \end{cases}
$$

{{< details "Solución" >}}

- Para $x \le 0$, $x^2 - 2x = (x-1)^2 - 1$ es una parábola con vértice en $x =
  1$. A la izquierda del vértice baja, así que $f$ es **decreciente** en
  $\langle -\infty, 0]$, desde $+\infty$ hasta $f(0) = 0$.

- Para $0 \lt x \lt 1$, $f'(x) = -1/x^2 \lt 0$ y $f$ es **decreciente**, desde
  $+\infty$ hasta acercarse a 1.

- Para $x \ge 1$, $f'(x) = 1/x \gt 0$ y $f$ es **creciente** en $[1,
  +\infty\rangle$, desde $f(1) = 0$.

La función no es decreciente en todo $\langle -\infty, 1\rangle$: al pasar por
$x = 0$ salta de 0 a valores muy grandes. Por ejemplo, $f(0) = 0$ y $f(0{,}5) =
2$.

{{< img src="crecimiento.png" alt="Gráfica de f: parábola que baja hasta el origen, hipérbola que baja entre 0 y 1, y logaritmo que sube desde (1, 0)" >}}

{{< /details >}}

## Problema 4

(5 puntos) Santiago pagó 22 000 dólares por un Jeep todoterreno. Suponga que el
valor del Jeep se deprecia a una tasa del 20 % al año. Por tanto, dentro de un
año el valor del Jeep será el 80 % de su valor actual, y así sucesivamente.

**a)** Modele la función correspondiente para cualquier momento dado.

**b)** Determine el valor inicial del Jeep.

**c)** ¿En cuánto está valorizado el Jeep después de haber transcurrido 6 años?

**d)** ¿Cuántos años deben transcurrir para que el Jeep tenga un valor de 396
dólares?

{{< details "Solución" >}}

**a)** Cada año el valor se multiplica por 0,8. Con $t$ en años,

$$
V(t) = 22\,000\,(0{,}8)^t, \qquad t \ge 0
$$

**b)** $V(0) = 22\,000$ dólares.

**c)** $V(6) = 22\,000\,(0{,}262144) \approx 5767$ dólares.

**d)** Se resuelve $22\,000\,(0{,}8)^t = 396$:

$$
t = \frac{\ln(396/22\,000)}{\ln 0{,}8} = \frac{\ln 0{,}018}{\ln 0{,}8} \approx 18{,}0
$$

Deben transcurrir unos 18 años.

{{< /details >}}
