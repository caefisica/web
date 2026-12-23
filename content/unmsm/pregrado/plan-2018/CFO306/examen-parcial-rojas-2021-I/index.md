---
title: "Física Computacional I: examen parcial 2021-I (Rojas)"
layout: "exam"
exam: "Examen parcial (Rojas)"
semester: "2021-I"
author: "chachi-rojas-ayala"
original: "https://drive.google.com/file/d/1l3Nj4nRfSgJksaLJQcgpX27ggVrPIx4p/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Sea un móvil que inicia su movimiento a 2,5 m del origen de coordenadas y cuya
velocidad en función del tiempo es descrita por el gráfico de la figura adjunta.

{{< svg src="velocidad.typ" alt="Velocidad en función del tiempo: baja de 12 a 6 m/s entre 0 y 4 s, sube a 9 m/s en 8 s, baja a 6 m/s en 12 s y después sube hasta unos 16,5 m/s en 16,5 s" >}}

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

Los tres primeros tramos empiezan y terminan en puntos de la cuadrícula. El
último no: en el gráfico se lee que la recta pasa cerca de $v=13\ \text{m/s}$ en
$t=15\ \text{s}$, y de ahí sale $a\approx7/3\ \text{m/s}^2$.

| Tramo | Inicio (s) | $v_i$ (m/s) | $a$ (m/s²) | $d$ (m)         |
| ----- | ---------- | ----------- | ---------- | --------------- |
| 1     | 0          | 12          | $-1{,}5$   | 29,25           |
| 2     | 4          | 6           | $0{,}75$   | 21,375          |
| 3     | 8          | 9           | $-0{,}75$  | 23,625          |
| 4     | 12         | 6           | $7/3$      | $\approx28{,}5$ |

**a) Pseudocódigo:**

```text
INICIO
  t = (0, 4, 8, 12, 15)
  v = (12, 6, 9, 6, 13)
  dt = 3
  PARA i = 1 HASTA 4
    a = (v(i+1) - v(i)) / (t(i+1) - t(i))
    d = v(i) dt + (1/2) a dt^2
    ESCRIBIR i, t(i), t(i) + dt, d
  FIN PARA
FIN
```

**b) Programa:**

```fortran
program tramos
  implicit none
  integer, parameter :: n = 4
  real, parameter :: dt = 3.0
  real :: t(n+1) = [0.0, 4.0, 8.0, 12.0, 15.0]   ! s
  real :: v(n+1) = [12.0, 6.0, 9.0, 6.0, 13.0]   ! m/s
  real :: a, d
  integer :: i

  do i = 1, n
    a = (v(i+1) - v(i))/(t(i+1) - t(i))
    d = v(i)*dt + 0.5*a*dt**2
    write(*, '(a,i2,a,f5.1,a,f5.1,a,f8.3,a)') "Tramo", i, ": de", &
      t(i), " s a", t(i) + dt, " s, d =", d, " m"
  end do
end program tramos
```

La salida es:

```text
Tramo 1: de  0.0 s a  3.0 s, d =  29.250 m
Tramo 2: de  4.0 s a  7.0 s, d =  21.375 m
Tramo 3: de  8.0 s a 11.0 s, d =  23.625 m
Tramo 4: de 12.0 s a 15.0 s, d =  28.500 m
```

{{< /details >}}
