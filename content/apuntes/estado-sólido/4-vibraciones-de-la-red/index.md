---
title: "Vibraciones de la red"
description:
  "Los átomos de un cristal vibran, y esas vibraciones explican su calor
  específico y la resistencia de los metales."
lead:
  "Los átomos de un cristal vibran, y esas vibraciones explican su calor
  específico y la resistencia de los metales."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 40
types: ["física"]
---

Queda una pregunta del [primer
capítulo]({{< relref "/apuntes/estado-sólido/1-electrones-libres" >}}): por qué
el tiempo entre choques disminuye cuando el metal se calienta. La respuesta está
en el movimiento de los iones.

## Las ondas de la red

Un ion que se aparta de su sitio empuja a sus vecinos, y estos a los suyos. El
movimiento viaja por el cristal como una onda. Para desplazamientos pequeños,
las fuerzas actúan como resortes.

En una cadena de masas $m$ unidas por resortes de constante $K$, separadas una
distancia $a$, las ondas tienen la frecuencia

$$
\omega(k) = 2\sqrt{\frac{K}{m}}\left|\operatorname{sen}\frac{ka}{2}\right|. \tag{1}
$$

El capítulo [Fotones y
fonones]({{< relref "/apuntes/física-estadística/11-fotones-y-fonones" >}})
deduce esta relación. Fíjate en dos límites:

- **Ondas largas**, $ka \ll 1$. Queda $\omega = v_s k$, con $v_s = a\sqrt{K/m}$.
  Es el sonido.
- **Borde de la zona**, $k = \pi/a$. La velocidad de grupo $d\omega/dk$ es cero.
  Los átomos vecinos se mueven en sentidos opuestos y la onda no avanza. Es la
  misma difracción de Bragg que abre los gaps de los electrones.

### Dos átomos por celda

Si la base tiene dos átomos, aparecen dos tipos de ondas. En las **acústicas**,
los dos átomos de la celda se mueven casi juntos cuando $k$ es pequeño, y
$\omega$ tiende a cero. En las **ópticas**, se mueven en sentidos opuestos, y
$\omega$ es alta incluso con $k = 0$. En un cristal iónico, ese movimiento
separa cargas y absorbe luz infrarroja. De ahí su nombre.

{{< svg src="ramas.typ" alt="Frecuencia contra k para una cadena con dos masas distintas. La rama acústica sale de cero y crece hasta el borde de la zona. La rama óptica está más arriba y baja un poco hacia el borde. Entre las dos queda un intervalo sin ondas." caption="Las dos ramas de una cadena en la que una masa es el doble de la otra. Entre ellas no hay ondas." >}}

En tres dimensiones, un cristal con $p$ átomos por celda primitiva tiene $3p$
ramas: 3 acústicas y $3p - 3$ ópticas. El cobre tiene solo las acústicas. El
silicio, con dos átomos por celda, tiene también tres ópticas.

### Fonones

La mecánica cuántica trata cada onda como un oscilador. Su energía solo cambia
en pasos de $\hbar\omega$, y cada paso se llama **fonón**. A la temperatura $T$,
una onda de frecuencia $\omega$ tiene en promedio

$$
\bar{n} = \frac{1}{e^{\hbar\omega/k_BT} - 1} \tag{2}
$$

fonones. Si $k_BT \gg \hbar\omega$, resulta $\bar{n} \simeq k_BT/\hbar\omega$, y
el número de fonones crece en proporción a $T$. Si $k_BT \ll \hbar\omega$, casi
no hay ninguno.

{{< reel slug="phonons" alt="Átomos de argón que vibran en una red triangular y las líneas de sus fonones, que se ensanchan al subir la temperatura." caption="Los fonones de un cristal de argón en dos dimensiones, medidos en una simulación." >}}

## El calor específico

En la física clásica, cada átomo oscila en tres direcciones y tiene una energía
media $3k_BT$. El calor específico por mol es

$$
C = 3R = 24.9\ \text{J mol}^{-1}\,\text{K}^{-1}.
$$

Es la **ley de Dulong y Petit**. Se cumple bien en muchos sólidos a temperatura
ambiente, pero a temperaturas bajas el valor medido tiende a cero. Al enfriar el
cristal, las ondas de frecuencia alta dejan de recibir energía, porque $k_BT$ no
alcanza para un fonón.

### El modelo de Debye

Debye hizo dos aproximaciones. Usó $\omega = v_s k$ para todas las ondas. Y
cambió la zona de Brillouin por una esfera que contiene el mismo número de
valores de $\mathbf{k}$, uno por cada celda. Si hay $n$ átomos por volumen, uno
por celda, el radio de la esfera es $k_D = (6\pi^2n)^{1/3}$. La frecuencia
máxima define la **temperatura de Debye**:

$$
k_B\Theta_D = \hbar v_s k_D. \tag{3}
$$

Al sumar la energía de los fonones de las tres ramas y derivar respecto a $T$,
obtienes

$$
C = 9R\left(\frac{T}{\Theta_D}\right)^3\int_0^{\Theta_D/T}\frac{x^4e^x}{(e^x - 1)^2}\,dx. \tag{4}
$$

