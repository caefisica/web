---
title: "Física Matemática I: práctica calificada 1, 2020-I (Toribio)"
layout: "exam"
exam: "Práctica calificada 1 (Toribio)"
semester: "2020-I"
author: "richard-saul-toribio-saavedra"
original: "https://drive.google.com/file/d/19HYfUSI8CjTVIdwJ45mc8OPWni1FT9nG/view"
date: 2026-12-22
draft: false
math: true
---

Resuelva detalladamente los siguientes problemas. Duración: 2 horas y 30
minutos.

## Problema 1

Resuelva $xy'+(x-1)y-x^2(1+x)=0$, con $y(0)=e$.

**Nota:** toda solución definida en $x=0$ cumple $y(0)=0$, así que la condición
impresa no se puede satisfacer.

{{< details "Solución" >}}

Se divide entre $x$ para tener la forma lineal:

$$
y'+\left(1-\frac1x\right)y=x+x^2
$$

El factor integrante es $\mu=e^{x-\ln x}=\dfrac{e^x}x$:

$$
\left(\frac{e^x}xy\right)'=(1+x)e^x\quad\Rightarrow\quad\frac{e^x}xy=xe^x+C
$$

La solución general es:

$$
y=x^2+Cxe^{-x}
$$

En $x=0$ vale 0 para cualquier $C$. Es lo que exige la ecuación, que en $x=0$ se
reduce a $-y=0$. Por eso no hay solución con $y(0)=e$. Si la condición fuera
$y(1)=e$, sería $C=e^2-e$.

{{< /details >}}

## Problema 2

Resuelva $(2+x^3)y'+2xy^2+x^2y+2=0$, si $y=-x$ es una solución particular.

{{< details "Solución" >}}

Es una ecuación de Riccati. Se comprueba la solución dada:
$-(2+x^3)+2x^3-x^3+2=0$.

Se toma $y=-x+\dfrac1u$. Los términos sin $u$ se cancelan y queda una ecuación
lineal:

$$
(2+x^3)u'+3x^2u=2x\quad\Rightarrow\quad\left[(2+x^3)u\right]'=2x
$$

Entonces $u=\dfrac{x^2+C}{2+x^3}$:

$$
y=-x+\frac{2+x^3}{x^2+C}=\frac{2-Cx}{x^2+C}
$$

{{< /details >}}

## Problema 3

Resuelva $y''+25y=\dfrac1{\operatorname{sen}5x}$.

{{< details "Solución" >}}

La homogénea tiene soluciones $y_1=\cos5x$, $y_2=\operatorname{sen}5x$, con
wronskiano $W=5$. Se usa variación de parámetros, con $y_p=v_1y_1+v_2y_2$:

$$
v_1'=-\frac{y_2}{5\operatorname{sen}5x}=-\frac15,\qquad v_2'=\frac{y_1}{5\operatorname{sen}5x}=\frac{\cot5x}5
$$

Se integra: $v_1=-\dfrac x5$ y $v_2=\dfrac1{25}\ln|\operatorname{sen}5x|$. La
solución general es:

$$
y=\left(C_1-\frac x5\right)\cos5x+\left(C_2+\frac{\ln|\operatorname{sen}5x|}{25}\right)\operatorname{sen}5x
$$

{{< /details >}}

## Problema 4

Use el operador $D$ para resolver $y'''-8y''+29y'-52y=e^x(x+1)$.

{{< details "Solución" >}}

El operador se factoriza, porque 4 es raíz:

$$
D^3-8D^2+29D-52=(D-4)(D^2-4D+13)
$$

Las otras raíces son $2\pm3i$. La homogénea es:

$$
y_h=C_1e^{4x}+e^{2x}\left(C_2\cos3x+C_3\operatorname{sen}3x\right)
$$

Para la particular se usa el desplazamiento $P(D)\left[e^xv\right]=e^xP(D+1)v$:

$$
P(D+1)=(D-3)(D^2-2D+10)=D^3-5D^2+16D-30
$$

Con $v=Ax+B$ debe cumplirse $16A-30(Ax+B)=x+1$. De ahí $A=-\dfrac1{30}$ y
$B=-\dfrac{23}{450}$:

$$
y=C_1e^{4x}+e^{2x}\left(C_2\cos3x+C_3\operatorname{sen}3x\right)-\frac{15x+23}{450}e^x
$$

{{< /details >}}

## Problema 5

Un oscilador amortiguado satisface $mx''=-kx-\alpha x'$, con $\alpha>0$. Si
además actúa una fuerza externa, el oscilador forzado satisface $mx''+\alpha
x'+kx=f_0\cos\omega_0t$. Encuentre las soluciones.

{{< details "Solución" >}}

**Oscilador amortiguado.** Las raíces características son:

$$
r=\frac{-\alpha\pm\sqrt{\alpha^2-4mk}}{2m}
$$

Sean $\beta=\dfrac{\alpha}{2m}$ y $\omega_1=\sqrt{\left|\dfrac
km-\beta^2\right|}$. Hay tres casos:

- Subamortiguado, $\alpha^2\lt4mk$: $x_h=e^{-\beta
  t}\left(C_1\cos\omega_1t+C_2\operatorname{sen}\omega_1t\right)$.
- Crítico, $\alpha^2=4mk$: $x_h=(C_1+C_2t)e^{-\beta t}$.
- Sobreamortiguado, $\alpha^2>4mk$: $x_h=e^{-\beta
  t}\left(C_1e^{\omega_1t}+C_2e^{-\omega_1t}\right)$.

En los tres casos $x_h\to0$ cuando $t\to\infty$.

**Oscilador forzado.** Se prueba
$x_p=A\cos\omega_0t+B\operatorname{sen}\omega_0t$:

$$
\begin{cases}(k-m\omega_0^2)A+\alpha\omega_0B=f_0\\-\alpha\omega_0A+(k-m\omega_0^2)B=0\end{cases}
$$

La solución del sistema da:

$$
x_p=f_0\,\frac{(k-m\omega_0^2)\cos\omega_0t+\alpha\omega_0\operatorname{sen}\omega_0t}{(k-m\omega_0^2)^2+\alpha^2\omega_0^2}
$$

En forma de una sola oscilación, con
$\tan\delta=\dfrac{\alpha\omega_0}{k-m\omega_0^2}$:

$$
x_p=\frac{f_0\cos(\omega_0t-\delta)}{\sqrt{(k-m\omega_0^2)^2+\alpha^2\omega_0^2}}
$$

La solución general es $x=x_h+x_p$. La parte $x_h$ es transitoria, y $x_p$ es el
estado estacionario.

{{< /details >}}
