---
title: "Perturbaciones estacionarias"
description:
  "La teoría de perturbaciones independiente del tiempo, con el doblete de
  inversión del amoniaco y un oscilador anarmónico como ejemplos."
lead:
  "La teoría de perturbaciones independiente del tiempo, con el doblete de
  inversión del amoniaco y un oscilador anarmónico como ejemplos."
date: 2026-12-31T12:45:00-05:00
draft: false
weight: 20
contributors: ["andrea-palacios"]
types: ["física"]
---

Pocos sistemas cuánticos tienen una solución exacta. Muchos, sin embargo, se
acercan a uno que sí la tiene: un átomo casi hidrogenoide, una molécula en un
campo débil o un punto cuántico casi armónico. Entonces conviene escribir

$$
\hat H=\hat H_0+\lambda\hat H_1,
$$

donde $\hat H_0$ es el hamiltoniano resuelto y $\hat H_1$ es la perturbación. El
número $\lambda$ solo ordena la serie: al final se hace $\lambda=1$. Esta nota
trata perturbaciones que no dependen del tiempo.

## La serie de perturbaciones

Supón que conoces los autovalores y autoestados de $\hat H_0$,

$$
\hat H_0|n^{(0)}\rangle=E_n^{(0)}|n^{(0)}\rangle,
$$

y que $E_n^{(0)}$ no es degenerado. Escribe la energía y el estado corregidos
como series en $\lambda$:

$$
E_n=E_n^{(0)}+\lambda E_n^{(1)}+\lambda^2E_n^{(2)}+\cdots,
$$

$$
|n\rangle=|n^{(0)}\rangle+\lambda|n^{(1)}\rangle+\lambda^2|n^{(2)}\rangle+\cdots.
$$

Conviene fijar la **normalización intermedia** $\langle n^{(0)}|n\rangle=1$.
Entonces $\langle n^{(0)}|n^{(1)}\rangle=\langle n^{(0)}|n^{(2)}\rangle=0$. Al
sustituir las series en $\hat H|n\rangle=E_n|n\rangle$ e igualar las potencias
de $\lambda$, los dos primeros órdenes son

$$
(\hat H_0-E_n^{(0)})|n^{(1)}\rangle=(E_n^{(1)}-\hat H_1)|n^{(0)}\rangle, \tag{1}
$$

$$
(\hat H_0-E_n^{(0)})|n^{(2)}\rangle=(E_n^{(1)}-\hat H_1)|n^{(1)}\rangle+E_n^{(2)}|n^{(0)}\rangle. \tag{2}
$$

Proyecta la ecuación (1) sobre $\langle n^{(0)}|$. El lado izquierdo se anula y
queda la corrección de primer orden de la energía:

$$
\boxed{E_n^{(1)}=\langle n^{(0)}|\hat H_1|n^{(0)}\rangle.} \tag{3}
$$

Proyecta ahora sobre $\langle k^{(0)}|$, con $k\ne n$. Como los autoestados de
$\hat H_0$ son ortogonales,

$$
\langle k^{(0)}|n^{(1)}\rangle=\frac{\langle k^{(0)}|\hat H_1|n^{(0)}\rangle}{E_n^{(0)}-E_k^{(0)}}.
$$

Por tanto, la corrección de primer orden del estado es

$$
\boxed{|n^{(1)}\rangle=\sum_{k\ne n}\frac{\langle k^{(0)}|\hat H_1|n^{(0)}\rangle}{E_n^{(0)}-E_k^{(0)}}|k^{(0)}\rangle.} \tag{4}
$$

La ecuación (2), proyectada sobre $\langle n^{(0)}|$, da $E_n^{(2)}=\langle
n^{(0)}|\hat H_1|n^{(1)}\rangle$. Al usar (4),

$$
\boxed{E_n^{(2)}=\sum_{k\ne n}\frac{|\langle k^{(0)}|\hat H_1|n^{(0)}\rangle|^2}{E_n^{(0)}-E_k^{(0)}}.} \tag{5}
$$

Si también necesitas el estado a segundo orden, proyecta la ecuación (2) sobre
$\langle k^{(0)}|$. Con $(H_1)_{km}=\langle k^{(0)}|\hat H_1|m^{(0)}\rangle$,

