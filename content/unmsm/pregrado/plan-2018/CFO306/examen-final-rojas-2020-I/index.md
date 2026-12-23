---
title: "Física Computacional I: examen final 2020-I (Rojas)"
layout: "exam"
exam: "Examen final (Rojas)"
semester: "2020-I"
author: "chachi-rojas-ayala"
original: "https://drive.google.com/file/d/1WdV6J3BJ_1fUl8luxgHcwPUUdK2hmMYZ/view"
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

{{< svg src="conductor.typ" alt="Dos circunferencias concéntricas de radios r1 y r2; el conductor ocupa la región entre ellas" >}}

Se pide implementar una función para determinar el potencial para cualquier
punto $r$.

Dados los datos en el archivo adjunto `datos.dat`, encontrar el potencial para
las posiciones indicadas. Guardar los resultados (posición y potencial) en otro
archivo de texto.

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
  ABRIR "datos.dat" para leer y "potencial.txt" para escribir
  LEER a, b, c, r1, r2
  PARA i = 1 HASTA 15
    LEER r
    ESCRIBIR en "potencial.txt" r, phi(r)
  FIN PARA
  CERRAR los archivos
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
```

**b) Código.** El programa espera en la primera línea de `datos.dat` los valores
de $a$, $b$, $c$, $r_1$ y $r_2$, y después una posición por línea:

```fortran
program conductor
  implicit none
  integer, parameter :: n = 15
  real :: a, b, c, r1, r2, r
  integer :: i

  open(unit=10, file="datos.dat", status="old")
  open(unit=20, file="potencial.txt")
  read(10, *) a, b, c, r1, r2

  do i = 1, n
    read(10, *) r
    write(20, '(2f10.3)') r, phi(r)
  end do

  close(10)
  close(20)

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
