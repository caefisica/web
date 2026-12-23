---
title: "Física Computacional II: examen sustitutorio 2022-I"
layout: "exam"
exam: "Examen sustitutorio"
semester: "2022-I"
author: "erich-victor-manrique-castillo"
original: "https://drive.google.com/file/d/1Qgf_6o6w1dMDWhsydDDBXOjZvOWV8aMr/view"
date: 2026-12-22
draft: false
math: true
---

Duración: de 2 pm a 4 pm. La respuesta 1 se entrega como imagen o PDF, y las
demás como archivos `.f95`.

## Problema 1

Demuestre analíticamente que

$$
f_i' = \frac{-f_{i+2}+8f_{i+1}-8f_{i-1}+f_{i-2}}{12h}+O(h^4)
$$

{{< details "Solución" >}}

Se desarrolla $f$ en serie de Taylor alrededor de $x_i$. Al restar los puntos
simétricos se cancelan las derivadas pares:

$$
f_{i+1}-f_{i-1} = 2hf_i'+\frac{h^3}{3}f_i'''+\frac{h^5}{60}f_i^{(5)}+\cdots
$$

$$
f_{i+2}-f_{i-2} = 4hf_i'+\frac{8h^3}{3}f_i'''+\frac{8h^5}{15}f_i^{(5)}+\cdots
$$

Se multiplica la primera por 8 y se le resta la segunda. Los términos con $h^3$
se cancelan:

$$
8(f_{i+1}-f_{i-1})-(f_{i+2}-f_{i-2}) = 12hf_i'-\frac{2h^5}{5}f_i^{(5)}+\cdots
$$

Se despeja $f_i'$:

$$
f_i' = \frac{-f_{i+2}+8f_{i+1}-8f_{i-1}+f_{i-2}}{12h}+\frac{h^4}{30}f_i^{(5)}+\cdots
$$

El primer término que se omite es proporcional a $h^4$, que es lo que se quería
demostrar.

{{< /details >}}

## Problema 2

Resuelva la ecuación diferencial

$$
y'+e^{xy}y = 2x+1, \qquad y(0)=1
$$

por el método de Runge-Kutta de segundo orden con $h = 0{,}5$. Guarde los puntos
en un archivo `.txt`.

{{< details "Solución" >}}

Se escribe $y'=f(x,y)=2x+1-e^{xy}y$. En cada paso $k_1=hf(x,y)$,
$k_2=hf(x+h,y+k_1)$ y $y$ aumenta en $(k_1+k_2)/2$.

```fortran
program edo
  implicit none
  real :: x, y, k1, k2, h
  integer :: i
  h = 0.5
  x = 0.0
  y = 1.0
  open(10, file='edo.txt')
  write(10, *) x, y
  do i = 1, 4
    k1 = h*f(x, y)
    k2 = h*f(x + h, y + k1)
    y = y + (k1 + k2)/2
    x = x + h
    write(10, *) x, y
  end do
  close(10)
contains
  real function f(x, y)
    real, intent(in) :: x, y
    f = 2*x + 1 - exp(x*y)*y
  end function f
end program edo
```

La hoja no dice hasta qué $x$ calcular; aquí se llega a 2. La última columna
repite el cálculo con $h=0{,}01$:

| $x$ | $y$ con $h=0{,}5$ | $y$ con $h=0{,}01$ |
| --- | ----------------- | ------------------ |
| 0,5 | 1,0878            | 1,0721             |
| 1,0 | 0,9600            | 1,0758             |
| 1,5 | 0,2408            | 0,9747             |
| 2,0 | −29,94            | 0,8830             |

Con $h=0{,}5$ el método es inestable. El término $e^{xy}y$ cambia muy rápido con
$y$ cuando $x$ crece, y el paso es demasiado grande. Los valores solo son
aceptables hasta cerca de $x=0{,}5$. Para describir bien la solución hay que
reducir $h$.

{{< /details >}}

## Problema 3

Una estrella binaria está formada por dos estrellas que se mueven alrededor de
su centro de masa. Las masas son $m_1 = 2\times10^{30}$ kg y $m_2 = 2m_1$, y las
órbitas son coplanares. Con el origen en el centro de masa, en $t=0$ se tiene
$\vec r_1 = 1{,}5\times10^{11}\,\hat x$ m y $\vec v_1 = 0{,}33\times10^4\,\hat
y$ m/s. Use la segunda ley de Newton y la ley de gravitación, y guarde las
posiciones para graficar las órbitas.

