---
title: "Mecánica Cuántica I: examen final 2018-II"
layout: "exam"
exam: "Examen final"
semester: "2018-II"
author: "pablo-rivera"
date: 2026-12-22
draft: false
math: true
---

Examen del 23 de noviembre de 2018, titulado «Segundo Examen».

## Problema 1

Para un oscilador armónico, demuestre que

- (a) $[\hat a,\hat a^\dagger]=1$.
- (b) $[\hat a^\dagger,\hat a]=-1$.
- (c) $e^{\lambda\hat a}\,\hat a^\dagger e^{-\lambda\hat a}=\hat
  a^\dagger+\lambda$.
- (d) $e^{\lambda\hat a^\dagger}\hat a\,e^{-\lambda\hat a^\dagger}=\hat
  a-\lambda$.

{{< details "Solución" >}}

**(a) Conmutador.** Los operadores se definen por

$$
\hat a=\sqrt{\frac{m\omega}{2\hbar}}\left(\hat x+\frac{i\hat p}{m\omega}\right),\qquad\hat a^\dagger=\sqrt{\frac{m\omega}{2\hbar}}\left(\hat x-\frac{i\hat p}{m\omega}\right)
$$

Los conmutadores $[\hat x,\hat x]$ y $[\hat p,\hat p]$ son nulos, y $[\hat
x,\hat p]=i\hbar$. Entonces

$$
[\hat a,\hat a^\dagger]=\frac{m\omega}{2\hbar}\cdot\frac{i}{m\omega}\left(-[\hat x,\hat p]+[\hat p,\hat x]\right)=\frac{i}{2\hbar}(-2i\hbar)=1
$$

**(b) Orden inverso.** Al cambiar el orden de un conmutador cambia el signo:
$[\hat a^\dagger,\hat a]=-[\hat a,\hat a^\dagger]=-1$.

**(c) Primera exponencial.** Sea $\hat f(\lambda)=e^{\lambda\hat a}\,\hat
a^\dagger e^{-\lambda\hat a}$. Su derivada es

$$
\frac{d\hat f}{d\lambda}=e^{\lambda\hat a}\,(\hat a\hat a^\dagger-\hat a^\dagger\hat a)\,e^{-\lambda\hat a}=e^{\lambda\hat a}\,[\hat a,\hat a^\dagger]\,e^{-\lambda\hat a}=1
$$

Con $\hat f(0)=\hat a^\dagger$ se integra y resulta $\hat f(\lambda)=\hat
a^\dagger+\lambda$.

**(d) Segunda exponencial.** Con $\hat g(\lambda)=e^{\lambda\hat a^\dagger}\hat
a\,e^{-\lambda\hat a^\dagger}$ se procede igual:

$$
\frac{d\hat g}{d\lambda}=e^{\lambda\hat a^\dagger}[\hat a^\dagger,\hat a]\,e^{-\lambda\hat a^\dagger}=-1
$$

Como $\hat g(0)=\hat a$, se obtiene $\hat g(\lambda)=\hat a-\lambda$.

{{< /details >}}

## Problema 2

En un pozo de potencial simétrico de barreras infinitas y de ancho
$L=50\ \text{Å}$ se encuentran electrones que se mueven sin irradiar en
determinados niveles de energía. Determine los autovalores de energía y las
autofunciones de energía para los electrones, que poseen una masa efectiva
$m^\ast=0{,}067\,m_e$ dentro del pozo.

{{< details "Solución" >}}

El pozo va de $-L/2$ a $L/2$. Dentro de él,

$$
\;-\frac{\hbar^2}{2m^\ast}\frac{d^2\varphi}{dx^2}=E\varphi,\qquad\varphi\left(\pm\frac L2\right)=0
$$

**Autofunciones.** El potencial es simétrico y las soluciones tienen paridad
definida:

$$
\varphi_n(x)=\begin{cases}\sqrt{\dfrac2L}\cos\dfrac{n\pi x}{L},&n=1,3,5,\ldots\\[2ex]\sqrt{\dfrac2L}\operatorname{sen}\dfrac{n\pi x}{L},&n=2,4,6,\ldots\end{cases}
$$

Fuera del pozo $\varphi_n=0$.

**Autovalores.** Las condiciones de borde exigen $k_n=n\pi/L$, y

$$
E_n=\frac{n^2\pi^2\hbar^2}{2m^\ast L^2}
$$

Con los datos,

$$
E_1=\frac{\pi^2(1{,}055\times10^{-34})^2}{2(0{,}067)(9{,}11\times10^{-31})(50\times10^{-10})^2}\ \text{J}=3{,}60\times10^{-20}\ \text{J}\approx0{,}224\ \text{eV}
$$

$$
E_n\approx0{,}224\,n^2\ \text{eV}
$$

Los primeros niveles son $0{,}224$, $0{,}898$ y $2{,}02$ eV. La masa efectiva
pequeña los hace unas $15$ veces mayores que los de un electrón libre en el
mismo pozo.

