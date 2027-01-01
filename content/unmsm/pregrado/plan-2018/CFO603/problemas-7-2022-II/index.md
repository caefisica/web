---
title: "Mecánica Cuántica I: problemas 7, 2022-II"
layout: "exam"
exam: "Problemas 7"
semester: "2022-II"
author: "pablo-rivera"
original: "https://drive.google.com/file/d/1-XTYPfDDMbvmXuNUPDMsjwPf4r0yXaop/view"
date: 2026-12-31
draft: false
math: true
---

Hoja del 31 de octubre de 2022.

## Problema 1

Sin usar matemáticas exactas, esto es, usando criterios de curvatura, simetría y
estimados semicuantitativos de la longitud de onda, diseñe las autofunciones de
energía para el estado fundamental, el primer y el segundo estados excitados de
partículas cuánticas en un pozo de potencial definido por $V(x) = a|x|$. Este
potencial ha sido sugerido para explicar la fuerza ejercida por un quark sobre
otro quark.

{{< details "Solución" >}}

El potencial es simétrico, $V(-x)=V(x)$, así que las autofunciones tienen
paridad definida y los nodos se alternan: par sin nodo, impar con un nodo, par
con dos nodos, y así sucesivamente.

La ecuación de Schrödinger se escribe

$$
\frac{d^2\psi}{dx^2} = \frac{2m}{\hbar^2}\left(a|x|-E\right)\psi.
$$

En la región clásicamente permitida, $|x|<x_t$ con $x_t=E/a$, el coeficiente
tiene el signo opuesto al de $\psi$: la curva oscila. Fuera de los puntos de
retorno tiene el mismo signo que $\psi$: la curva se dobla alejándose del eje y
debe escogerse la rama que decae exponencialmente.

El momento local aproximado es

$$
p(x) \simeq \sqrt{2m(E-a|x|)}.
$$

Por tanto, la longitud de onda local $\lambda(x)\simeq h/p(x)$ crece al
acercarse a los puntos de retorno: las oscilaciones se estiran hacia afuera. En
la aproximación WKB la amplitud crece como $p^{-1/2}$ cerca de esos puntos y
luego decae en la región prohibida.

Con esos criterios:

- **Estado fundamental.** Es par, no tiene nodos y su derivada se anula en
  $x=0$. Tiene un máximo central amplio, se curva oscilatoriamente hasta los dos
  puntos de retorno simétricos y decae hacia cero fuera de ellos.
- **Primer estado excitado.** Es impar, así que $\psi(0)=0$ y tiene un nodo
  central. Tiene un lóbulo positivo de un lado y uno negativo del otro, ambos de
  igual forma. Se anula solo en el origen y en el infinito.
- **Segundo estado excitado.** Es par y tiene dos nodos simétricos, uno a cada
  lado del origen. El lóbulo central tiene el signo opuesto al de los dos
  lóbulos externos. Su derivada en el origen vuelve a anularse.

En un dibujo, las tres funciones deben ser continuas, suaves también en $x=0$
—el potencial es cuspidal, pero finito— y sus colas deben caer rápidamente en la
región donde $a|x|>E$.

{{< /details >}}

## Problema 2

Resolver el problema de autovalor en el espacio de posición para partículas de
masa $m$ en un potencial de energía

$$
V(x) = \begin{cases}
0 & 0<x<L \\
\infty & \text{en cualquier lado}
\end{cases}.
$$

Mostrar que los autovalores de energía están dados por

$$
E_n = \frac{\hbar^2}{2m}\left(\frac{n\pi}{L}\right)^2,
\qquad n=1,2,3,\ldots
$$

y que las autofunciones correspondientes son

$$
\phi_n(x) = \begin{cases}
\sqrt{\dfrac2L}\sin\frac{n\pi x}{L} & 0<x<L,\quad n=1,2,3,\ldots \\
0 & \text{en cualquier lado}
\end{cases}.
$$

{{< details "Solución" >}}

Fuera del pozo la función debe anularse, porque el potencial es infinito. En el
interior,

$$
-\frac{\hbar^2}{2m}\frac{d^2\phi}{dx^2} = E\phi.
$$

Con

$$
k^2 = \frac{2mE}{\hbar^2},
$$

la solución real general es

$$
\phi(x) = A\sin kx + B\cos kx.
$$

Las paredes impenetrables exigen continuidad en los bordes. En $x=0$,

$$
\phi(0)=0 \quad\Rightarrow\quad B=0.
$$

En $x=L$,

$$
\phi(L)=A\sin kL=0.
$$

Una solución no trivial requiere $A\neq0$, así que

$$
kL=n\pi, \qquad n=1,2,3,\ldots
$$

El valor $n=0$ da la función idénticamente nula y los enteros negativos solo
cambian el signo global. Por eso los niveles son

$$
E_n = \frac{\hbar^2k_n^2}{2m}
= \frac{\hbar^2}{2m}\left(\frac{n\pi}{L}\right)^2.
$$

La normalización es

$$
1 = \int_0^L |A|^2\sin^2\frac{n\pi x}{L}\,dx
= |A|^2\frac{L}{2},
$$

de donde $A=\sqrt{2/L}$, salvo una fase. Se obtienen las funciones del
enunciado. Además son ortogonales:

$$
\int_0^L \phi_n(x)\phi_m(x)\,dx = \delta_{nm}.
$$

{{< /details >}}
