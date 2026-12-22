---
title: "Física Computacional II: examen final 2022-I (Rojas)"
layout: "exam"
exam: "Examen final (Rojas)"
semester: "2022-I"
author: "justo-rojas-tapia"
original: "https://drive.google.com/file/d/1D-hHBV8HBKDE6bMLS61T7bAVD_cCn_3Z/view"
date: 2026-12-22
draft: false
math: true
---

La hoja lleva el título "Segundo examen parcial". Los puntos de cada parte van
entre paréntesis.

## Problema 1

(5p) Escriba un programa que permita generar $N = 10000$ números aleatorios
distribuidos de acuerdo a la densidad de probabilidades

$$
p(x) = \begin{cases} Ae^{-x}, & \text{si } 0\le x<1\\ 0, & \text{en otros casos} \end{cases} \tag{1}
$$

mediante el método de transformación. $A$ es una constante de normalización.
Muestre las distribuciones de $r$ y $x$ en forma de histogramas.

{{< details "Solución" >}}

La normalización $\int_0^1Ae^{-x}dx=1$ da $A=1/(1-e^{-1})=1{,}582$. El método de
transformación iguala la función acumulada a un número $r$ uniforme en $[0,1]$:

$$
r = \int_0^x Ae^{-x'}dx' = A(1-e^{-x}) \quad\Rightarrow\quad x = -\ln\left(1-\frac rA\right)
$$

Este programa sirve para los dos problemas del examen:

```python
import numpy as np

rng = np.random.default_rng(1)
N = 10000
A = 1 / (1 - np.exp(-1))

def f(x):
    return np.exp(-(x**2))

def resumen(nombre, s):
    print(nombre, s.mean(), s.var(), s.std() / np.sqrt(len(s)))

r = rng.random(N)
x = -np.log(1 - r / A)
print(np.histogram(r, 10, (0, 1))[0])
print(np.histogram(x, 10, (0, 1))[0])

resumen("uniforme", f(rng.random(N)))
resumen("importancia", f(x) / (A * np.exp(-x)))
```

Cuentas en 10 bines iguales, con la cantidad esperada para $x$:

| Bin       | Cuentas de $r$ | Cuentas de $x$ | Esperado para $x$ |
| --------- | -------------- | -------------- | ----------------- |
| 0,0 a 0,1 | 1012           | 1522           | 1505              |
| 0,1 a 0,2 | 987            | 1320           | 1362              |
| 0,2 a 0,3 | 991            | 1205           | 1233              |
| 0,3 a 0,4 | 958            | 1139           | 1115              |
| 0,4 a 0,5 | 1005           | 1021           | 1009              |
| 0,5 a 0,6 | 1019           | 887            | 913               |
| 0,6 a 0,7 | 989            | 853            | 826               |
| 0,7 a 0,8 | 1017           | 729            | 748               |
| 0,8 a 0,9 | 983            | 665            | 676               |
| 0,9 a 1,0 | 1039           | 659            | 612               |

El histograma de $r$ es plano, con unas 1000 cuentas por bin. El de $x$ baja
como $e^{-x}$.

{{< /details >}}

## Problema 2

Considere la evaluación de la integral con una tolerancia de 0,01 mediante el
método Monte Carlo

$$
I = \int_0^1 e^{-x^2}\,dx \tag{2}
$$

a) (3p) Escriba un programa que estime la integral y la varianza $\sigma^2$
usando números aleatorios con distribución uniforme. Ejecute el programa y
presente el resultado con las cifras significativas correctas.

b) (5p) Modifique el programa para hallar la integral (2) mediante el muestreo
por importancia usando la función de densidad de probabilidad (1), obtenida
mediante el método de inversión.

c) (2p) Compare las soluciones en los casos a) y b) y saque conclusiones acerca
de la precisión y la varianza.

{{< details "Solución" >}}

El programa está en el [problema 1](#problema-1). Usa $N=10000$ puntos en los
dos casos.

a) La integral es el promedio de $f(x_i)=e^{-x_i^2}$ con $x_i$ uniforme:

$$
I = 0{,}750\pm0{,}002, \qquad \sigma^2=0{,}0406
$$

b) Ahora se promedia $f(x_i)/p(x_i)$ con $x_i$ distribuido según (1):

$$
I = 0{,}7466\pm0{,}0006, \qquad \sigma^2=0{,}00305
$$

c) El valor exacto es 0,7468. Los dos resultados cumplen la tolerancia de 0,01.
El muestreo por importancia reduce la varianza unas 13 veces y el error unas 3,6
veces, con la misma cantidad de puntos. Funciona porque $f/p$ cambia mucho menos
que $f$ en el intervalo. Para un error de 0,01 bastarían unos 400 puntos
uniformes, o unos 30 con muestreo por importancia.

{{< /details >}}
