---
title: "Coordenadas curvilíneas"
description:
  "La base local de las coordenadas polares, cilíndricas y esféricas, y la
  velocidad y la aceleración cuando la base cambia de un punto a otro."
lead:
  "La base local de las coordenadas polares, cilíndricas y esféricas, y la
  velocidad y la aceleración cuando la base cambia de un punto a otro."
date: 2026-12-31T12:00:00-05:00
draft: false
weight: 60
types: ["física"]
---

Las coordenadas cartesianas son un lujo que los problemas reales rara vez
permiten. Una partícula obligada a moverse sobre una esfera, un péndulo, un
planeta: cada uno tiene una simetría o una ligadura que pide sus propias
coordenadas. El precio de usarlas es que los vectores de la base —las
direcciones en las que crecen las coordenadas— **cambian de un punto a otro**.
Esa diferencia lo cambia todo al derivar, y es el tema de este capítulo.

## La base local

En cartesianas la posición es $\vec r=x\,\hat x+y\,\hat y+z\,\hat z$ y las
direcciones $\hat x,\hat y,\hat z$ son las mismas en todas partes. En
coordenadas cualesquiera $q_1,q_2,q_3$ la dirección en la que crece la
coordenada $q_i$ es la derivada de la posición respecto de ella. La base local
es esa derivada, normalizada:

$$
\hat q_i=\frac{1}{h_i}\frac{\partial\vec r}{\partial q_i},
\qquad
h_i=\left|\frac{\partial\vec r}{\partial q_i}\right|, \tag{1}
$$

donde $h_i$ es el **factor de escala**: cuánto desplazamiento produce un cambio
unidad de la coordenada. En cartesianas todos los factores valen uno.

Tómense las cilíndricas $(\rho,\varphi,z)$. La posición es

$$
\vec r=\rho\cos\varphi\,\hat x+\rho\sin\varphi\,\hat y+z\,\hat z, \tag{2}
$$

y derivando,

$$
\frac{\partial\vec r}{\partial\rho}=\cos\varphi\,\hat x+\sin\varphi\,\hat y,
\qquad
\frac{\partial\vec r}{\partial\varphi}=-\rho\sin\varphi\,\hat x+\rho\cos\varphi\,\hat y,
\qquad
\frac{\partial\vec r}{\partial z}=\hat z. \tag{3}
$$

El módulo de la primera y la tercera es uno, y el de la segunda es $\rho$.
Entonces

$$
\hat\rho=\cos\varphi\,\hat x+\sin\varphi\,\hat y,
\qquad
\hat\varphi=-\sin\varphi\,\hat x+\cos\varphi\,\hat y,
\qquad
\hat z=\hat z, \tag{4}
$$

con factores de escala $h_\rho=1$, $h_\varphi=\rho$, $h_z=1$. Nótese lo
esencial: $\hat\rho$ y $\hat\varphi$ dependen de $\varphi$. La base apunta a
direcciones distintas en cada punto del plano.

Las polares son el caso $z=0$, y las esféricas salen del mismo procedimiento
sobre $\vec r=r(\sin\theta\cos\varphi\,\hat x+\sin\theta\sin\varphi\,\hat
y+\cos\theta\,\hat z)$:

$$
\begin{aligned}
\hat r&=\sin\theta\cos\varphi\,\hat x+\sin\theta\sin\varphi\,\hat y+\cos\theta\,\hat z,\\
\hat\theta&=\cos\theta\cos\varphi\,\hat x+\cos\theta\sin\varphi\,\hat y-\sin\theta\,\hat z,\\
\hat\varphi&=-\sin\varphi\,\hat x+\cos\varphi\,\hat y,
\end{aligned} \tag{5}
$$

con factores $h_r=1$, $h_\theta=r$, $h_\varphi=r\sin\theta$.

## La base se mueve

¿Qué pasa al derivar con el tiempo? En cartesianas nada especial: $\vec v=\dot
x\,\hat x+\dot y\,\hat y+\dot z\,\hat z$ porque la base es constante. En polares
la posición es $\vec r=\rho\,\hat\rho+z\,\hat z$, pero al derivar la regla del
producto despierta a la base:

$$
\vec v=\dot\rho\,\hat\rho+\rho\,\dot{\hat\rho}+\dot z\,\hat z. \tag{6}
$$

La derivada de $\hat\rho$ sale de (4): como depende de $\varphi$ y $\varphi$
depende del tiempo,

$$
\dot{\hat\rho}
=\frac{d\hat\rho}{d\varphi}\dot\varphi
=(-\sin\varphi\,\hat x+\cos\varphi\,\hat y)\,\dot\varphi
=\dot\varphi\,\hat\varphi. \tag{7}
$$

El resultado es geométrico y vale memorizarlo: cuando la partícula gira, el
vector radial rota hacia la dirección transversal, con la rapidez del giro.

