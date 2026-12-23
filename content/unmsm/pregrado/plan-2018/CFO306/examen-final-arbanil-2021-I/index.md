---
title: "Física Computacional I: examen final 2021-I (Arbañil)"
layout: "exam"
exam: "Examen final (Arbañil)"
semester: "2021-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1022VSPppQvXhDZxaYBqz1NW_oIbtCyGH/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(12 puntos) Usando el método de Euler hacia adelante y el Runge-Kutta de cuarto
orden, resolver la siguiente ecuación diferencial de forma analítica:

$$
y'=-y^{1{,}5}+1
$$

con $h=0{,}1$; $0{,}05$ y $0{,}025$, donde $y(0)=10$. Mostrar las soluciones
para $0\lt t\le1{,}0$.

{{< details "Solución" >}}

Sea $f(y)=1-y^{1{,}5}$. **Euler hacia adelante** usa una sola pendiente por
paso:

$$
y_{n+1}=y_n+h\,f(y_n)
$$

**Runge-Kutta de cuarto orden** promedia cuatro:

$$
k_1=f(y_n),\qquad k_2=f\left(y_n+\tfrac h2k_1\right),\qquad k_3=f\left(y_n+\tfrac h2k_2\right)
$$

$$
k_4=f(y_n+hk_3),\qquad y_{n+1}=y_n+\frac h6(k_1+2k_2+2k_3+k_4)
$$

A mano, el primer paso de Euler con $h=0{,}1$ es:

$$
y_1=10+0{,}1\left(1-10^{1{,}5}\right)=10-3{,}0623=6{,}9377
$$

Este programa hace los dos métodos con los tres pasos:

```fortran
program euler_rk4
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp) :: h(3) = [0.1_dp, 0.05_dp, 0.025_dp]
  real(dp) :: ye, yr, k1, k2, k3, k4
  integer :: i, j, n

  do j = 1, 3
    n = nint(1.0_dp/h(j))
    ye = 10.0_dp
    yr = 10.0_dp
    write(*, '(a,f6.3)') "h =", h(j)
    do i = 1, n
      ye = ye + h(j)*f(ye)
      k1 = f(yr)
      k2 = f(yr + h(j)*k1/2)
      k3 = f(yr + h(j)*k2/2)
      k4 = f(yr + h(j)*k3)
      yr = yr + h(j)*(k1 + 2*k2 + 2*k3 + k4)/6
      write(*, '(f8.3,2f10.4)') i*h(j), ye, yr
    end do
  end do

contains

  real(dp) function f(y)
    real(dp), intent(in) :: y
    f = 1 - y**1.5_dp
  end function f

end program euler_rk4
```

**Solución analítica.** La ecuación es separable:

$$
t=\int_y^{10}\frac{dy}{y^{3/2}-1}
$$

Con $u=\sqrt y$ y $dy=2u\,du$, el integrando se descompone en fracciones
parciales:

$$
\frac{2u}{u^3-1}=\frac23\left[\frac1{u-1}-\frac{u-1}{u^2+u+1}\right]
$$

Al integrar se define:

$$
H(u)=\frac23\ln(u-1)-\frac13\ln(u^2+u+1)+\frac2{\sqrt3}\arctan\frac{2u+1}{\sqrt3}
$$

La solución queda en forma implícita:

$$
t=H(\sqrt{10})-H(\sqrt y),\qquad H(\sqrt{10})=1{,}17625
$$

Para cada $t$ se halla $y$ resolviendo esta ecuación, por ejemplo con bisección.

**Comparación.** Euler con los tres pasos:

