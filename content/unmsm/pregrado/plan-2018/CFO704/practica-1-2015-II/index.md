---
title: "Física Estadística: práctica calificada 1, 2015-II"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2015-II"
author: "jaime-francisco-vento-flores"
date: 2026-12-22
draft: false
math: true
---

Las soluciones se entregaban el 21 de octubre de 2015.

## Problema 1

La energía de Helmholtz de un sistema viene dada por

$$
F(T,V,N)=-Nk_BT\ln\left[\frac{V}{NV_0}\left(\frac{T}{T_0}\right)^{3/2}\right]
$$

- (a) Demuestre que es una función extensiva.
- (b) Calcule las ecuaciones de estado, es decir, en esta representación, la
  entropía, la presión y el potencial químico.
- (c) Demuestre que, para este sistema, $c_p-c_v=Nk_B$.

Recuerde que

$$
c_p=\left(\frac{\partial U}{\partial T}\right)_{p,N},\qquad c_V=\left(\frac{\partial U}{\partial T}\right)_{V,N}\qquad\text{y}\qquad c_p-c_V=TV\frac{\alpha^2}{\kappa}
$$

**Nota:** la primera relación está escrita así en la copia. La capacidad
calorífica a presión constante es la derivada de la entalpía, $c_p=(\partial
H/\partial T)_{p,N}$. La solución usa la tercera relación, que es correcta.

{{< details "Solución" >}}

**(a) Extensividad.** Se multiplican $V$ y $N$ por un factor $\lambda$, con $T$
fija. El cociente $V/N$ no cambia, y

$$
F(T,\lambda V,\lambda N)=-\lambda Nk_BT\ln\left[\frac{\lambda V}{\lambda NV_0}\left(\frac{T}{T_0}\right)^{3/2}\right]=\lambda F(T,V,N)
$$

**(b) Ecuaciones de estado.** De $dF=-S\,dT-p\,dV+\mu\,dN$ se obtiene

$$
S=-\left(\frac{\partial F}{\partial T}\right)_{V,N}=Nk_B\ln\left[\frac{V}{NV_0}\left(\frac{T}{T_0}\right)^{3/2}\right]+\frac32Nk_B
$$

$$
p=-\left(\frac{\partial F}{\partial V}\right)_{T,N}=\frac{Nk_BT}{V}
$$

$$
\mu=\left(\frac{\partial F}{\partial N}\right)_{T,V}=-k_BT\ln\left[\frac{V}{NV_0}\left(\frac{T}{T_0}\right)^{3/2}\right]+k_BT
$$

La segunda es la ecuación del gas ideal. Además, $U=F+TS=\frac32Nk_BT$, como en
un gas monoatómico.

**(c) Diferencia de capacidades.** De $V=Nk_BT/p$,

$$
\alpha=\frac1V\left(\frac{\partial V}{\partial T}\right)_{p,N}=\frac1T,\qquad\kappa=-\frac1V\left(\frac{\partial V}{\partial p}\right)_{T,N}=\frac1p
$$

$$
c_p-c_v=TV\,\frac{1/T^2}{1/p}=\frac{pV}{T}=Nk_B
$$

{{< /details >}}

## Problema 2

Para un fluido puro, demuestre que

$$
\left(\frac{\partial c_v}{\partial v}\right)_T=T\left(\frac{\partial^2p}{\partial T^2}\right)_v
$$

Utilice este resultado para demostrar que el calor específico de un gas ideal es
independiente del volumen. Demuestre también que

$$
\left(\frac{\partial\alpha}{\partial p}\right)_{T,N}=-\left(\frac{\partial\kappa_T}{\partial T}\right)_{p,N}
$$

{{< details "Solución" >}}

**Primera relación.** El calor específico es $c_v=T(\partial s/\partial T)_v$.
Se deriva respecto de $v$ y se cambia el orden de las derivadas:

$$
\left(\frac{\partial c_v}{\partial v}\right)_T=T\,\frac{\partial^2s}{\partial v\,\partial T}=T\left[\frac{\partial}{\partial T}\left(\frac{\partial s}{\partial v}\right)_T\right]_v
$$

De $df=-s\,dT-p\,dv$ sale la relación de Maxwell $(\partial s/\partial
v)_T=(\partial p/\partial T)_v$. Entonces

