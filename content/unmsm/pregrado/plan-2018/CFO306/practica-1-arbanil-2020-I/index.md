---
title: "Física Computacional I: práctica calificada 1, 2020-I (Arbañil)"
layout: "exam"
exam: "Práctica calificada 1 (Arbañil)"
semester: "2020-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1cDILhGfB1xVyjsbiHL-zsY1i4IPs3pD7/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(15 puntos) Utilizando el lenguaje de programación Fortran 90, resuelva el
siguiente ejercicio.

En un cuerpo celeste de masa $M$, la intensidad del campo gravitatorio $g$ a una
distancia $R$ del centro del cuerpo celeste está dada por la igualdad:

$$
g=G\frac{M}{R^2}
$$

Por medio del lenguaje de programación Fortran, a) ingrese por archivo externo
los datos del recuadro para imprimir el resultado de la gravedad $g$ de la
Tierra y de Marte por b) pantalla y por c) archivo externo. En b y c utilice d)
los descriptores de formato.

|     | Tierra                             | Marte                              |
| --- | ---------------------------------- | ---------------------------------- |
| $M$ | $5{,}9736\times10^{24}\ \text{kg}$ | $6{,}4185\times10^{23}\ \text{kg}$ |
| $R$ | $6371\ \text{km}$                  | $3390\ \text{km}$                  |

La constante de gravitación es $G=6{,}674\times10^{-11}\ \text{N
m}^2/\text{kg}^2$.

**Nota:** el examen imprime $G$ con la potencia $110^{-11}$. El valor correcto
es $10^{-11}$.

{{< details "Solución" >}}

El archivo `datos.txt` lleva una línea por planeta, con el nombre, la masa en
kilogramos y el radio en kilómetros:

```text
Tierra  $5{,}9736\times10^{24}$  6371.0
Marte   $6{,}4185\times10^{23}$  3390.0
```

El programa lee cada línea, pasa el radio a metros, calcula $g$ y escribe el
resultado dos veces: en la pantalla (unidad `*`) y en `resultados.txt` (unidad
20). El formato 100 sirve para las dos salidas.

```fortran
program gravedad
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: G = 6.674e-11_dp   ! N m^2/kg^2
  character(len=10) :: planeta
  real(dp) :: M, R, gr
  integer :: i

  open(unit=10, file="datos.txt", status="old")
  open(unit=20, file="resultados.txt")

  do i = 1, 2
    read(10, *) planeta, M, R               ! kg y km
    R = R*1.0e3_dp                          ! km a m
    gr = G*M/R**2
    write(*, 100) planeta, M, R, gr
    write(20, 100) planeta, M, R, gr
  end do

  100 format(a10, 2es14.4, f10.4)

  close(10)
  close(20)
end program gravedad
```

La salida es:

```text
Tierra        5.9736E+24    6.3710E+06    9.8222
Marte         6.4185E+23    3.3900E+06    3.7275
```

Es decir, $g=9{,}82\ \text{m/s}^2$ en la Tierra y $g=3{,}73\ \text{m/s}^2$ en
Marte. Las masas no caben en una variable entera, y los reales de doble
precisión evitan perder cifras en el cociente.

{{< /details >}}

## Problema 2

(5 puntos) Realice el diagrama de flujo del ejercicio anterior.

{{< details "Solución" >}}

Los paralelogramos son entradas y salidas, los rectángulos son cálculos y el
rombo es la condición del lazo.

{{< img src="flujo.png" alt="Diagrama de flujo: inicio, abrir los archivos, i igual a 1, condición i menor o igual que 2, leer los datos, calcular g, imprimir, aumentar i y volver a la condición; si no se cumple, cerrar los archivos y terminar" >}}

{{< /details >}}
