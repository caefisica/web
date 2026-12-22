---
title: "Física Computacional II: examen final 2020-I"
layout: "exam"
exam: "Examen final"
semester: "2020-I"
author: "justo-rojas-tapia"
original: "https://drive.google.com/file/d/1WkbLRXkPeAbTmI8PX24dMPjneXc9dR4t/view"
date: 2026-12-22
draft: false
math: true
---

La hoja lleva el título "Segundo examen parcial". Los puntos de cada parte van
entre paréntesis.

## Problema 1

Considere la integral definida

$$
I = \int_0^2 e^{-x^2}\,dx \tag{1}
$$

a) (3p) Escriba un programa en Fortran o Python que estime mediante el método
Monte Carlo, usando números pseudoaleatorios distribuidos uniformemente en el
intervalo $[a,b]$, la integral

$$
I_N = \int_a^b f(x)\,dx \tag{2}
$$

El programa debe también permitir hallar la varianza y la desviación estándar
$\sigma$.

b) (2p) Aplique el programa elaborado para calcular la integral (1) con $N =
10000$ y presente el valor estimado con las cifras significativas obtenidas.

c) (3p) Escriba un programa que genere 10000 números pseudoaleatorios
distribuidos de acuerdo a

$$
p(x) = \begin{cases} Ae^{-x} & \text{si } 0\le x\le1\\ 0 & \text{en otros casos} \end{cases} \tag{3}
$$

con el método de inversión o transformación, y que calcule la frecuencia
relativa (histograma) de cuentas en cada uno de los 10 bines en los que se
divide el intervalo total. Presente el histograma de la distribución.

d) (4p) Modifique el programa elaborado en el punto a) de tal manera que calcule
la integral (1) con el método Monte Carlo usando muestreo por importancia con
los números pseudoaleatorios distribuidos de acuerdo a (3) y generados con el
método de transformación.

e) (3p) Ejecute el programa del punto anterior con $N = 10000$ y presente el
valor de la integral con los números significativos obtenidos. ¿En qué
porcentaje aumenta o se reduce la varianza en comparación con los resultados del
punto b)?

**Nota:** la distribución (3) solo cubre $[0,1]$, pero la integral (1) va
hasta 2. Con (3) tal como está no se toma ningún punto en $(1,2]$, y el programa
daría la integral de 0 a 1, que es 0,7468. En las partes d) y e) la solución usa
la misma forma $Ae^{-x}$, normalizada en $[0,2]$.

{{< details "Solución" >}}

Un solo programa resuelve todas las partes:

```python
import numpy as np

rng = np.random.default_rng(1)

def f(x):
    return np.exp(-(x**2))

def resumen(nombre, s):
    print(nombre, s.mean(), "var", s.var(), "sigma", s.std(),
          "error", s.std() / np.sqrt(len(s)))

def uniforme(f, a, b, N):
    return (b - a) * f(a + (b - a) * rng.random(N))

def exponencial(b, N):
    A = 1 / (1 - np.exp(-b))
    return A, -np.log(1 - rng.random(N) / A)

N = 10000
resumen("uniforme", uniforme(f, 0, 2, N))

A, x = exponencial(1, N)
print("frecuencias", np.histogram(x, bins=10, range=(0, 1))[0] / N)

A, x = exponencial(2, N)
resumen("importancia", f(x) / (A * np.exp(-x)))
```

a) Con $x_i$ uniforme en $[a,b]$, cada muestra es $s_i=(b-a)f(x_i)$. La integral
es el promedio de las $s_i$, $\sigma^2$ es su varianza y el error del promedio
es $\sigma/\sqrt N$.

b) El programa da $\sigma^2=0{,}477$, $\sigma=0{,}691$ y un error de 0,007. Por
eso solo se escriben tres decimales:

$$
I = 0{,}878\pm0{,}007
$$

El valor exacto es 0,8821.

c) La normalización en $[0,1]$ da $A=1/(1-e^{-1})=1{,}582$. La función acumulada
es $r=A(1-e^{-x})$. Al despejar $x$ se obtiene la transformación

$$
x = -\ln\left(1-\frac rA\right)
$$

con $r$ uniforme en $[0,1]$. La tabla compara la frecuencia de cada bin con la
probabilidad teórica $A(e^{-x_1}-e^{-x_2})$:

| Bin       | Frecuencia | Teoría |
| --------- | ---------- | ------ |
| 0,0 a 0,1 | 0,1544     | 0,1505 |
| 0,1 a 0,2 | 0,1389     | 0,1362 |
| 0,2 a 0,3 | 0,1277     | 0,1233 |
| 0,3 a 0,4 | 0,1052     | 0,1115 |
| 0,4 a 0,5 | 0,1035     | 0,1009 |
| 0,5 a 0,6 | 0,0876     | 0,0913 |
| 0,6 a 0,7 | 0,0805     | 0,0826 |
| 0,7 a 0,8 | 0,0754     | 0,0748 |
| 0,8 a 0,9 | 0,0664     | 0,0676 |
| 0,9 a 1,0 | 0,0604     | 0,0612 |

d) En $[0,2]$ la constante es $A=1/(1-e^{-2})=1{,}157$. La integral se escribe
como un promedio sobre $p(x)$:

$$
I = \int_0^2\frac{f(x)}{p(x)}\,p(x)\,dx \approx \frac1N\sum_i\frac{f(x_i)}{p(x_i)}
$$

e) El programa da $\sigma^2=0{,}0697$, $\sigma=0{,}264$ y un error de 0,003:

$$
I = 0{,}885\pm0{,}003
$$

La varianza baja de 0,477 a 0,0697, es decir, se reduce en 85 %. Para lograr el
mismo error con números uniformes harían falta unas 7 veces más puntos.

{{< /details >}}
