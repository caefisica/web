---
title: "Física Computacional I: examen final 2020-I (Arbañil)"
layout: "exam"
exam: "Examen final (Arbañil)"
semester: "2020-I"
author: "jose-domingo-arbanil-vela"
original: "https://drive.google.com/file/d/1aeqKfwXpiC_o_HeuOJ59SlqM86LJq1X7/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

En el núcleo de la mecánica cuántica se encuentra el dualismo entre partículas y
ondas, por el cual una partícula (por ejemplo, un electrón) mostrará el
comportamiento de partícula u onda de acuerdo con las características del
sistema y las cantidades que queremos medir. La ecuación de Schrödinger es la
ecuación fundamental de la mecánica cuántica, y sus soluciones nos proporcionan
la descripción ondulatoria de las partículas y su evolución temporal al
interactuar entre sí o con potenciales externos.

En este experimento, consideraremos una ecuación de Schrödinger independiente
del tiempo para una partícula en una dimensión, dada por la ecuación:

$$
\frac{d^2\varphi(x)}{dx^2}+k^2(x)\varphi(x)=0
$$

con

$$
k^2(x)=\frac{2m}{\hbar^2}\left[E-V(x)\right]
$$

en donde $\hbar=h/(2\pi)$, siendo $h=6{,}62607\times10^{-34}\ \text{J s}$ la
constante de Planck, $m$ la masa de una partícula (por ejemplo, un electrón,
$m=9{,}10938\times10^{-31}\ \text{kg}$) y $E$ la energía del electrón, igual a
25 J. El pozo de potencial que la partícula debe atravesar está representado por
la siguiente figura:

{{< svg src="pozo.typ" alt="Pozo cuadrado: V vale V0 para x menor que −2 y para x mayor que 2, y cero entre −2 y 2" >}}

Calcular, de manera analítica y numérica, la función $\varphi(x)$ en cada uno de
los siguientes intervalos:

- $-\infty\lt x\lt-2$, considerar $V(x)=V_0=41\ \text{J}$.
- $-2\le x\le2$, considerar $V(x)=V_0=0\ \text{J}$.
- $2\lt x\lt\infty$, considerar $V(x)=V_0=41\ \text{J}$.

**Nota:** el examen da las energías en joules. Para un electrón son valores
enormes: con ellos $k=6{,}4\times10^{19}\ \text{m}^{-1}$, y la función oscilaría
unas $4\times10^{19}$ veces dentro del pozo. En la parte numérica usamos
electronvoltios para la energía y angstroms para $x$, que son las unidades
propias de un pozo atómico. La parte analítica vale en cualquier sistema de
unidades.

{{< details "Solución" >}}

**Solución analítica.** Se definen dos constantes positivas, una para dentro del
pozo y otra para fuera:

$$
k=\frac{\sqrt{2mE}}{\hbar},\qquad \kappa=\frac{\sqrt{2m(V_0-E)}}{\hbar}
$$

Sea $a=2$ el semiancho del pozo. Fuera, $E\lt V_0$ y la ecuación es
$\varphi''=\kappa^2\varphi$, con soluciones exponenciales. Dentro es
$\varphi''=-k^2\varphi$, con soluciones oscilantes.

En $x\lt-2$ se descarta $e^{-\kappa x}$, que crece sin límite cuando
$x\to-\infty$. Queda, salvo una constante de normalización $A$:

$$
\varphi(x)=A\,e^{\kappa(x+2)}\qquad(x\lt-2)
$$

La función y su derivada son continuas en $x=-2$, donde valen $A$ y $\kappa A$.
Eso fija la solución en el pozo:

$$
\varphi(x)=A\left[\cos k(x+2)+\frac{\kappa}{k}\operatorname{sen}k(x+2)\right]\qquad(-2\le x\le2)
$$

En $x\gt2$ aparecen, en general, las dos exponenciales:

$$
\varphi(x)=C\,e^{\kappa(x-2)}+D\,e^{-\kappa(x-2)}\qquad(x\gt2)
$$

La continuidad en $x=2$ da:

$$
C=\frac12\left[\varphi(2)+\frac{\varphi'(2)}{\kappa}\right],\qquad D=\frac12\left[\varphi(2)-\frac{\varphi'(2)}{\kappa}\right]
$$

Un estado ligado necesita $C=0$, para que $\varphi\to0$ cuando $x\to\infty$. Esa
condición solo se cumple para ciertas energías:

$$
2k\kappa\cos(4k)+(\kappa^2-k^2)\operatorname{sen}(4k)=0
$$

**Valores numéricos.** En estas unidades
$2m/\hbar^2=0{,}262468\ \text{eV}^{-1}\,\text{Å}^{-2}$, y con $E=25$ y $V_0=41$:

$$
k=2{,}5616\ \text{Å}^{-1},\qquad \kappa=2{,}0493\ \text{Å}^{-1}
$$

Con $A=1$ resultan $\varphi(2)=-1{,}2668$, $C=-0{,}5163$ y $D=-0{,}7505$. Como
$C\ne0$, la energía $E=25$ no es un nivel del pozo y la solución crece a la
derecha. Los niveles, raíces de la condición anterior, son 1,766; 7,021; 15,604;
27,099 y 39,741 eV.

**Solución numérica.** Se escribe la ecuación como un sistema de primer orden,
$y_1=\varphi$ y $y_2=\varphi'$, y se integra con Runge-Kutta de cuarto orden
desde $x=-4$. Los valores iniciales salen de la exponencial de la izquierda. El
paso $h=0{,}001$ hace que los bordes $x=\pm2$ coincidan con nodos, y el
potencial se toma en el punto medio de cada paso.

```fortran
program pozo
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: c = 0.262468_dp    ! 2m/hbar^2 en 1/(eV A^2)
  real(dp), parameter :: E = 25.0_dp, V0 = 41.0_dp
  real(dp), parameter :: h = 0.001_dp
  real(dp) :: x, y(2), k1(2), k2(2), k3(2), k4(2), q
  integer :: i

  x = -4.0_dp
  y = [exp(-2*sqrt(c*(V0 - E))), 0.0_dp]
  y(2) = sqrt(c*(V0 - E))*y(1)
  do i = 1, 8000
    q = c*(E - V(x + h/2))                  ! constante en cada paso
    k1 = f(y)
    k2 = f(y + h*k1/2)
    k3 = f(y + h*k2/2)
    k4 = f(y + h*k3)
    y = y + h*(k1 + 2*k2 + 2*k3 + k4)/6
    x = -4.0_dp + i*h
    if (mod(i, 1000) == 0) write(*, '(f6.1,f12.5)') x, y(1)
  end do

contains

  real(dp) function V(x)
    real(dp), intent(in) :: x
    V = merge(0.0_dp, V0, abs(x) <= 2)
  end function V

  function f(y) result(d)
    real(dp), intent(in) :: y(2)
    real(dp) :: d(2)
    d = [y(2), -q*y(1)]
  end function f

end program pozo
```

La comparación con la fórmula es:

| $x$ (Å) | Runge-Kutta  | Analítica    |
| ------- | ------------ | ------------ |
| $-3$    | $0{,}12883$  | $0{,}12883$  |
| $-2$    | $1{,}00000$  | $1{,}00000$  |
| $-1$    | $-0{,}39803$ | $-0{,}39803$ |
| $0$     | $-0{,}33413$ | $-0{,}33413$ |
| $1$     | $0{,}95700$  | $0{,}95700$  |
| $2$     | $-1{,}26685$ | $-1{,}26685$ |
| $3$     | $-4{,}10464$ | $-4{,}10460$ |
| $4$     | $-31{,}1230$ | $-31{,}1227$ |

La figura muestra la solución para $E=25$ y la del nivel más cercano,
$E=27{,}099$, que sí se anula lejos del pozo.

{{< svg src="onda.typ" alt="Dos funciones de onda en el pozo: la de E igual a 25 oscila dentro y crece en valor absoluto para x mayor que 2; la de E igual a 27,1 decae a los dos lados" >}}

{{< /details >}}