| $t$ | $h=0{,}1$ | $h=0{,}05$ | $h=0{,}025$ | Analítica |
| --- | --------- | ---------- | ----------- | --------- |
| 0,1 | 6,9377    | 7,2866     | 7,4209      | 7,5371    |
| 0,2 | 5,2104    | 5,6025     | 5,7649      | 5,9107    |
| 0,3 | 4,1210    | 4,4822     | 4,6392      | 4,7838    |
| 0,4 | 3,3844    | 3,6990     | 3,8405      | 3,9732    |
| 0,5 | 2,8618    | 3,1308     | 3,2548      | 3,3728    |
| 0,6 | 2,4777    | 2,7064     | 2,8139      | 2,9174    |
| 0,7 | 2,1877    | 2,3821     | 2,4749      | 2,5651    |
| 0,8 | 1,9641    | 2,1297     | 2,2098      | 2,2882    |
| 0,9 | 1,7888    | 1,9303     | 1,9994      | 2,0676    |
| 1,0 | 1,6496    | 1,7708     | 1,8306      | 1,8898    |

Runge-Kutta con los tres pasos:

| $t$ | $h=0{,}1$ | $h=0{,}05$ | $h=0{,}025$ | Analítica |
| --- | --------- | ---------- | ----------- | --------- |
| 0,1 | 7,5376    | 7,5372     | 7,5371      | 7,5371    |
| 0,2 | 5,9112    | 5,9108     | 5,9107      | 5,9107    |
| 0,3 | 4,7842    | 4,7838     | 4,7838      | 4,7838    |
| 0,4 | 3,9735    | 3,9732     | 3,9732      | 3,9732    |
| 0,5 | 3,3731    | 3,3728     | 3,3728      | 3,3728    |
| 0,6 | 2,9176    | 2,9174     | 2,9174      | 2,9174    |
| 0,7 | 2,5653    | 2,5651     | 2,5651      | 2,5651    |
| 0,8 | 2,2883    | 2,2882     | 2,2882      | 2,2882    |
| 0,9 | 2,0677    | 2,0676     | 2,0676      | 2,0676    |
| 1,0 | 1,8899    | 1,8898     | 1,8898      | 1,8898    |

{{< svg src="euler.typ" alt="Solución analítica entre t igual a 0 y 1, que baja de 10 a 1,89, con los puntos de Euler por debajo de la curva y los de Runge-Kutta sobre ella" >}}

Euler queda por debajo de la solución, y su error se reduce más o menos a la
mitad con el paso. Runge-Kutta con $h=0{,}1$ ya es más exacto que Euler con
$h=0{,}025$. La solución tiende a $y=1$, donde $f(y)=0$.

{{< /details >}}

## Problema 2

(8 puntos) El diseño de un avión nuevo tiene el tanque de combustible en el ala.
A partir de dibujos a escala de su sección transversal, se determina la
profundidad del tanque a intervalos de 150 mm. El tanque mantiene esta sección
transversal en toda su longitud de 3 metros. Calcule su volumen en litros, use
la regla de 1/3 de Simpson y la regla del trapecio y compare sus respuestas.

{{< svg src="tanque.typ" alt="Sección del ala con once profundidades cada 150 mm: 270, 318, 360, 390, 405, 414, 420, 423, 420, 405 y 375 mm" >}}

{{< details "Solución" >}}

Las once profundidades dan 10 intervalos de $h=0{,}15$ m, un número par, así que
se puede usar la regla de 1/3 de Simpson. Las sumas, en milímetros, son:

- extremos: $270+375=645$
- posiciones impares: $318+390+414+423+405=1950$
- posiciones pares interiores: $360+405+420+420=1605$

**Trapecio.** El área de la sección es:

$$
A_T=0{,}15\left(\frac{0{,}645}2+1{,}950+1{,}605\right)=0{,}581625\ \text{m}^2
$$

**Simpson 1/3.** El área de la sección es:

$$
A_S=\frac{0{,}15}3\left[0{,}645+4(1{,}950)+2(1{,}605)\right]=0{,}582750\ \text{m}^2
$$

El volumen es el área por la longitud de 3 m, y $1\ \text{m}^3=1000$ litros:

$$
V_T=1744{,}9\ \text{L},\qquad V_S=1748{,}3\ \text{L}
$$

La diferencia es de 3,4 litros, un 0,2 %. La regla del trapecio da un poco menos
porque el perfil es cóncavo hacia abajo y las cuerdas quedan dentro de él.

{{< /details >}}
