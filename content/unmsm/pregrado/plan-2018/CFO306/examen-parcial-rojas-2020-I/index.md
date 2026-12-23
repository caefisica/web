---
title: "Física Computacional I: examen parcial 2020-I (Rojas)"
layout: "exam"
exam: "Examen parcial (Rojas)"
semester: "2020-I"
author: "chachi-rojas-ayala"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Sea un móvil que inicia su movimiento a 2,5 m del origen de coordenadas y cuya
velocidad en función del tiempo es descrita por el gráfico de la figura adjunta.

{{< svg src="velocidad.typ" alt="Velocidad en función del tiempo: baja de 12 a 6 m/s entre 0 y 4 s, se mantiene en 6 m/s hasta 10 s y después sube 1,5 m/s cada segundo" >}}

Determinar la distancia recorrida por el móvil en los tres primeros segundos de
cada tramo.

- a) Escriba el pseudocódigo.
- b) Escriba el programa (Fortran).

{{< details "Solución" >}}

En cada tramo la aceleración $a$ es constante. Si $v_i$ es la velocidad al
inicio del tramo, la distancia en los tres primeros segundos es:

$$
d=v_i\,\Delta t+\frac12a\,\Delta t^2,\qquad \Delta t=3\ \text{s}
$$

La velocidad nunca es negativa, así que la distancia recorrida es igual al
desplazamiento. La posición inicial de 2,5 m no influye en ella.

| Tramo | Inicio (s) | $v_i$ (m/s) | $a$ (m/s²) | $d$ (m) |
| ----- | ---------- | ----------- | ---------- | ------- |
| 1     | 0          | 12          | $-1{,}5$   | 29,25   |
| 2     | 4          | 6           | 0          | 18,00   |
| 3     | 10         | 6           | $1{,}5$    | 24,75   |

**a) Pseudocódigo:**

```text
INICIO
  ti = (0, 4, 10)
  vi = (12, 6, 6)
  a  = (-1.5, 0, 1.5)
  dt = 3
  PARA i = 1 HASTA 3
    d = vi(i) dt + (1/2) a(i) dt^2
    ESCRIBIR i, ti(i), ti(i) + dt, d
  FIN PARA
FIN
```

**b) Programa:**

```fortran
program tramos
  implicit none
  integer, parameter :: n = 3
  real, parameter :: dt = 3.0
  real :: ti(n) = [0.0, 4.0, 10.0]     ! inicio de cada tramo (s)
  real :: vi(n) = [12.0, 6.0, 6.0]     ! velocidad al inicio (m/s)
  real :: a(n) = [-1.5, 0.0, 1.5]      ! pendiente (m/s^2)
  real :: d
  integer :: i

  do i = 1, n
    d = vi(i)*dt + 0.5*a(i)*dt**2
    write(*, '(a,i2,a,f5.1,a,f5.1,a,f8.3,a)') "Tramo", i, ": de", &
      ti(i), " s a", ti(i) + dt, " s, d =", d, " m"
  end do
end program tramos
```

La salida es:

```text
Tramo 1: de  0.0 s a  3.0 s, d =  29.250 m
Tramo 2: de  4.0 s a  7.0 s, d =  18.000 m
Tramo 3: de 10.0 s a 13.0 s, d =  24.750 m
```

{{< /details >}}