{{< /details >}}

## Problema 3

Se tiene un pozo de potencial de barreras finitas

$$
V(x)=\begin{cases}V_b,&x\lt-L/2\\0,&-L/2\lt x\lt L/2\\V_b,&x\gt L/2\end{cases}
$$

Analice el problema y encuentre la ecuación característica que nos permite
calcular los autovalores de energía de los estados ligados de manera numérica.

{{< details "Solución" >}}

Para un estado ligado, $0\lt E\lt V_b$. Se definen

$$
k=\frac{\sqrt{2mE}}{\hbar},\qquad\kappa=\frac{\sqrt{2m(V_b-E)}}{\hbar}
$$

Dentro del pozo la función oscila con número de onda $k$. Fuera decae como
$e^{-\kappa|x|}$. Como el potencial es simétrico, las soluciones son pares o
impares, y basta exigir la continuidad de $\varphi$ y $\varphi'$ en $x=L/2$.

**Estados pares.** Con $\varphi=A\cos kx$ dentro y $\varphi=Be^{-\kappa x}$ para
$x\gt L/2$,

$$
A\cos\frac{kL}{2}=Be^{-\kappa L/2},\qquad kA\operatorname{sen}\frac{kL}{2}=\kappa Be^{-\kappa L/2}
$$

Al dividir las dos igualdades,

$$
k\tan\frac{kL}{2}=\kappa
$$

**Estados impares.** Con $\varphi=A\operatorname{sen} kx$ dentro, el mismo
procedimiento da

$$
k\cot\frac{kL}{2}=-\kappa
$$

**Ecuación característica.** Las dos condiciones se reúnen en una sola:

$$
\left(k\tan\frac{kL}{2}-\kappa\right)\left(k\cot\frac{kL}{2}+\kappa\right)=0\quad\Longrightarrow\quad\tan kL=\frac{2k\kappa}{k^2-\kappa^2}
$$

**Solución numérica.** Con $z=kL/2$ y $z_0=\frac{L}{2\hbar}\sqrt{2mV_b}$ se
tiene $\kappa L/2=\sqrt{z_0^2-z^2}$. Hay que buscar las raíces de

$$
z\tan z=\sqrt{z_0^2-z^2},\qquad-z\cot z=\sqrt{z_0^2-z^2}
$$

en $0\lt z\lt z_0$. Cada raíz da una energía:

$$
E=\frac{2\hbar^2z^2}{mL^2}
$$

La figura muestra el caso $z_0=4$.

{{< img src="pozo.png" alt="Curvas z tan z, menos z cot z y raíz de z0 al cuadrado menos z al cuadrado, con z0 igual a 4. La última corta a las otras en tres puntos, que son los estados ligados" >}}

Los cortes son los estados ligados, primero uno par, luego uno impar, y así
sucesivamente. Las raíces se separan en intervalos de ancho $\pi/2$, así que
conviene usar bisección en cada uno. El número de estados es el menor entero
mayor o igual que $2z_0/\pi$. Siempre hay al menos uno.

{{< /details >}}

## Problema 4

Un oscilador armónico unidimensional de masa $m$ está en un estado para el cual
una medición de la energía produce los valores $3\hbar\omega/2$,
$5\hbar\omega/2$ y $7\hbar\omega/2$, cada uno con probabilidades iguales a
$1/\sqrt3$. Calcule el vector de estado para $t\neq0$.

**Nota:** tres probabilidades iguales deben valer $1/3$. El valor $1/\sqrt3$ es
el módulo de cada coeficiente del estado, y así se usa en la solución.

{{< details "Solución" >}}

Las energías del oscilador son $E_n=\left(n+\frac12\right)\hbar\omega$. Los
valores medidos corresponden a $n=1,2,3$. En $t=0$, cada coeficiente tiene
módulo $1/\sqrt3$:

$$
|\alpha(0)\rangle=\frac{1}{\sqrt3}\left(|1\rangle+e^{i\delta_2}|2\rangle+e^{i\delta_3}|3\rangle\right)
$$

La medición de la energía no determina las fases relativas $\delta_2$ y
$\delta_3$. Lo más simple es tomarlas nulas. Cada autoestado evoluciona con
$e^{-iE_nt/\hbar}$:

$$
|\alpha(t)\rangle=\frac{1}{\sqrt3}\left(e^{-3i\omega t/2}|1\rangle+e^{-5i\omega t/2}|2\rangle+e^{-7i\omega t/2}|3\rangle\right)
$$

También se puede escribir

$$
|\alpha(t)\rangle=\frac{e^{-3i\omega t/2}}{\sqrt3}\left(|1\rangle+e^{-i\omega t}|2\rangle+e^{-2i\omega t}|3\rangle\right)
$$

La energía media es $\langle\hat H\rangle=\frac52\hbar\omega$ y no cambia con el
tiempo.

{{< /details >}}
