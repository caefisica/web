---
title: "Física Computacional I: práctica calificada 1, 2021-I (Arbañil)"
layout: "exam"
exam: "Práctica calificada 1 (Arbañil)"
semester: "2021-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1x9avvs3UnZPBAw6Ztott2q0sDU4bX5-S/view"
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

y la densidad de un cuerpo rocoso es determinada a través de la siguiente
relación:

$$
\rho=\frac{3M}{4\pi R^3}
$$

Por medio del lenguaje de programación Fortran, ingrese por archivo externo los
datos del recuadro para imprimir por a) pantalla y por b) archivo externo los
resultados de la gravedad $g$ y densidad $\rho$ de la Tierra y de Marte. Para
los ítems a y b utilice c) los descriptores de formato.

|     | Tierra                                            | Marte                                             |
| --- | ------------------------------------------------- | ------------------------------------------------- |
| $M$ | $5{,}9736\times10^{24}\ \text{kg}$                | $6{,}4185\times10^{23}\ \text{kg}$                |
| $R$ | $6371\ \text{km}$                                 | $3390\ \text{km}$                                 |
| $G$ | $6{,}674\times10^{-11}\ \text{N m}^2/\text{kg}^2$ | $6{,}674\times10^{-11}\ \text{N m}^2/\text{kg}^2$ |

Los datos solicitados, $g$ y $\rho$, deben estar en el sistema cegesimal de
unidades (CGS).

{{< details "Solución" >}}

Primero se pasan los datos al sistema CGS:

- $1\ \text{kg}=10^3\ \text{g}$
- $1\ \text{km}=10^5\ \text{cm}$
- $1\ \text{N m}^2/\text{kg}^2=10^3\ \text{dyn cm}^2/\text{g}^2$, porque
  $1\ \text{N}=10^5\ \text{dyn}$, $1\ \text{m}^2=10^4\ \text{cm}^2$ y
  $1\ \text{kg}^2=10^6\ \text{g}^2$

El archivo `datos.txt` contiene el nombre, $M$, $R$ y $G$ con las unidades del
recuadro:

```text
Tierra  $5{,}9736\times10^{24}$  6371.0  $6{,}674\times10^{-11}$
Marte   $6{,}4185\times10^{23}$  3390.0  $6{,}674\times10^{-11}$
```

```fortran
program cuerpos
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: pi = acos(-1.0_dp)
  character(len=10) :: planeta
  real(dp) :: M, R, G, gr, rho
  integer :: i

  open(unit=10, file="datos.txt", status="old")
  open(unit=20, file="resultados.txt")

  do i = 1, 2
    read(10, *) planeta, M, R, G    ! kg, km, N m^2/kg^2
    M = M*1.0e3_dp                  ! kg a g
    R = R*1.0e5_dp                  ! km a cm
    G = G*1.0e3_dp                  ! a dyn cm^2/g^2
    gr = G*M/R**2
    rho = 3*M/(4*pi*R**3)
    write(*, 100) planeta, gr, rho
    write(20, 100) planeta, gr, rho
  end do

  100 format(a10, f10.2, f10.4)

  close(10)
  close(20)
end program cuerpos
```

La salida, igual en la pantalla y en `resultados.txt`, es:

```text
Tierra        982.22    5.5147
Marte         372.75    3.9332
```

| Planeta | $g$ (cm/s²) | $\rho$ (g/cm³) |
| ------- | ----------- | -------------- |
| Tierra  | 982,22      | 5,5147         |
| Marte   | 372,75      | 3,9332         |

{{< /details >}}

## Problema 2

(5 puntos) Realice el diagrama de flujo del ejercicio anterior.

{{< details "Solución" >}}

Los paralelogramos son entradas y salidas, los rectángulos son cálculos y el
rombo es la condición del lazo.

{{< img src="flujo.png" alt="Diagrama de flujo: inicio, abrir los archivos, i igual a 1, condición i menor o igual que 2, leer los datos, pasar a CGS, calcular g y la densidad, imprimir, aumentar i y volver a la condición; si no se cumple, cerrar los archivos y terminar" >}}

{{< /details >}}