$$
|n^{(2)}\rangle=\sum_{k\ne n}\left[
\sum_{m\ne n}\frac{(H_1)_{km}(H_1)_{mn}}{(E_n^{(0)}-E_k^{(0)})(E_n^{(0)}-E_m^{(0)})}
-\frac{(H_1)_{nn}(H_1)_{kn}}{(E_n^{(0)}-E_k^{(0)})^2}
\right]|k^{(0)}\rangle.
$$

En la normalización intermedia no hay otro término. La normalización física del
estado final se recupera al final, como muestra el ejemplo del amoniaco.

El denominador explica dos cosas. Los niveles cercanos influyen más, y un nivel
más alto empuja la energía hacia abajo mientras que uno más bajo la empuja hacia
arriba. Si dos niveles de partida son degenerados, el denominador se anula y hay
que diagonalizar primero $\hat H_1$ dentro de ese subespacio.

## Niveles degenerados

Supón que la energía $E_n^{(0)}$ tiene $d$ estados independientes
$|n\alpha^{(0)}\rangle$, con $\alpha=1,\ldots,d$. Cualquier combinación lineal
de ellos tiene la misma energía sin perturbar, así que primero hay que elegir la
combinación correcta:

$$
|n^{(0)}\rangle=\sum_{\alpha=1}^d c_\alpha|n\alpha^{(0)}\rangle.
$$

Al proyectar la ecuación de primer orden sobre un estado del mismo subespacio,
el lado izquierdo es cero. Los coeficientes cumplen entonces

$$
\sum_{\beta=1}^d
\langle n\alpha^{(0)}|\hat H_1|n\beta^{(0)}\rangle c_\beta
=E_n^{(1)}c_\alpha.
$$

Esta es la ecuación de autovalores de la matriz de la perturbación dentro del
subespacio. Sus autovalores son las correcciones de primer orden, y sus
autovectores definen los estados correctos de orden cero. Si esos autovalores
son distintos, la perturbación rompe la degeneración. En la base adaptada, los
elementos de matriz dentro del subespacio se anulan fuera de la diagonal y los
estados ajenos al subespacio vuelven a entrar con denominadores no nulos.

Si algunas correcciones de primer orden quedan iguales, la degeneración no se ha
roto por completo. Entonces no basta aplicar las fórmulas anteriores: hay que
diagonalizar el acoplamiento efectivo de segundo orden dentro del subespacio que
sigue degenerado.

## El doblete de inversión del amoniaco

En la molécula de amoniaco, el nitrógeno oscila entre los dos lados del plano de
los hidrógenos. Los estados estacionarios $|I\rangle$ y $|II\rangle$ son las
combinaciones simétrica y antisimétrica de esas dos posiciones. En su base,

$$
\hat H_0\rightarrow
\begin{pmatrix}
E_0-A & 0 \\
0 & E_0+A
\end{pmatrix},
$$

de modo que $E_I^{(0)}=E_0-A$ y $E_{II}^{(0)}=E_0+A$.

Un campo eléctrico débil no cambia la energía media de ninguno de los dos
estados, pero los mezcla. Si $v=\mu_e|\mathbf E|$, donde $\mu_e$ es el momento
dipolar de la molécula, la perturbación es

$$
\hat H_1\rightarrow
\begin{pmatrix}
0 & v \\
v & 0
\end{pmatrix}.
$$

Los elementos diagonales son cero, así que no hay corrección de primer orden de
las energías:

$$
E_I^{(1)}=E_{II}^{(1)}=0.
$$

La ecuación (4) da las correcciones de primer orden de los estados,

$$
|I^{(1)}\rangle=-\frac{v}{2A}|II\rangle,
\qquad
|II^{(1)}\rangle=\frac{v}{2A}|I\rangle. \tag{6}
$$

Como solo hay otro nivel y los elementos diagonales son cero, la fórmula de
segundo orden da $|I^{(2)}\rangle=|II^{(2)}\rangle=0$ en la normalización
intermedia. El signo de (6) es una convención de fases; la mezcla es lo
importante. La ecuación (5) da las correcciones de segundo orden de las
energías,