**Nota:** la hoja dice "2×1030 kg". Es $2\times10^{30}$ kg, cerca de la masa del
Sol.

{{< details "Solución" >}}

El centro de masa está en reposo en el origen. Por eso la segunda estrella
cumple en todo momento

$$
\vec r_2 = -\frac{m_1}{m_2}\vec r_1 = -\frac12\vec r_1, \qquad \vec v_2 = -\frac12\vec v_1
$$

La fuerza sobre la primera estrella es

$$
\vec F_1 = \frac{Gm_1m_2}{|\vec r_2-\vec r_1|^3}(\vec r_2-\vec r_1), \qquad \vec F_2=-\vec F_1
$$

El programa usa Verlet en forma de velocidades, que conserva bien la energía en
las órbitas:

```fortran
program estrellas
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: G = 6.674e-11_dp, m1 = 2e30_dp, m2 = 4e30_dp
  real(dp), parameter :: dt = 10.0_dp
  real(dp) :: r1(2), r2(2), v1(2), v2(2), f(2)
  integer :: i
  r1 = [1.5e11_dp, 0.0_dp]
  v1 = [0.0_dp, 0.33e4_dp]
  r2 = -m1/m2*r1
  v2 = -m1/m2*v1
  open(10, file='orbitas.txt')
  f = fuerza()
  do i = 0, 2400000
    if (mod(i, 2000) == 0) write(10, *) i*dt, r1, r2
    v1 = v1 + f/m1*dt/2
    v2 = v2 - f/m2*dt/2
    r1 = r1 + v1*dt
    r2 = r2 + v2*dt
    f = fuerza()
    v1 = v1 + f/m1*dt/2
    v2 = v2 - f/m2*dt/2
  end do
  close(10)
contains
  function fuerza() result(f)
    real(dp) :: f(2), d(2)
    d = r2 - r1
    f = G*m1*m2*d/sqrt(sum(d**2))**3
  end function fuerza
end program estrellas
```

{{< svg src="orbitas.typ" alt="Órbitas de las dos estrellas: dos elipses muy alargadas con un foco común en el centro de masa, la de la estrella 1 el doble de grande que la de la estrella 2" >}}

Las dos órbitas son elipses con un foco en el centro de masa. La de $m_1$ es el
doble de grande. El periodo es $1{,}197\times10^7$ s, unos 139 días.

La velocidad inicial es pequeña, así que las elipses son muy alargadas, con
excentricidad 0,986. Las estrellas empiezan a $2{,}25\times10^{11}$ m una de
otra y se acercan hasta $1{,}6\times10^9$ m. Ahí se mueven muy rápido, y el paso
debe ser corto. Con $dt=3600$ s la órbita sale mal; el programa usa $dt=10$ s.

{{< /details >}}

## Problema 4

Calcule por el método de Monte Carlo el volumen del sólido que está sobre el
cono $z^2 = x^2+y^2$ y dentro de la esfera $x^2+y^2+(z-1)^2 = 1$. Use la caja
$-1\le x\le1$, $-1\le y\le1$, $0\le z\le2$, de volumen 8 u³.

{{< svg src="cono-esfera.typ" alt="Sólido con forma de cono de helado: un cono con el vértice en el origen, cubierto por la mitad superior de una esfera de radio 1 centrada en z = 1" >}}

{{< details "Solución" >}}

Se eligen puntos al azar en la caja y se cuenta la fracción que cumple las dos
condiciones, $z^2\ge x^2+y^2$ y $x^2+y^2+(z-1)^2\le1$. El volumen es 8 por esa
fracción.

```fortran
program cono
  implicit none
  integer, parameter :: n = 1000000
  integer :: i, dentro
  real :: p(3), v
  dentro = 0
  do i = 1, n
    call random_number(p)
    p = 2*p - [1.0, 1.0, 0.0]
    if (p(3)**2 >= p(1)**2 + p(2)**2 .and. &
        p(1)**2 + p(2)**2 + (p(3) - 1)**2 <= 1) dentro = dentro + 1
  end do
  v = 8.0*dentro/n
  print *, v, sqrt(v*(8 - v)/n)
end program cono
```

Una corrida con un millón de puntos da $V = 3{,}139\pm0{,}004$ u³. El resultado
cambia un poco en cada corrida.

El valor exacto es la suma del cono, de radio 1 y altura 1, y de media esfera de
radio 1:

$$
V = \frac\pi3+\frac{2\pi}3 = \pi
$$

{{< /details >}}
