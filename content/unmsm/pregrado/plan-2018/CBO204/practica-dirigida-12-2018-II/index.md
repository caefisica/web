---
title: "Cálculo II: práctica dirigida 12, 2018-II"
layout: "exam"
exam: "Práctica dirigida 12"
semester: "2018-II"
original: "https://drive.google.com/file/d/1zRmWug3GhoSN8o2R_e7ceNazAx4T1Nto/view"
date: 2026-12-22
draft: false
math: true
---

Tema: integración numérica. Método de Simpson y método del trapecio.

La hoja tiene tres partes. Los problemas 3 a 7 son los incisos a) a e) de la
parte III.

## Problema 1

Calcule usando el método del trapecio.

1. $\int_1^3 \frac{1}{x}\,dx$, $\;n = 4$
2. $\int_0^1 \frac{1}{x+1}\,dx$, $\;n = 3$
3. $\int_0^1 \sqrt{1+x^2}\,dx$, $\;n = 3$
4. $\int_0^2 e^{x^2}\,dx$, $\;n = 3$
5. $\int_2^7 (e^x+1)\,dx$, $\;n = 8$
6. $\int_0^1 \frac{1}{x-1}\,dx$, $\;n = 2$
7. $\int_0^3 \sqrt{1+x}\,dx$, $\;n = 2$
8. $\int_0^2 (\ln|x|+1)\,dx$, $\;n = 4$

**Nota:** en la 6 y la 8 el integrando no está definido en un extremo, y el
método del trapecio no se puede aplicar.

{{< details "Solución" >}}

Con $h = \frac{b-a}{n}$ y $x_i = a + ih$, la regla es

$$
T_n = \frac{h}{2}\left[f(x_0) + 2f(x_1) + \dots + 2f(x_{n-1}) + f(x_n)\right]
$$

Por ejemplo, en la 1, $h = \frac{1}{2}$ y

$$
T_4 = \frac{1}{4}\left[1 + 2 \cdot \frac{2}{3} + 2 \cdot \frac{1}{2} + 2 \cdot \frac{2}{5} + \frac{1}{3}\right] = \frac{67}{60}
$$

| Integral | Trapecio | Valor más preciso |
| -------- | -------- | ----------------- |
| 1        | 1,1167   | 1,0986            |
| 2        | 0,7000   | 0,6931            |
| 3        | 1,1543   | 1,1478            |
| 4        | 23,517   | 16,453            |
| 5        | 1129,5   | 1094,2            |
| 7        | 4,6217   | 4,6667            |

En la 4 y la 5 el error es grande porque la función crece muy rápido y los
intervalos son anchos.

En la 6, la función no está definida en $x = 1$ y la integral diverge. No tiene
un valor que aproximar.

En la 8, la función no está definida en $x = 0$, pero la integral impropia
converge. Su valor exacto es

$$
\int_0^2 (\ln x+1)\,dx = \left[x\ln x\right]_0^2 = 2\ln 2 \approx 1{,}386
$$

{{< /details >}}

## Problema 2

Calcule usando el método de Simpson.

1. $\int_{\pi/2}^{3\pi/2} \frac{\operatorname{sen} x}{x}\,dx$, $\;n = 6$
2. $\int_0^2 \sqrt{1+x^4}\,dx$, $\;n = 6$
3. $\int_0^{1{,}8} \sqrt{1+x^3}\,dx$, $\;n = 4$
4. $\int_0^1 \sqrt[3]{1-x^2}\,dx$, $\;n = 4$
5. $\int_0^2 \frac{dx}{\sqrt{1+x^3}}$, $\;n = 8$
6. $\int_0^{\pi/2} \sqrt{\operatorname{sen} x}\,dx$, $\;n = 6$

**Nota:** la hoja dice «método del precio». El tema de la práctica indica que es
el método de Simpson.

{{< details "Solución" >}}

Con $n$ par y $h = \frac{b-a}{n}$, la regla es

$$
S_n = \frac{h}{3}\left[f(x_0) + 4f(x_1) + 2f(x_2) + 4f(x_3) + \dots + 4f(x_{n-1}) + f(x_n)\right]
$$

| Integral | Simpson | Valor más preciso |
| -------- | ------- | ----------------- |
| 1        | 0,2375  | 0,2376            |
| 2        | 3,6535  | 3,6535            |
| 3        | 2,6794  | 2,6804            |
| 4        | 0,8140  | 0,8413            |
| 5        | 1,4022  | 1,4022            |
| 6        | 1,1873  | 1,1981            |

La 4 y la 6 son las menos precisas. En un extremo, la derivada de la función no
está acotada.

{{< /details >}}

