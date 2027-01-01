---
title: "El método tight binding"
description:
  "El modelo de enlace fuerte: orbitales localizados, el acoplamiento entre
  primeros vecinos, la cadena finita y la banda de la cadena infinita, y la
  distinción entre metal y aislante."
lead:
  "El modelo de enlace fuerte: orbitales localizados, el acoplamiento entre
  primeros vecinos, la cadena finita y la banda de la cadena infinita, y la
  distinción entre metal y aislante."
date: 2026-12-31T15:00:00-05:00
draft: false
weight: 50
contributors: ["andrea-palacios"]
types: ["física"]
---

Un electrón en un sólido no pertenece a un átomo: salta de uno a otro. El modelo
de **enlace fuerte** o _tight binding_ parte de la idea opuesta a la del gas de
electrones libres. Supone que el electrón está casi siempre en un orbital
atómico localizado y que de vez en cuando salta al vecino. Es el modelo más
simple que produce bandas de energía, y explica por qué unos sólidos conducen y
otros no.

## El modelo

Toma una cadena de $N$ átomos separados por la distancia $a$, cada uno con un
orbital $s$. Sea $|j\rangle$ el estado del electrón en el orbital del átomo $j$.
Los orbitales de átomos distintos se tratan como ortogonales. El hamiltoniano
tiene dos clases de elementos de matriz:

$$
\langle j|\hat H|j\rangle=E_0,
\qquad
\langle j|\hat H|j\pm1\rangle=t,
\qquad
\langle j|\hat H|j'\rangle=0\ \text{en otro caso}. \tag{1}
$$

La energía $E_0$ es la del orbital aislado y el **acoplamiento** o _hopping_ $t$
mide cuánto se solapan los orbitales vecinos. Para orbitales $s$ el acoplamiento
es negativo, $t<0$. Todo lo demás — la geometría del material, la química del
átomo — se esconde en esos dos números. La matriz de la cadena es tridiagonal:

$$
\hat H=\begin{pmatrix}
E_0 & t & 0 & \cdots\\
t & E_0 & t & \cdots\\
0 & t & E_0 & \cdots\\
\vdots & \vdots & \vdots & \ddots
\end{pmatrix}. \tag{2}
$$

## Dos átomos: el origen de las bandas

Para $N=2$ la matriz se diagonaliza de inmediato. Los autoestados son las
combinaciones simétrica y antisimétrica,

$$
|\pm\rangle=\frac{|1\rangle\pm|2\rangle}{\sqrt2},
\qquad
E_\pm=E_0\pm t, \tag{3}
$$

separados por $2|t|$. Es la versión más simple de la formación de un enlace
químico: el estado simétrico, sin nodo, baja su energía y el antisimétrico la
sube. Al juntar $N$ átomos, cada nivel atómico se convierte en $N$ niveles
escalonados dentro de un intervalo: la **banda**.

## La cadena finita

En la cadena abierta de $N$ átomos, las ecuaciones de autovalores para las
amplitudes $c_j$ son

$$
E_0c_j+t(c_{j-1}+c_{j+1})=Ec_j, \tag{4}
$$

con la condición de borde $c_0=c_{N+1}=0$. La recurrencia se resuelve con una
onda estacionaria $c_j\propto\operatorname{sen}(qja)$, porque los extremos fijos
solo admiten los modos $q=k\pi/(N+1)a$. Las soluciones exactas son

$$
\boxed{E_k=E_0+2t\cos\frac{k\pi}{N+1},
\qquad
c_j^{(k)}=\sqrt{\frac{2}{N+1}}\operatorname{sen}\frac{jk\pi}{N+1},
\qquad k=1,\dots,N.} \tag{5}
$$

El estado $k=1$, sin nodos en el interior, es el más ligado; el $k=N$, que
oscila en cada átomo, el más alto. Al reflejar la cadena, $j\to N+1-j$, la
amplitud se multiplica por $(-1)^{k+1}$: los estados de $k$ impar son simétricos
y los de $k$ par antisimétricos.

## La cadena infinita y el teorema de Bloch

Cuando la cadena es muy larga, los bordes dejan de importar y conviene usar
condiciones periódicas. La traslación por un átomo conmuta entonces con el
hamiltoniano, y los autoestados comunes son ondas planas discretas: es el
contenido del **teorema de Bloch**,

$$
c_j=\frac{e^{iqja}}{\sqrt N},
\qquad
-\frac{\pi}{a}<q\leq\frac{\pi}{a}. \tag{6}
$$

Al sustituir en la recurrencia (4):

$$
E(q)=E_0+t\left(e^{-iqa}+e^{iqa}\right)=E_0+2t\cos qa. \tag{7}
$$

La energía forma una banda continua de ancho $4|t|$, centrada en $E_0$. El
intervalo $-\pi/a<q\leq\pi/a$ es la primera zona de Brillouin de la cadena. El
ancho de banda crece con el solapamiento: electrones más internos, con orbitales
compactos, forman bandas angostas; los de valencia, bandas anchas.

## Metal o aislante

La distinción entre un metal y un aislante no está en la banda sino en su
llenado. Cada estado de la banda admite dos electrones, uno por espín. Si cada
átomo aporta un electrón, la cadena tiene $N$ electrones que a temperatura cero
ocupan los $N/2$ estados más bajos.

- Una cadena con $N$ **par** llena exactamente $N/2$ niveles. Entre el último
  ocupado y el primero vacío hay una brecha, y mover un electrón cuesta energía:
  comportamiento **aislante**.
- Una cadena con $N$ **impar** deja el nivel central ocupado a medias. Hay
  estados libres a la misma energía que los ocupados y la cadena responde a
  cualquier campo por pequeño que sea: comportamiento **metálico**.

La energía de Fermi a $T=0$ es la del último nivel ocupado; cuando el nivel
queda medio lleno, es exactamente la energía de ese nivel. El examen final de
2022-I calcula ambas cadenas, la de cuatro y la de cinco átomos, y muestra las
tablas de autovalores, autoestados y ocupaciones.

En un cristal real la pregunta es la misma pero con densidades de estados: si la
energía de Fermi cae dentro de una banda, el material es metálico; si cae en la
brecha entre dos bandas, es aislante o semiconductor según el tamaño de la
brecha. Las cadenas de longitud finita son la versión discreta de esa
distinción.

## Lo que el modelo deja fuera

El modelo ignora la repulsión entre electrones: cada uno se mueve en el campo
medio de los demás. Por eso predice metal para toda cadena medio llena, aunque
en una dimensión la repulsión puede localizar los electrones y convertir el
sistema en un aislante de Mott. Tampoco incluye el movimiento de los átomos: la
distorsión de Peierls, que dimeriza la cadena y abre una brecha en el punto de
Fermi, es la razón por la que las cadenas medio llenas reales rara vez son
metales ideales. Ambos efectos son materia de cursos de estado sólido; el modelo
de enlace fuerte es la base sobre la que se construyen.

## Problemas de práctica

Los exámenes del curso aplican estas ideas:

- [Examen final
  2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-final-2022-I" >}}),
  problema 3: las cadenas de cuatro y cinco átomos, con las tablas completas de
  autovalores, autoestados y ocupación, y el programa que las calcula.
- [Examen final
  2019-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-final-2019-I" >}}),
  problema 2.
- [Examen parcial
  2012-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2012-I" >}}),
  problema 5.
