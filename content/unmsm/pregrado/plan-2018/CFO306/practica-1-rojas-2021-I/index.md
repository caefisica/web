---
title: "Física Computacional I: práctica calificada 1, 2021-I (Rojas)"
layout: "exam"
exam: "Práctica calificada 1 (Rojas)"
semester: "2021-I"
author: "chachi-rojas-ayala"
original: "https://drive.google.com/file/d/1C1b3yrD9b7IU7fWeGtf0xqkFjvby6kLQ/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Sea un móvil que inicia su movimiento a 8 m del origen de coordenadas y cuya
velocidad en función del tiempo es descrita por el gráfico de la figura adjunta.

{{< img src="velocidad.png" alt="Velocidad en función del tiempo: sube de 2 a 6 m/s entre 0 y 3 s, se mantiene en 6 m/s hasta 6 s y sube a 9 m/s en 9 s" >}}

Determinar la posición del móvil en $t=0$; 1,5; 3,0; 4,5; 6,0; 7,5 y 9,0
segundos.

- a) Escriba el pseudocódigo.
- b) Escriba el programa (Fortran).

{{< details "Solución" >}}

La posición es la posición inicial más el área bajo la curva $v(t)$. En cada
tramo la aceleración es constante, y del gráfico se leen $4/3$, $0$ y
$1\ \text{m/s}^2$:

$$
x(t)=\begin{cases}8+2t+\frac23t^2 & 0\le t\le3\\[2ex]20+6(t-3) & 3\lt t\le6\\[2ex]38+6(t-6)+\frac12(t-6)^2 & 6\lt t\le9\end{cases}
$$

Los valores 20 y 38 son las posiciones al final del primer y del segundo tramo.

**a) Pseudocódigo:**

```text
INICIO
  t = (0, 1.5, 3, 4.5, 6, 7.5, 9)
  PARA i = 1 HASTA 7
    ESCRIBIR t(i), x(t(i))
  FIN PARA
FIN

FUNCIÓN x(t)
  SI t <= 3 ENTONCES
    x = 8 + 2 t + (2/3) t^2
  SINO SI t <= 6 ENTONCES
    x = 20 + 6 (t - 3)
  SINO
    x = 38 + 6 (t - 6) + (1/2) (t - 6)^2
  FIN SI
FIN FUNCIÓN
```

**b) Programa:**

```fortran
program posicion
  implicit none
  integer, parameter :: n = 7
  real :: t(n) = [0.0, 1.5, 3.0, 4.5, 6.0, 7.5, 9.0]
  integer :: i

  do i = 1, n
    write(*, '(2f10.3)') t(i), x(t(i))
  end do

contains

  real function x(t)
    real, intent(in) :: t
    if (t <= 3.0) then
      x = 8.0 + 2.0*t + 2.0/3.0*t**2
    else if (t <= 6.0) then
      x = 20.0 + 6.0*(t - 3.0)
    else
      x = 38.0 + 6.0*(t - 6.0) + 0.5*(t - 6.0)**2
    end if
  end function x

end program posicion
```

Los resultados son:

| $t$ (s) | $x$ (m) |
| ------- | ------- |
| 0       | 8,000   |
| 1,5     | 12,500  |
| 3,0     | 20,000  |
| 4,5     | 29,000  |
| 6,0     | 38,000  |
| 7,5     | 48,125  |
| 9,0     | 60,500  |

{{< /details >}}