{{< svg src="base.typ" alt="Un círculo con dos puntos marcados sobre su arco superior. En cada punto hay dos flechas: una azul que apunta hacia afuera del centro y una naranja tangente al círculo. Las flechas de los dos puntos apuntan en direcciones diferentes." caption="La base local en dos puntos de una trayectoria circular. Tanto $\hat\rho$ como $\hat\varphi$ rotan con la partícula: no existe una dirección «radial» fija en el plano." >}}

Reemplazando,

$$
\boxed{
\vec v=\dot\rho\,\hat\rho+\rho\dot\varphi\,\hat\varphi+\dot z\,\hat z
} \tag{8}
$$

El primer término es la rapidez radial y el segundo la rapidez del giro: el arco
recorrido por unidad de tiempo, radio por velocidad angular.

## La aceleración en polares

Derivando otra vez —ahora con dos bases móviles, porque
$\dot{\hat\varphi}=-\dot\varphi\,\hat\rho$ por el mismo argumento— la
aceleración en el plano es

$$
\vec a
=\left(\ddot\rho-\rho\dot\varphi^2\right)\hat\rho
+\left(\rho\ddot\varphi+2\dot\rho\dot\varphi\right)\hat\varphi. \tag{9}
$$

Cada término tiene nombre y sentido. En la dirección radial, junto a la
aceleración radial $\ddot\rho$ aparece $-\rho\dot\varphi^2$: el término
**centrípeto**, la aceleración hacia el centro que exige cualquier giro,
presente incluso si el radio no cambia. En la dirección transversal, junto a
$\rho\ddot\varphi$ aparece $2\dot\rho\dot\varphi$: el término de **Coriolis**,
presente cuando el radio y el ángulo cambian a la vez —es el que desvía al
proyectil que se aleja del centro de un carrusel.

Nada de esto son fuerzas nuevas ni correcciones misteriosas: es solo la regla
del producto sobre una base que se mueve. Pero confundir la aceleración con
$(\ddot\rho,\rho\ddot\varphi)$ —olvidar que la base rota— es el error más común
de la mecánica en coordenadas curvilíneas.

## El atajo que importa

En la mecánica lagrangiana casi nunca hace falta descomponer la aceleración en
la base local. Lo único que se necesita es la energía cinética, y esa es un
escalar: sale del módulo de la velocidad, sin componentes que derivar dos veces.
De (8),

$$
T=\frac12m|\vec v|^2
=\frac12m\left(\dot\rho^2+\rho^2\dot\varphi^2+\dot z^2\right), \tag{10}
$$

y en esféricas,

$$
T=\frac12m\left(\dot r^2+r^2\dot\theta^2+r^2\sin^2\theta\,\dot\varphi^2\right). \tag{11}
$$

La regla general se lee en los factores de escala: cada coordenada aporta
$(h_i\dot q_i)^2$. Por eso el procedimiento estándar para plantear un
lagrangiano no pasa por la aceleración en absoluto —se escribe la posición en
las coordenadas del problema, se deriva una vez, se toma el módulo al cuadrado y
aparece la energía cinética completa. Las ecuaciones de Lagrange se encargan de
la segunda derivada y generan los términos centrípetos y de Coriolis solos. Esa
es una de las razones profundas por las que el formalismo funciona en
coordenadas cualesquiera.

## Problemas de práctica

- [Examen final
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2018-II#problema-1" >}}),
  problemas 1 y 2: las bases locales de las coordenadas polares, cilíndricas y
  esféricas desde la posición.
- [Examen final
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2018-II#problema-3" >}}),
  problemas 3 y 4: la velocidad y la aceleración por derivación directa.
- [Examen final
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO503/examen-final-2018-II#problema-5" >}}),
  problemas 5 y 6: el mismo método en coordenadas parabólicas y elípticas, la
  prueba de que el procedimiento no depende de la coordenada.

## Preguntas

**1.** ¿Por qué el factor de escala de la coordenada $\varphi$ es $\rho$? ¿Qué
significa geométricamente?

**2.** Si una partícula gira en un círculo de radio fijo, ¿qué términos de la
aceleración (9) sobreviven y por qué el resultado apunta hacia el centro aunque
$\ddot\rho$ sea cero?

**3.** ¿Por qué $\dot{\hat\varphi}$ apunta en la dirección $-\hat\rho$? Dale un
argumento geométrico, sin derivar.

**4.** Una hormiga camina hacia afuera por el radio de un disco que gira. ¿Qué
término de (9) la desvía lateralmente y por qué desaparece si el disco no gira o
si la hormiga no camina?

**5.** ¿Por qué la energía cinética no necesita los términos de Coriolis y
centrípeto, si ambos describen el mismo movimiento?

**6.** ¿En qué se parecen los factores de escala a los elementos de línea de la
geometría diferencial, $ds^2=\sum h_i^2dq_i^2$?