$$
\boxed{E_I^{(2)}=-\frac{v^2}{2A},\qquad E_{II}^{(2)}=\frac{v^2}{2A}.} \tag{7}
$$

El campo separa los dos niveles. Como solo hay dos, este resultado se comprueba
de manera exacta. El hamiltoniano completo, menos la energía común $E_0$, es

$$
\begin{pmatrix}
-A & v \\
v & A
\end{pmatrix}.
$$

Sus autovalores exactos son $\pm\sqrt{A^2+v^2}$. Por tanto,

$$
E_I=E_0-\sqrt{A^2+v^2}\simeq E_0-A-\frac{v^2}{2A},
$$

$$
E_{II}=E_0+\sqrt{A^2+v^2}\simeq E_0+A+\frac{v^2}{2A},
$$

que coincide con (7). Define el ángulo de mezcla $\theta$ por

$$
\tan 2\theta=\frac{v}{A}.
$$

Los autoestados exactos pueden escribirse como

$$
|\widetilde I\rangle=\cos\theta\,|I\rangle-\sin\theta\,|II\rangle,
$$

$$
|\widetilde{II}\rangle=\sin\theta\,|I\rangle+\cos\theta\,|II\rangle.
$$

Para $v\ll A$,

$$
\boxed{
|\widetilde I\rangle\simeq
\left(1-\frac{v^2}{8A^2}\right)|I\rangle-\frac{v}{2A}|II\rangle,
\qquad
|\widetilde{II}\rangle\simeq
\frac{v}{2A}|I\rangle+\left(1-\frac{v^2}{8A^2}\right)|II\rangle.
} \tag{8}
$$

En la normalización intermedia, el estado aproximado es
$|I\rangle-v|II\rangle/(2A)$. Su norma al cuadrado es $1+v^2/(4A^2)$. Al
dividirlo entre su norma aparece el factor $1-v^2/(8A^2)$ sobre el estado
original.

## Un oscilador anarmónico

Un punto cuántico suele aproximarse con un oscilador armónico,

$$
\hat H_0=\frac{\hat p^2}{2m}+\frac12m\omega^2\hat x^2,
\qquad E_n^{(0)}=\hbar\omega\left(n+\frac12\right).
$$

Las deformaciones cuadrática y cuártica del potencial dan la perturbación

$$
\hat H_1=\beta\hat x^2+\gamma\hat x^4.
$$

Conviene escribir la posición con los operadores de creación y aniquilación:

$$
\hat x=s(\hat a+\hat a^\dagger), \qquad s=\sqrt{\frac{\hbar}{2m\omega}}.
$$

De

$$
\hat a|n\rangle=\sqrt n\,|n-1\rangle,
\qquad
\hat a^\dagger|n\rangle=\sqrt{n+1}\,|n+1\rangle
$$

salen los elementos de matriz necesarios. Para $\hat x^2$,

$$
\langle n|\hat x^2|n\rangle=(2n+1)s^2,
$$

$$
\langle n+2|\hat x^2|n\rangle=s^2\sqrt{(n+1)(n+2)}.
$$

Para $\hat x^4$,

$$
\langle n|\hat x^4|n\rangle=3(2n^2+2n+1)s^4,
$$

$$
\langle n+2|\hat x^4|n\rangle=2(2n+3)s^4\sqrt{(n+1)(n+2)},
$$

$$
\langle n+4|\hat x^4|n\rangle=s^4\sqrt{(n+1)(n+2)(n+3)(n+4)}.
$$

Como $\hat x$ es hermítico y estos coeficientes son reales, los elementos hacia
niveles más bajos cumplen $\langle k|\hat x^r|n\rangle=\langle n|\hat
x^r|k\rangle$.

### Primer orden

Los elementos diagonales dan

$$
E_n^{(1)}=\beta(2n+1)s^2+3\gamma(2n^2+2n+1)s^4.
$$

En términos de $m$ y $\omega$,

$$
\boxed{
E_n^{(1)}=
\frac{\beta\hbar}{2m\omega}(2n+1)+
\frac{3\gamma\hbar^2}{4m^2\omega^2}(2n^2+2n+1).
} \tag{9}
$$

