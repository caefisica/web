---
title: "Física Computacional I: examen sustitutorio 2020-I (Arbañil)"
layout: "exam"
exam: "Examen sustitutorio (Arbañil)"
semester: "2020-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/19GicBWjA1GEC1PI_8xnX-lo84CFRyVFf/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Usando el método de Newton-Raphson, resuelva la siguiente ecuación y encuentre
la presión $p$ de forma analítica y numérica para
$\rho=1{,}0\times10^{15}\ \text{g/cm}^3$ (3-7 puntos):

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

Usando el método de Runge-Kutta de cuarto orden, resolver la siguiente ecuación
diferencial de forma analítica y numérica (5-5 puntos):

$$
y'=-y^{1{,}5}+1
$$

con $h=0{,}1$, donde $y(0)=10$. Mostrar las soluciones para $0\lt t\le1{,}0$.

{{< details "Solución" >}}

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

**Solución numérica.** Con $f(y)=1-y^{1{,}5}$, cada paso de Runge-Kutta calcula:

$$
k_1=f(y_n),\qquad k_2=f\left(y_n+\tfrac h2k_1\right),\qquad k_3=f\left(y_n+\tfrac h2k_2\right)
$$

$$
k_4=f(y_n+hk_3),\qquad y_{n+1}=y_n+\frac h6(k_1+2k_2+2k_3+k_4)
$$

El primer paso, con $h=0{,}1$ y $y_0=10$, da $y_1=7{,}5376$. Al repetirlo hasta
$t=1$:

| $t$ | Runge-Kutta | Analítica |
| --- | ----------- | --------- |
| 0,1 | 7,5376      | 7,5371    |
| 0,2 | 5,9112      | 5,9107    |
| 0,3 | 4,7842      | 4,7838    |
| 0,4 | 3,9735      | 3,9732    |
| 0,5 | 3,3731      | 3,3728    |
| 0,6 | 2,9176      | 2,9174    |
| 0,7 | 2,5653      | 2,5651    |
| 0,8 | 2,2883      | 2,2882    |
| 0,9 | 2,0677      | 2,0676    |
| 1,0 | 1,8899      | 1,8898    |

El error no pasa de $5\times10^{-4}$. El programa está en el
[examen final 2021-I](../examen-final-arbanil-2021-i/#problema-1), que resuelve
la misma ecuación con tres pasos distintos.

{{< /details >}}
