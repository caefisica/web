---
title: "Física Computacional I: examen final 2021-I (Rojas)"
layout: "exam"
exam: "Examen final (Rojas)"
semester: "2021-I"
author: "chachi-rojas-ayala"
original: "https://drive.google.com/file/d/1BxhamTCFjNGFN5QPcA9WypX3k9WHXX4_/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Dado un material conductor eléctrico mostrado en la figura adjunta. El potencial
eléctrico en todo el espacio está dado por la relación:

$$
\varphi(r)=\begin{cases}a\,r^2 & r\lt r_1\\b & r_1\lt r\lt r_2\\c\,r^{-2} & r\gt r_2\end{cases}
$$

{{< svg src="../examen-final-rojas-2020-I/conductor.typ" alt="Dos circunferencias concéntricas de radios r1 y r2; el conductor ocupa la región entre ellas" >}}

Implementar una función para determinar el potencial para cualquier punto $r$.

Dados los datos en la imagen adjunta, encontrar el potencial para las posiciones
indicadas.

| $a$  | $b$   | $c$     | $r_1$ | $r_2$ |
| ---- | ----- | ------- | ----- | ----- |
| 2,00 | 12,50 | 153,125 | 2,50  | 3,50  |

| N.° | $r$   |
| --- | ----- |
| 1   | 0,20  |
| 2   | 0,82  |
| 3   | 1,15  |
| 4   | 2,02  |
| 5   | 2,55  |
| 6   | 2,95  |
| 7   | 3,05  |
| 8   | 3,63  |
| 9   | 4,22  |
| 10  | 5,52  |
| 11  | 7,42  |
| 12  | 8,55  |
| 13  | 9,52  |
| 14  | 10,22 |
| 15  | 12,55 |

Implementar una subrutina para guardar los resultados (posición y potencial) en
un archivo de texto. Usar formato de datos con tres decimales.

- a) Escriba el pseudocódigo.
- b) Escriba el código (Fortran).

{{< details "Solución" >}}

La relación no dice cuánto vale el potencial justo en $r=r_1$ y $r=r_2$. Con
estos datos es continuo:

$$
a\,r_1^2=2(2{,}5)^2=12{,}5=b,\qquad \frac c{r_2^2}=\frac{153{,}125}{12{,}25}=12{,}5=b
$$

Por eso los dos bordes se pueden incluir en la región del conductor.

**a) Pseudocódigo:**

```text
INICIO
  DEFINIR a, b, c, r1, r2 y el arreglo r de 15 posiciones
  PARA i = 1 HASTA 15
    p(i) = phi(r(i))
  FIN PARA
  LLAMAR guardar("potencial.txt", r, p)
FIN

FUNCIÓN phi(r)
  SI r < r1 ENTONCES
    phi = a r^2
  SINO SI r <= r2 ENTONCES
    phi = b
  SINO
    phi = c / r^2
  FIN SI
FIN FUNCIÓN

SUBRUTINA guardar(archivo, x, y)
  ABRIR archivo
  PARA j = 1 HASTA tamaño de x
    ESCRIBIR x(j), y(j) con tres decimales
  FIN PARA
  CERRAR archivo
FIN SUBRUTINA
```

**b) Código.** El formato `2f10.3` escribe cada número con tres decimales:

```fortran
program conductor
  implicit none
  integer, parameter :: n = 15
  real, parameter :: a = 2.0, b = 12.5, c = 153.125
  real, parameter :: r1 = 2.5, r2 = 3.5
  real :: r(n) = [0.20, 0.82, 1.15, 2.02, 2.55, 2.95, 3.05, 3.63, &
                  4.22, 5.52, 7.42, 8.55, 9.52, 10.22, 12.55]
  real :: p(n)
  integer :: i

  do i = 1, n
    p(i) = phi(r(i))
  end do
  call guardar("potencial.txt", r, p)

contains

  real function phi(r)
    real, intent(in) :: r
    if (r < r1) then
      phi = a*r**2
    else if (r <= r2) then
      phi = b
    else
      phi = c/r**2
    end if
  end function phi

  subroutine guardar(archivo, x, y)
    character(len=*), intent(in) :: archivo
    real, intent(in) :: x(:), y(:)
    integer :: j
    open(unit=20, file=archivo)
    do j = 1, size(x)
      write(20, '(2f10.3)') x(j), y(j)
    end do
    close(20)
  end subroutine guardar

end program conductor
```

Los resultados del archivo `potencial.txt` son:

| $r$   | $\varphi(r)$ |
| ----- | ------------ |
| 0,20  | 0,080        |
| 0,82  | 1,345        |
| 1,15  | 2,645        |
| 2,02  | 8,161        |
| 2,55  | 12,500       |
| 2,95  | 12,500       |
| 3,05  | 12,500       |
| 3,63  | 11,621       |
| 4,22  | 8,598        |
| 5,52  | 5,025        |
| 7,42  | 2,781        |
| 8,55  | 2,095        |
| 9,52  | 1,690        |
| 10,22 | 1,466        |
| 12,55 | 0,972        |

{{< /details >}}