## Problema 3

Aproxime $\int_0^\pi \operatorname{sen} x\,dx$ con tres cifras decimales
mediante la regla del trapecio y la de Simpson con $n = 6$. Luego compare los
resultados obtenidos y deduzca qué método da una mejor aproximación.

{{< details "Solución" >}}

Con $h = \frac{\pi}{6}$, los valores de la función son $0$, $\frac{1}{2}$,
$\frac{\sqrt{3}}{2}$, $1$, $\frac{\sqrt{3}}{2}$, $\frac{1}{2}$ y $0$.

$$
T_6 = \frac{\pi}{6}\left(2+\sqrt{3}\right) \approx 1{,}954
$$

$$
S_6 = \frac{\pi}{18}\left(8+2\sqrt{3}\right) \approx 2{,}001
$$

El valor exacto es 2. El error del trapecio es cercano a $0{,}046$ y el de
Simpson a $0{,}001$. Simpson da la mejor aproximación.

{{< /details >}}

## Problema 4

Un terreno está entre una valla recta y un río. A distancias $x$ de uno de los
extremos de la valla, la anchura $y$ del terreno, medida en yardas, resulta ser
como sigue:

| $x$ | 0   | 20  | 40  | 60  | 80  | 100 | 120 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| $y$ | 0   | 22  | 41  | 53  | 38  | 17  | 0   |

Aproxime el área por la regla de Simpson.

{{< details "Solución" >}}

Con $h = 20$,

$$
S_6 = \frac{20}{3}\left[0 + 4(22) + 2(41) + 4(53) + 2(38) + 4(17) + 0\right] = \frac{20 \cdot 526}{3} \approx 3507
$$

El área es de unas 3507 yardas cuadradas.

{{< /details >}}

## Problema 5

Use la regla de Simpson para hallar:

- El área bajo la curva determinada por los datos de la tabla adjunta.
- El volumen generado al hacer girar esa área en torno al eje $x$.

| $x$ | 1   | 2   | 3   | 4   | 5   |
| --- | --- | --- | --- | --- | --- |
| $y$ | 0   | 22  | 41  | 53  | 38  |

{{< details "Solución" >}}

Con $h = 1$, el área es

$$
A \approx \frac{1}{3}\left[0 + 4(22) + 2(41) + 4(53) + 38\right] = \frac{420}{3} = 140
$$

El volumen es $V = \pi\int_1^5 y^2\,dx$. Se aplica la regla a los cuadrados:

$$
V \approx \frac{\pi}{3}\left[0 + 4(484) + 2(1681) + 4(2809) + 1444\right] = \frac{17\,978\,\pi}{3} \approx 18\,827
$$

{{< /details >}}

## Problema 6

Demuestre que el valor exacto de la integral $\int_0^1 4\sqrt{1-x^2}\,dx$ es
$\pi$ interpretándola como la medida del área de una región. Luego calcule con
tres cifras decimales el valor aproximado de la integral mediante la regla del
trapecio con $n = 6$ y compare el resultado con el valor exacto.

{{< details "Solución" >}}

La gráfica de $y = \sqrt{1-x^2}$ con $0 \le x \le 1$ es un cuarto de la
circunferencia de radio 1. El área debajo de ella es $\frac{\pi}{4}$, y cuatro
veces esa área es $\pi$.

Con $h = \frac{1}{6}$ y $f(x) = 4\sqrt{1-x^2}$,

$$
T_6 = \frac{1}{12}\left[4 + 2\sum_{i=1}^{5} 4\sqrt{1-\frac{i^2}{36}} + 0\right] \approx 3{,}062
$$

El error es cercano a $0{,}080$. El resultado es menor que $\pi$ porque la curva
es cóncava hacia abajo y los trapecios quedan debajo de ella.

{{< /details >}}

## Problema 7

Aproxime el área de la región sombreada, por el método de Simpson, de la
siguiente figura:

{{< img src="region.png" alt="Región sombreada entre el eje x y una curva que pasa por los puntos (1; 2,9), (2; 1,8), (3; 2,4), (4; 2,6), (5; 1,3), (6; 1,2), (7; 2,1), (8; 0,9) y (9; 0,4)." >}}

{{< details "Solución" >}}

Hay ocho intervalos de ancho $h = 1$:

$$
S_8 = \frac{1}{3}\left[2{,}9 + 4(1{,}8 + 2{,}6 + 1{,}2 + 0{,}9) + 2(2{,}4 + 1{,}3 + 2{,}1) + 0{,}4\right]
$$

$$
S_8 = \frac{40{,}9}{3} \approx 13{,}63
$$

{{< /details >}}