A temperaturas altas, el integrando se acerca a $x^2$ y recuperas $3R$. A
temperaturas bajas, el límite de la integral tiende a infinito, la integral vale
$4\pi^4/15$ y

$$
C = \frac{12\pi^4}{5}\,R\left(\frac{T}{\Theta_D}\right)^3. \tag{5}
$$

Es la **ley $T^3$ de Debye**. Puedes entenderla sin la integral. Solo tienen
energía las ondas con $\hbar v_s k$ menor que unos $k_BT$. En el espacio de
$\mathbf{k}$ ocupan una esfera de volumen proporcional a $T^3$, y cada una
aporta unos $k_B$ al calor específico.

{{< svg src="calor.typ" alt="Calor específico contra la temperatura dividida entre la de Debye. La curva sale de cero, crece rápido y se acerca a la recta de Dulong y Petit, en 24.9 joules por mol y kelvin." caption="El calor específico según Debye. A la temperatura $\Theta_D$ ya vale el 95 % del valor clásico, la línea a trazos." >}}

La temperatura de Debye mide qué tan rígido es el cristal y qué tan ligeros son
sus átomos (valores de Kittel):

| Cristal  | $\Theta_D$ (K) |
| -------- | -------------- |
| Plomo    | 105            |
| Cobre    | 343            |
| Aluminio | 428            |
| Silicio  | 645            |
| Diamante | 2230           |

A temperatura ambiente, el plomo es un sólido clásico. El diamante no: su calor
específico está muy por debajo de $3R$.

### La red y los electrones

En un metal, el calor específico a temperaturas bajas suma dos partes:

$$
C = \gamma T + AT^3.
$$

La primera es la de los electrones y la segunda, la de la red. En el cobre se
mide $\gamma = 6.95\times 10^{-4}\ \text{J mol}^{-1}\,\text{K}^{-2}$, y la
ecuación (5) da $A = 4.8\times 10^{-5}\ \text{J mol}^{-1}\,\text{K}^{-4}$. Las
dos partes son iguales a

$$
T = \sqrt{\frac{\gamma}{A}} = 3.8\ \text{K}.
$$

Por encima domina la red. Por eso el aporte de los electrones solo se ve a unos
pocos kelvin. Si dibujas $C/T$ contra $T^2$, los datos forman una recta: el
corte con el eje da $\gamma$ y la pendiente da $A$.

## La resistencia de los metales

Un electrón cruza un cristal perfecto sin frenarse. Dos cosas rompen el orden:

- **Las impurezas y los defectos.** Están siempre ahí, y su efecto casi no
  depende de la temperatura.
- **Los fonones.** Un electrón puede absorber o emitir un fonón y cambiar de
  dirección.

Si los dos efectos son independientes, sus probabilidades de choque se suman:

$$
\frac{1}{\tau} = \frac{1}{\tau_{\text{imp}}} + \frac{1}{\tau_{\text{fon}}(T)}. \tag{6}
$$

Como $\rho = m/(ne^2\tau)$, las resistividades también se suman. Es la **regla
de Matthiessen**, y es una aproximación.

A temperaturas altas, el número de fonones es proporcional a $T$, ecuación (2).
Con más fonones hay más choques, así que $1/\tau$ y $\rho$ crecen en proporción
a $T$. Esa es la respuesta: **$\tau$ disminuye porque hay más fonones**.

A temperaturas bajas quedan pocos fonones, y desvían muy poco al electrón porque
tienen un $\mathbf{k}$ pequeño. En los metales simples, su parte de la
resistividad cae como $T^5$. Lo que queda es la **resistividad residual**, que
depende de la pureza de la muestra. Algunos metales, como el plomo, pierden toda
la resistencia por debajo de cierta temperatura. Son **superconductores**, y
este modelo no los explica.

## Las cuatro preguntas

El modelo de electrones libres dejó cuatro preguntas. Estas son las respuestas:

- **Por qué los iones no frenan a los electrones.** En una red perfecta, los
  estados de Bloch tienen velocidad constante.
- **Por qué cambia el signo de Hall.** En una banda casi llena, los huecos
  llevan la corriente.
- **Por qué el diamante es aislante.** Sus electrones llenan bandas completas y
  un gap de 5.5 eV las separa de las vacías.
- **De qué depende $\tau$.** De las impurezas y de los fonones, y el número de
  fonones crece con la temperatura.

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 1 de la práctica
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-1-vento-2019-II#problema-1" >}}):
  la energía potencial en la aproximación armónica.
- [Problema 3 de la práctica
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-1-vento-2019-II#problema-3" >}}):
  las dos ramas de una cadena con masas alternadas.
- [Problema 4 de la práctica
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-1-vento-2019-II#problema-4" >}}):
  una cadena de masas iguales con dos tipos de resorte.
- [Problema 5 de la práctica
  1]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-1-vento-2019-II#problema-5" >}}):
  el movimiento de los dos átomos en una onda óptica con $k = 0$.