$$
\left(\frac{\partial c_v}{\partial v}\right)_T=T\left(\frac{\partial^2p}{\partial T^2}\right)_v
$$

**Gas ideal.** La presión $p=RT/v$ es lineal en $T$. Su segunda derivada es
cero, y $c_v$ no depende de $v$.

**Segunda relación.** Los coeficientes son

$$
\alpha=\left(\frac{\partial\ln V}{\partial T}\right)_{p,N},\qquad\kappa_T=-\left(\frac{\partial\ln V}{\partial p}\right)_{T,N}
$$

Las derivadas segundas de $\ln V$ no dependen del orden:

$$
\left(\frac{\partial\alpha}{\partial p}\right)_{T,N}=\frac{\partial^2\ln V}{\partial p\,\partial T}=\frac{\partial^2\ln V}{\partial T\,\partial p}=-\left(\frac{\partial\kappa_T}{\partial T}\right)_{p,N}
$$

{{< /details >}}

## Problema 3

Se realizan dos experimentos que están relacionados. El primero tiene tres
resultados posibles mutuamente excluyentes: A, B y C. El segundo tiene dos
resultados posibles mutuamente excluyentes: X y Y. Se sabe que $P(A)=0{,}2$ y
$P(B)=0{,}65$. También se conocen las siguientes probabilidades condicionales si
el resultado del segundo experimento es X: $P(X\mid A)=0{,}75$, $P(X\mid
B)=0{,}60$ y $P(X\mid C)=0{,}40$. Encuentre $P(A\mid X)$, $P(B\mid X)$ y
$P(C\mid X)$. ¿Cuál es la probabilidad de que el resultado del segundo
experimento sea Y?

{{< details "Solución" >}}

Los tres resultados del primer experimento agotan las posibilidades:

$$
P(C)=1-0{,}2-0{,}65=0{,}15
$$

La probabilidad total de X es

$$
P(X)=(0{,}75)(0{,}2)+(0{,}60)(0{,}65)+(0{,}40)(0{,}15)=0{,}15+0{,}39+0{,}06=0{,}60
$$

El teorema de Bayes da

$$
P(A\mid X)=\frac{0{,}15}{0{,}60}=0{,}25,\qquad P(B\mid X)=\frac{0{,}39}{0{,}60}=0{,}65,\qquad P(C\mid X)=\frac{0{,}06}{0{,}60}=0{,}10
$$

Las tres suman $1$. La probabilidad de Y es $P(Y)=1-P(X)=0{,}40$.

{{< /details >}}

## Problema 4

Considere un sistema de $N$ partículas distinguibles, que pueden ser encontradas
en dos estados (por ejemplo, niveles de energía), con energía nula o con energía
igual a $\varepsilon\gt0$, respectivamente. Dada la energía total $E$ de este
sistema, obtenga una expresión del número de maneras en que se distribuyen
dichas partículas en los dos estados.

{{< details "Solución" >}}

Si $n$ partículas tienen energía $\varepsilon$, la energía total es
$E=n\varepsilon$. Entonces $n=E/\varepsilon$, un entero entre $0$ y $N$.

Hay que elegir cuáles $n$ de las $N$ partículas están en el nivel superior:

$$
\Omega(E,N)=\binom Nn=\frac{N!}{\left(\dfrac E\varepsilon\right)!\left(N-\dfrac E\varepsilon\right)!}
$$

Al sumar sobre todas las energías se obtiene $2^N$, el total de configuraciones.

{{< /details >}}

## Problema 5

El volumen del sistema es dividido en $M$ celdas de volumen unitario. Encuentre
el número de maneras de distribuir $N$ partículas distinguibles (con $0\le N\le
M$) entre $M$ celdas, de modo que cada celda pueda estar vacía u ocupada por una
única partícula. ¿Cuál sería su respuesta si las partículas fuesen
indistinguibles?

{{< details "Solución" >}}

**Partículas distinguibles.** La primera partícula puede ir en $M$ celdas, la
segunda en $M-1$, y la última en $M-N+1$:

$$
\Omega_{\text{dist}}=M(M-1)\cdots(M-N+1)=\frac{M!}{(M-N)!}
$$

**Partículas indistinguibles.** Los $N!$ intercambios de partículas dan la misma
configuración. Sólo importa qué celdas están ocupadas:

$$
\Omega_{\text{indist}}=\frac{M!}{N!\,(M-N)!}
$$

{{< /details >}}
