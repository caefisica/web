---
title: "Física Computacional I: examen sustitutorio 2021-I (Arbañil)"
layout: "exam"
exam: "Examen sustitutorio (Arbañil)"
semester: "2021-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1rf9XCH9jAd79jelABQOuWAP1HpMFfajK/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Usando el método de Newton-Raphson, resuelva la siguiente ecuación y encuentre
la presión $p$ de forma analítica para $\rho=1{,}0\times10^{15}\ \text{g/cm}^3$
(3-7 puntos):

$$
\rho=p_0\left(\frac{p}{k\,p_0}\right)^{1/\Gamma}+\frac{p}{\Gamma-1}
$$

donde $\rho$, $p$ y $p_0$ están en $\text{g/cm}^3$, $k=0{,}0195$,
$\Gamma=2{,}34$ y $p_0=1{,}67\times10^{14}\ \text{g/cm}^3$.

{{< details "Solución" >}}

La presión aparece dentro de una potencia y también fuera de ella, así que no se
puede despejar con funciones elementales. La parte analítica consiste en
preparar la función y su derivada para el método.

**Planteamiento.** Conviene usar la variable sin dimensiones $q=p/p_0$, porque
$p$ y $\rho$ son números muy grandes. Al dividir la ecuación entre $p_0$:

$$
F(q)=\left(\frac qk\right)^{1/\Gamma}+\frac q{\Gamma-1}-\frac\rho{p_0}=0
$$

Aquí $\rho/p_0=5{,}98802$. La derivada es:

$$
F'(q)=\frac1{\Gamma q}\left(\frac qk\right)^{1/\Gamma}+\frac1{\Gamma-1}
$$

Como $F'(q)\gt0$ para $q\gt0$, la raíz es única. El método repite
$q_{n+1}=q_n-F(q_n)/F'(q_n)$.

**Cálculo.** Con $q_0=1$ se obtiene $F(1)=0{,}13790$ y $F'(1)=3{,}04527$:

| $n$ | $q_n$      | $F(q_n)$                |
| --- | ---------- | ----------------------- |
| 0   | 1,00000000 | $1{,}379\times10^{-1}$  |
| 1   | 0,95471665 | $-1{,}383\times10^{-3}$ |
| 2   | 0,95516170 | $-1{,}402\times10^{-7}$ |
| 3   | 0,95516175 | $0$                     |

Entonces:

$$
p=0{,}95516\,p_0\approx1{,}595\times10^{14}\ \text{g/cm}^3
$$

El último valor de $F$ es cero dentro de la precisión del cálculo. El programa
es:

```fortran
program presion
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: k = 0.0195_dp, gam = 2.34_dp
  real(dp), parameter :: p0 = 1.67e14_dp, rho = 1.0e15_dp
  real(dp) :: q, dq
  integer :: i

  q = 1.0_dp                        ! q = p/p0
  do i = 1, 20
    dq = -f(q)/df(q)
    q = q + dq
    write(*, '(i3,f14.8,es16.6)') i, q, q*p0
    if (abs(dq) < 1.0e-10_dp) exit
  end do

contains

  real(dp) function f(q)
    real(dp), intent(in) :: q
    f = (q/k)**(1/gam) + q/(gam - 1) - rho/p0
  end function f

  real(dp) function df(q)
    real(dp), intent(in) :: q
    df = (q/k)**(1/gam)/(gam*q) + 1/(gam - 1)
  end function df

end program presion
```

{{< /details >}}

## Problema 2

Usando el método de Runge-Kutta de cuarto orden, resolver las siguientes
ecuaciones diferenciales (5-5 puntos):

- a) $y'=\dfrac{5x^2-y}{e^{x+y}}$, con $h=0{,}05$ para $0\lt x\le1{,}0$, donde
  $y(0)=1$.

- b) $y'=(x+y)\operatorname{sen}(xy)$, con $h=0{,}05$ para $0\lt x\le1{,}0$,
  donde $y(0)=5$.

{{< details "Solución" >}}

En cada paso se calculan cuatro pendientes:

$$
k_1=f(x_n,y_n),\qquad k_2=f\left(x_n+\tfrac h2,\ y_n+\tfrac h2k_1\right)
$$

$$
k_3=f\left(x_n+\tfrac h2,\ y_n+\tfrac h2k_2\right),\qquad k_4=f(x_n+h,\ y_n+hk_3)
$$

$$
y_{n+1}=y_n+\frac h6(k_1+2k_2+2k_3+k_4)
$$

El programa resuelve las dos ecuaciones a la vez: guarda la primera en `y(1)` y
la segunda en `y(2)`.

```fortran
program rk4
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: h = 0.05_dp
  real(dp) :: x, y(2), k1(2), k2(2), k3(2), k4(2)
  integer :: i

  y = [1.0_dp, 5.0_dp]
  do i = 1, 20
    x = (i - 1)*h
    k1 = f(x, y)
    k2 = f(x + h/2, y + h*k1/2)
    k3 = f(x + h/2, y + h*k2/2)
    k4 = f(x + h, y + h*k3)
    y = y + h*(k1 + 2*k2 + 2*k3 + k4)/6
    write(*, '(f6.2,2f10.4)') x + h, y
  end do

contains

  function f(x, y) result(d)
    real(dp), intent(in) :: x, y(2)
    real(dp) :: d(2)
    d(1) = (5*x**2 - y(1))/exp(x + y(1))
    d(2) = (x + y(2))*sin(x*y(2))
  end function f

end program rk4
```

Los resultados son:

| $x$  | a) $y$ | b) $y$ |
| ---- | ------ | ------ |
| 0,05 | 0,9821 | 5,0315 |
| 0,10 | 0,9656 | 5,1271 |
| 0,15 | 0,9507 | 5,2881 |
| 0,20 | 0,9378 | 5,5132 |
| 0,25 | 0,9271 | 5,7927 |
| 0,30 | 0,9189 | 6,1011 |
| 0,35 | 0,9133 | 6,3932 |
| 0,40 | 0,9104 | 6,6128 |
| 0,45 | 0,9104 | 6,7182 |
| 0,50 | 0,9131 | 6,7003 |
| 0,55 | 0,9185 | 6,5786 |
| 0,60 | 0,9267 | 6,3835 |
| 0,65 | 0,9375 | 6,1431 |
| 0,70 | 0,9507 | 5,8782 |
| 0,75 | 0,9662 | 5,6030 |
| 0,80 | 0,9838 | 5,3261 |
| 0,85 | 1,0034 | 5,0531 |
| 0,90 | 1,0246 | 4,7873 |
| 0,95 | 1,0474 | 4,5307 |
| 1,00 | 1,0716 | 4,2846 |

En a) la solución baja mientras $y\gt5x^2$ y después sube. En b) sube mientras
$xy\lt\pi$ y baja cuando el seno se vuelve negativo.

{{< /details >}}
