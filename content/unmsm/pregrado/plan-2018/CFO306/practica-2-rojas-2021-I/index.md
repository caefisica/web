---
title: "Física Computacional I: práctica calificada 2, 2021-I (Rojas)"
layout: "exam"
exam: "Práctica calificada 2 (Rojas)"
semester: "2021-I"
author: "chachi-rojas-ayala"
original: "https://drive.google.com/file/d/11j0eAyi2vXY3mEySct51_M1r6_0dxhLW/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Sea un móvil que inicia su movimiento desde el reposo y cuya posición en función
del tiempo es descrita por el gráfico de la figura adjunta.

{{< svg src="posicion.typ" alt="Posición en función del tiempo: sube de 2 a 10 m entre 0 y 2 s, baja a 4 m en 4 s, sube a 8 m en 6 s, baja a 6 m en 8 s y después se mantiene en 6 m" >}}

Se pide implementar una función para determinar la posición del móvil para
cualquier tiempo $t$.

Dados los datos de tiempo $t=0{,}0$; 1,3; 2,3; 3,5; 5,2; 6,7; 7,5; 8,9; 9,5 y
10,5 segundos, encontrar la posición para los tiempos indicados. Guardar tiempo
y posición en un archivo.

- a) Escriba el pseudocódigo.
- b) Escriba el código (Fortran).

**Nota:** el enunciado dice que el móvil parte del reposo, pero la pendiente del
gráfico en $t=0$ es de 4 m/s. La solución usa solo el gráfico.

{{< details "Solución" >}}

Cada tramo es una recta, con la pendiente que se lee en el gráfico:

$$
x(t)=\begin{cases}2+4t & 0\le t\le2\\10-3(t-2) & 2\lt t\le4\\4+2(t-4) & 4\lt t\le6\\8-(t-6) & 6\lt t\le8\\6 & t\gt8\end{cases}
$$

**a) Pseudocódigo:**

```text
INICIO
  t = (0, 1.3, 2.3, 3.5, 5.2, 6.7, 7.5, 8.9, 9.5, 10.5)
  ABRIR archivo "posicion.txt"
  PARA i = 1 HASTA 10
    ESCRIBIR en el archivo t(i), x(t(i))
  FIN PARA
  CERRAR archivo
FIN

FUNCIÓN x(t)
  SI t <= 2 ENTONCES       x = 2 + 4 t
  SINO SI t <= 4 ENTONCES  x = 10 - 3 (t - 2)
  SINO SI t <= 6 ENTONCES  x = 4 + 2 (t - 4)
  SINO SI t <= 8 ENTONCES  x = 8 - (t - 6)
  SINO                     x = 6
FIN FUNCIÓN
```

**b) Código:**

```fortran
program movil
  implicit none
  integer, parameter :: n = 10
  real :: t(n) = [0.0, 1.3, 2.3, 3.5, 5.2, 6.7, 7.5, 8.9, 9.5, 10.5]
  integer :: i

  open(unit=20, file="posicion.txt")
  do i = 1, n
    write(20, '(2f10.3)') t(i), x(t(i))
  end do
  close(20)

contains

  real function x(t)
    real, intent(in) :: t
    if (t <= 2.0) then
      x = 2.0 + 4.0*t
    else if (t <= 4.0) then
      x = 10.0 - 3.0*(t - 2.0)
    else if (t <= 6.0) then
      x = 4.0 + 2.0*(t - 4.0)
    else if (t <= 8.0) then
      x = 8.0 - (t - 6.0)
    else
      x = 6.0
    end if
  end function x

end program movil
```

El archivo `posicion.txt` queda así:

```text
     0.000     2.000
     1.300     7.200
     2.300     9.100
     3.500     5.500
     5.200     6.400
     6.700     7.300
     7.500     6.500
     8.900     6.000
     9.500     6.000
    10.500     6.000
```

{{< /details >}}
