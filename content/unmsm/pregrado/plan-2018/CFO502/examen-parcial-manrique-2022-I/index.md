---
title: "Física Computacional II: examen parcial 2022-I (Manrique)"
layout: "exam"
exam: "Examen parcial (Manrique)"
semester: "2022-I"
author: "erich-victor-manrique-castillo"
original: "https://drive.google.com/file/d/1vwN40c705dyQpIRV8p6KXQSGAaKEROos/view"
date: 2026-12-22
draft: false
math: true
---

Duración: de 2 pm a 4 pm.

## Problema 1

La ecuación

$$
f(x) = \frac{(1-x)(10{,}52+x)^{1/2}}{x(1+x)^{1/2}}-3{,}06 = 0
$$

tiene una sola raíz real positiva. Halle la raíz por el método de la falsa
posición.

**Nota:** en la copia del examen, el exponente del numerador está cortado y solo
se ve el 2 del denominador. Aquí se toma 1/2, igual que en el denominador de la
fracción.

{{< details "Solución" >}}

La función es positiva en $x=0{,}1$ y negativa en $x=1$, así que la raíz está
entre los dos. El método reemplaza la función por la recta que une los extremos
y toma su cruce con el eje:

$$
c = \frac{af(b)-bf(a)}{f(b)-f(a)}
$$

Luego se conserva el extremo donde $f$ tiene signo contrario a $f(c)$.

```python
from math import sqrt

def f(x):
    return (1 - x) * sqrt(10.52 + x) / (x * sqrt(1 + x)) - 3.06

a, b, n = 0.1, 1.0, 0
while True:
    n += 1
    c = (a * f(b) - b * f(a)) / (f(b) - f(a))
    if abs(f(c)) < 1e-6:
        break
    if f(a) * f(c) < 0:
        b = c
    else:
        a = c
print(n, c, f(c))
```

El programa termina en 73 iteraciones, con $|f(c)|<10^{-6}$:

$$
x = 0{,}47176
$$

La convergencia es lenta porque la función es muy curva cerca de $x=0{,}1$ y uno
de los extremos se queda fijo.

{{< /details >}}

## Problema 2

Utilice la interpolación de Newton para hallar $y(x=8)$ con los siguientes
datos.

| $x$ | 0   | 1     | 2   | 5,5 | 11   | 13   | 16  | 18  |
| --- | --- | ----- | --- | --- | ---- | ---- | --- | --- |
| $y$ | 0,5 | 3,134 | 5,3 | 9,9 | 10,2 | 9,35 | 7,2 | 6,2 |

{{< details "Solución" >}}

Los coeficientes son las diferencias divididas que empiezan en $x_0$:

$$
P(x) = c_0+c_1(x-x_0)+c_2(x-x_0)(x-x_1)+\cdots
$$

El programa las calcula en el mismo arreglo y evalúa el polinomio desde el
último coeficiente:

```python
x = [0, 1, 2, 5.5, 11, 13, 16, 18]
c = [0.5, 3.134, 5.3, 9.9, 10.2, 9.35, 7.2, 6.2]
n = len(x)
for k in range(1, n):
    for i in range(n - 1, k - 1, -1):
        c[i] = (c[i] - c[i - 1]) / (x[i] - x[i - k])

y = c[-1]
for i in range(n - 2, -1, -1):
    y = y * (8 - x[i]) + c[i]
print(c)
print(y)
```

| $k$ | $c_k$                    | Suma hasta $k$ en $x=8$ |
| --- | ------------------------ | ----------------------- |
| 0   | 0,5                      | 0,5000                  |
| 1   | 2,634                    | 21,5720                 |
| 2   | −0,234                   | 8,4680                  |
| 3   | $8{,}1328\times10^{-3}$  | 11,2006                 |
| 4   | $-2{,}9117\times10^{-4}$ | 10,9560                 |
| 5   | $3{,}5104\times10^{-5}$  | 10,8676                 |
| 6   | $-4{,}7804\times10^{-6}$ | 10,8073                 |
| 7   | $7{,}2246\times10^{-7}$  | 10,7345                 |

Con los ocho puntos, $y(8) = 10{,}73$. Las últimas sumas cambian menos de 0,1,
así que el resultado es estable.

{{< /details >}}

## Problema 3

Escriba un programa que pida un número entero en base dos, lo convierta a base
diez y lo imprima.

{{< details "Solución" >}}

El número se lee como un entero común. El resto de dividir entre 10 da su última
cifra, que se multiplica por la potencia de 2 que le toca. Después se quita esa
cifra y se repite.

```fortran
program binario
  implicit none
  integer :: n, resto, peso, decimal
  print *, 'Entero en base dos:'
  read *, n
  decimal = 0
  peso = 1
  do while (n > 0)
    resto = mod(n, 10)
    if (resto > 1) stop 'El numero no esta en base dos'
    decimal = decimal + resto*peso
    peso = 2*peso
    n = n/10
  end do
  print *, 'En base diez:', decimal
end program binario
```

Por ejemplo, 101101 en base dos es $32+8+4+1=45$, y el programa imprime 45. Si
alguna cifra no es 0 ni 1, avisa y se detiene. Con un `integer` de 4 bytes
admite hasta 10 cifras binarias.

{{< /details >}}

## Problema 4

Resuelva la ecuación diferencial

$$
x''+x'+2x = 0, \qquad x(0)=0{,}5, \qquad x'(0)=0
$$

por el método de Runge-Kutta de segundo orden con $h = 0{,}01$. Guarde las
iteraciones en un archivo.

{{< details "Solución" >}}

Con $v=x'$ queda el sistema $x'=v$, $v'=-v-2x$. El programa guarda $t$, $x$ y
$v$ en `oscilador.txt`:

```fortran
program oscilador
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: h = 0.01_dp
  real(dp) :: y(2), k1(2), k2(2)
  integer :: i
  y = [0.5_dp, 0.0_dp]
  open(10, file='oscilador.txt')
  write(10, *) 0.0_dp, y
  do i = 1, 1000
    k1 = h*f(y)
    k2 = h*f(y + k1)
    y = y + (k1 + k2)/2
    write(10, *) i*h, y
  end do
  close(10)
contains
  function f(y) result(d)
    real(dp), intent(in) :: y(2)
    real(dp) :: d(2)
    d = [y(2), -y(2) - 2*y(1)]
  end function f
end program oscilador
```

La solución exacta sirve para comprobar el resultado:

$$
x(t) = \frac12e^{-t/2}\left(\cos\omega t+\frac{\operatorname{sen}\omega t}{2\omega}\right), \qquad \omega=\frac{\sqrt7}2
$$

| $t$ | $x$ con Runge-Kutta | $x$ exacta |
| --- | ------------------- | ---------- |
| 1   | 0,185523            | 0,185537   |
| 2   | −0,128707           | −0,128711  |
| 3   | −0,106552           | −0,106569  |
| 5   | 0,043847            | 0,043856   |

Es un oscilador amortiguado. La diferencia con la solución exacta es menor que
$2\times10^{-5}$.

{{< /details >}}