Ambos términos suben la energía cuando $\beta$ y $\gamma$ son positivos: el pozo
se hace más estrecho o sus paredes crecen más rápido.

### Segundo orden

Solo participan los niveles $n\pm2$ y $n\pm4$. En función de los datos, la suma
de la ecuación (5) se escribe primero como

$$
\begin{aligned}
E_n^{(2)}={}&\frac{\hbar}{8m^2\omega^3}\left\{
n(n-1)\left[\beta+\frac{\gamma\hbar}{2m\omega}(4n-2)\right]^2
-(n+1)(n+2)\left[\beta+\frac{\gamma\hbar}{2m\omega}(4n+6)\right]^2
\right\}\\
&+\frac{\gamma^2\hbar^3}{64m^4\omega^5}\left[
n(n-1)(n-2)(n-3)-(n+1)(n+2)(n+3)(n+4)
\right].
\end{aligned}
$$

Los productos que corresponden a niveles inexistentes se anulan solos. Al
expandir hay tres clases de términos: $\beta^2$, $\beta\gamma$ y $\gamma^2$:

$$
E_{n,\beta^2}^{(2)}=-\frac{\beta^2s^4}{\hbar\omega}(2n+1),
$$

$$
E_{n,\beta\gamma}^{(2)}=-\frac{12\beta\gamma s^6}{\hbar\omega}(2n^2+2n+1),
$$

$$
E_{n,\gamma^2}^{(2)}=-\frac{\gamma^2s^8}{\hbar\omega}(68n^3+102n^2+118n+42).
$$

Al juntarlas y escribir $s$ en función de los datos,

$$
\boxed{
\begin{aligned}
E_n^{(2)}={}&-\frac{\beta^2\hbar}{4m^2\omega^3}(2n+1)\\
&-\frac{3\beta\gamma\hbar^2}{2m^3\omega^4}(2n^2+2n+1)\\
&-\frac{\gamma^2\hbar^3}{16m^4\omega^5}(68n^3+102n^2+118n+42).
\end{aligned}
} \tag{10}
$$

Los términos proporcionales a $\beta^2$ y $\gamma^2$ siempre bajan la energía en
este sistema. El signo del término cruzado depende del signo de $\beta\gamma$.
La potencia cúbica de $n$ en el último término muestra que la corrección de la
perturbación cuártica crece rápido para estados altos.

El caso $\gamma=0$ tiene una comprobación exacta. El hamiltoniano sigue siendo
armónico, con frecuencia

$$
\Omega=\sqrt{\omega^2+\frac{2\beta}{m}}.
$$

Su energía exacta es $\hbar\Omega(n+1/2)$. Al desarrollarla para $\beta$
pequeño,

$$
E_n=\hbar\omega\left(n+\frac12\right)
+\frac{\beta\hbar}{m\omega}\left(n+\frac12\right)
-\frac{\beta^2\hbar}{2m^2\omega^3}\left(n+\frac12\right)+\cdots.
$$

Estos términos coinciden con los de (9) y (10) cuando $\gamma=0$. La comparación
atrapa errores de factores de dos.

## Cuándo no basta este método

La serie anterior supone niveles no degenerados y una perturbación constante. Si
el campo cambia con el tiempo, la energía ya no es la pregunta central: hay que
calcular amplitudes de transición entre autoestados. Ese es el tema de la teoría
de perturbaciones dependiente del tiempo.

## Para practicar

Estos problemas de exámenes tienen solución:

- [Problema 2 del examen parcial de
  2019-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2019-I#problema-2" >}}):
  el doblete de inversión del amoniaco, incluido el cálculo del elemento de
  matriz dipolar.
- [Problema 3 del examen parcial de
  2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2022-I#problema-3" >}}):
  la perturbación cuadrática $b\hat x^2$ para $n=4$, con una comprobación
  exacta.
- [Problema 4 del examen parcial de
  2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2022-I#problema-4" >}}):
  un nivel degenerado de un pozo cuadrado bidimensional.
- [Problema 3 del examen parcial de
  2023-II]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2023-II#problema-3" >}}):
  la perturbación $\beta\hat x+\gamma\hat x^3$, donde participan los niveles
  $n\pm1$ y $n\pm3$.
