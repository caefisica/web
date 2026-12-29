---
title: "Cristales"
description:
  "Cómo se describe un cristal con una red y una base, qué redes existen y cómo
  se nombran sus planos y sus direcciones."
lead:
  "Cómo se describe un cristal con una red y una base, qué redes existen y cómo
  se nombran sus planos y sus direcciones."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 20
types: ["física"]
---

Al [formar enlaces]({{< relref "/apuntes/estado-sólido/1-enlace-químico" >}}),
los átomos de casi todos los sólidos se ordenan en un patrón que se repite. Aquí
verás cómo se describe ese patrón.

## La red y la base

Un cristal repite el mismo motivo en todo el espacio. Para describirlo necesitas
dos cosas:

- **La red de Bravais**: el conjunto de puntos donde se coloca el motivo.
- **La base**: los átomos que forman el motivo.

Los puntos de la red son

$$
\mathbf{R} = n_1\mathbf{a}_1 + n_2\mathbf{a}_2 + n_3\mathbf{a}_3, \tag{1}
$$

donde $n_1$, $n_2$ y $n_3$ son enteros y los $\mathbf{a}_i$ son los **vectores
primitivos**. Desde cualquier punto de la red, el cristal se ve igual.

### La celda primitiva

Una **celda primitiva** es un volumen que contiene un solo punto de la red y
llena el espacio al repetirse. Hay muchas formas de elegirla, y todas tienen el
mismo volumen, $v = |\mathbf{a}_1\cdot(\mathbf{a}_2\times\mathbf{a}_3)|$.

La **celda de Wigner-Seitz** reúne los puntos del espacio más cercanos a un
punto de la red que a los demás. Tiene toda la simetría de la red. Para
construirla:

1. Une un punto de la red con sus vecinos.
2. Corta cada segmento por la mitad con un plano perpendicular.
3. Quédate con el menor volumen cerrado por esos planos alrededor del punto.

{{< svg src="red.typ" alt="Red triangular de puntos. A la izquierda, los dos vectores primitivos forman un rombo sombreado. A la derecha, un hexágono sombreado rodea a un punto de la red." caption="Dos celdas primitivas de la red triangular: el rombo de los vectores primitivos y la celda de Wigner-Seitz. Tienen la misma área." >}}

## Las 14 redes

Una **celda convencional** puede tener más de un punto, pero muestra mejor la
simetría. La describen tres aristas, $a$, $b$ y $c$, y tres ángulos: $\alpha$
entre $b$ y $c$, $\beta$ entre $a$ y $c$, y $\gamma$ entre $a$ y $b$. Según su
forma hay 7 sistemas. Al agregar puntos en el centro del cuerpo (I), en todas
las caras (F) o en un par de caras (C) resultan 14 redes de Bravais:

| Sistema      | Aristas         | Ángulos                                          | Redes      |
| ------------ | --------------- | ------------------------------------------------ | ---------- |
| Triclínico   | $a \ne b \ne c$ | $\alpha \ne \beta \ne \gamma$                    | P          |
| Monoclínico  | $a \ne b \ne c$ | $\alpha = \gamma = 90^\circ \ne \beta$           | P, C       |
| Ortorrómbico | $a \ne b \ne c$ | $\alpha = \beta = \gamma = 90^\circ$             | P, C, I, F |
| Tetragonal   | $a = b \ne c$   | $\alpha = \beta = \gamma = 90^\circ$             | P, I       |
| Trigonal     | $a = b = c$     | $\alpha = \beta = \gamma \ne 90^\circ$           | R          |
| Hexagonal    | $a = b \ne c$   | $\alpha = \beta = 90^\circ,\ \gamma = 120^\circ$ | P          |
| Cúbico       | $a = b = c$     | $\alpha = \beta = \gamma = 90^\circ$             | P, I, F    |

P es la red con puntos solo en los vértices, y R, la romboédrica. Faltan
combinaciones porque repiten otra red. Una tetragonal con las caras centradas,
por ejemplo, es una tetragonal centrada en el cuerpo con otra celda.

### Las tres redes cúbicas

Aparecen a cada momento. Con los ejes a lo largo del cubo, sus vectores
primitivos son:

| Red                   | $\mathbf{a}_1$          | $\mathbf{a}_2$          | $\mathbf{a}_3$          |
| --------------------- | ----------------------- | ----------------------- | ----------------------- |
| Cúbica simple         | $a(1, 0, 0)$            | $a(0, 1, 0)$            | $a(0, 0, 1)$            |
| Centrada en el cuerpo | $\frac{a}{2}(-1, 1, 1)$ | $\frac{a}{2}(1, -1, 1)$ | $\frac{a}{2}(1, 1, -1)$ |
| Centrada en las caras | $\frac{a}{2}(0, 1, 1)$  | $\frac{a}{2}(1, 0, 1)$  | $\frac{a}{2}(1, 1, 0)$  |

El **número de coordinación** cuenta los vecinos más cercanos de un átomo. La
**fracción de empaquetamiento** es la parte del volumen que ocupan esferas
iguales que se tocan. En la red centrada en las caras, las esferas se tocan
sobre la diagonal de una cara, $4r = \sqrt{2}\,a$. Con cuatro por cubo,

$$
\frac{4\cdot\frac{4}{3}\pi r^3}{a^3} = \frac{16\pi}{3}\left(\frac{\sqrt{2}}{4}\right)^3 = \frac{\pi}{3\sqrt{2}} = 0.74.
$$

| Red                   | Puntos por cubo | Se tocan sobre          | Coordinación | Fracción |
| --------------------- | --------------- | ----------------------- | ------------ | -------- |
| Cúbica simple         | 1               | La arista, $a = 2r$     | 6            | 0.52     |
| Centrada en el cuerpo | 2               | La diagonal del cubo    | 8            | 0.68     |
| Centrada en las caras | 4               | La diagonal de una cara | 12           | 0.74     |

El cobre, el aluminio y la plata tienen una red centrada en las caras. El sodio
y el hierro, a temperatura ambiente, una centrada en el cuerpo. El polonio es el
único elemento con una red cúbica simple a presión normal.

### Dos formas de apilar esferas

En una capa de esferas que se tocan, cada una tiene seis vecinas. Llama A a las
posiciones de esa capa. La segunda capa se apoya en la mitad de los huecos, las
posiciones B. La tercera puede ir de dos maneras:

- **Encima de la primera**, y el orden se repite como ABAB… Es la **estructura
  hexagonal compacta**, o hcp.
- **Sobre los huecos que quedaron libres**, las posiciones C, y el orden es
  ABCABC… Es la red centrada en las caras, con las capas perpendiculares a la
  diagonal del cubo.

{{< svg src="apilamiento.typ" alt="A la izquierda, una capa de esferas A vista desde arriba, tres esferas B apoyadas en sus huecos y puntos en los huecos libres. A la derecha, dos pilas de cuatro capas vistas de lado: A, B, A, B, llamada hexagonal, y A, B, C, A, llamada centrada en las caras." caption="Izquierda: una capa A, tres esferas de la capa B y, con puntos, los huecos C. Derecha: los dos órdenes, vistos de lado." >}}

En las dos cada átomo tiene 12 vecinos, y las esferas ocupan el 74 % del
volumen. Ningún otro arreglo de esferas iguales ocupa más.

La hcp no es una red de Bravais, porque los átomos de las capas A y B no ven lo
mismo a su alrededor. Es una red hexagonal con una base de dos átomos. Su celda
tiene lado $a$ y altura $c$, que abarca dos capas. Una esfera B está a la
distancia $a$ de las tres A en que se apoya, y su centro está sobre el del
triángulo que forman, a $a/\sqrt{3}$ de cada vértice. Entonces

$$
a^2 = \frac{a^2}{3} + \frac{c^2}{4} \quad\Rightarrow\quad \frac{c}{a} = \sqrt{\frac{8}{3}} = 1.633.
$$

El cociente medido es 1.633 en el helio, 1.623 en el magnesio, 1.586 en el
titanio y 1.861 en el cinc. Cuanto más se aleja del ideal, peor funciona la idea
de esferas que se tocan. En el cinc, los seis vecinos de la misma capa están
bastante más cerca que los otros seis.

### Una red con dos átomos por punto

El silicio tiene una red centrada en las caras y una base de dos átomos, uno en
$(0, 0, 0)$ y otro en $\frac{a}{4}(1, 1, 1)$. Es la **estructura del diamante**.
Cada átomo tiene solo cuatro vecinos, y las esferas ocupan apenas el 34 % del
volumen.

La sal también tiene una red centrada en las caras. Su base es un ion
$\text{Na}^+$ y un ion $\text{Cl}^-$ separados por $\frac{a}{2}(1, 0, 0)$. Dos
cristales con la misma red pueden ser muy distintos.

## Planos y direcciones

Por los puntos de una red pasan infinitas familias de planos paralelos. Cada una
se nombra con tres enteros, sus **índices de Miller**. Para hallarlos:

1. Anota dónde corta un plano a los ejes, en unidades de $\mathbf{a}_1$,
   $\mathbf{a}_2$ y $\mathbf{a}_3$.
2. Toma los inversos. Si el plano es paralelo a un eje, el corte está en el
   infinito y el inverso es 0.
3. Multiplica por el menor número que los vuelve enteros.

**Ejemplo.** Un plano corta los ejes en 3, 2 y 6. Los inversos son
$\frac{1}{3}$, $\frac{1}{2}$ y $\frac{1}{6}$. Al multiplicar por 6 queda
$(231)$.

{{< svg src="miller.typ" alt="Tres ejes que salen de un punto, con los puntos de la red marcados. Un triángulo sombreado corta el eje a1 en el tercer punto, el eje a2 en el segundo y el eje a3 en el sexto." caption="El plano del ejemplo, de índices $(231)$." >}}

En las redes cúbicas se usan los ejes del cubo, aunque no sean primitivos:

{{< svg src="planos.typ" alt="Cuatro cubos, cada uno con un plano sombreado. El 100 es la cara del frente, el 200 es paralelo a ella y pasa por la mitad del cubo, el 110 contiene dos aristas opuestas y el 111 pasa por tres vértices." caption="Cuatro planos del cubo. El eje $\mathbf{a}_1$ apunta hacia ti." >}}

Con los ejes del cubo puede importar un factor común. El plano $(200)$ es
paralelo al $(100)$, pero corta el eje en $a/2$. En una red centrada en las
caras o en el cuerpo, ese plano también tiene átomos.

Una **dirección** se escribe con corchetes: $[uvw]$ es la del vector
$u\mathbf{a}_1 + v\mathbf{a}_2 + w\mathbf{a}_3$. Un signo menos va encima del
número, como en $[1\bar{1}0]$. Los símbolos $\{hkl\}$ y $\langle uvw\rangle$
reúnen todos los planos o direcciones equivalentes por simetría. En un cubo,
$\{100\}$ son las seis caras, y $\langle 111\rangle$, las cuatro diagonales en
sus dos sentidos.

En una red cúbica, $[hkl]$ es perpendicular a los planos $(hkl)$, y la distancia
de un plano al siguiente es

$$
d_{hkl} = \frac{a}{\sqrt{h^2 + k^2 + l^2}}. \tag{2}
$$

En las demás redes, $[hkl]$ casi nunca es perpendicular a $(hkl)$. El capítulo
de [red recíproca y
difracción]({{< relref "/apuntes/estado-sólido/4-red-recíproca-y-difracción" >}})
halla la distancia para todas.

## Cuántos átomos hay

La **densidad** sale de la celda. Si tiene $N$ átomos de masa $m$ y volumen $V$,

$$
\rho = \frac{Nm}{V}. \tag{3}
$$

**Ejemplo.** El cobre tiene $a = 3.615$ Å, cuatro átomos por cubo y una masa
atómica de 63.546 u:

$$
\rho = \frac{4(63.546)(1.6605\times 10^{-24}\ \text{g})}{(3.615\times 10^{-8}\ \text{cm})^3} = 8.93\ \text{g/cm}^3.
$$

En una dirección cuentas los átomos por longitud. En el cobre, los átomos se
tocan a lo largo de $[110]$, uno cada $a/\sqrt{2}$, y hay 3.91 por nanómetro. En
$[100]$ hay uno cada $a$, 2.77 por nanómetro.

En un plano cuentas los átomos por área. Los planos más separados son también
los más poblados. Cada punto de la red ocupa un volumen $v$, así que un plano
tiene

$$
\sigma = \frac{d}{v}
$$

puntos por unidad de área. En el cobre:

| Plano   | Distancia entre planos | Átomos por área     | En el cobre    |
| ------- | ---------------------- | ------------------- | -------------- |
| $(111)$ | $a/\sqrt{3}$           | $4/(\sqrt{3}\,a^2)$ | 17.7 nm$^{-2}$ |
| $(100)$ | $a/2$                  | $2/a^2$             | 15.3 nm$^{-2}$ |
| $(110)$ | $a/(2\sqrt{2})$        | $\sqrt{2}/a^2$      | 10.8 nm$^{-2}$ |

En los planos $(100)$ y $(110)$, la distancia es la mitad de la que da la
ecuación (2), porque los átomos de las caras forman planos intermedios.

Un metal se deforma cuando un plano de átomos resbala sobre otro, y resbala más
fácil en los planos más poblados y separados. En el cobre son los $\{111\}$. El
capítulo de
[defectos]({{< relref "/apuntes/estado-sólido/5-defectos-y-aleaciones" >}})
explica cómo.

## En el libro

Este capítulo sigue las secciones 2.1 y 2.5 de Ibach y Lüth, que escribe
$\mathbf{r}_n$ para los vectores de la red. La construcción de Wigner-Seitz, los
índices de Miller a partir de los cortes y las densidades siguen la unidad 2 de
las clases de Carlos Landauro.

## Preguntas

**1.** Un plano corta los ejes de una red en $4\mathbf{a}_1$ y $2\mathbf{a}_2$,
y es paralelo a $\mathbf{a}_3$. ¿Cuáles son sus índices? ¿Y si corta el segundo
eje en $-2\mathbf{a}_2$?

{{< details "Solución" >}}

Los inversos son $\frac{1}{4}$, $\frac{1}{2}$ y 0. Al multiplicar por 4 queda
$(120)$. Con el corte negativo, $(1\bar{2}0)$.

{{< /details >}}

**2.** Demuestra que las esferas de una red centrada en el cuerpo ocupan el 68 %
del volumen.

{{< details "Solución" >}}

Las esferas se tocan sobre la diagonal del cubo, $4r = \sqrt{3}\,a$, y hay dos
por cubo:

$$
\frac{2\cdot\frac{4}{3}\pi r^3}{a^3} = \frac{8\pi}{3}\left(\frac{\sqrt{3}}{4}\right)^3 = \frac{\sqrt{3}\,\pi}{8} = 0.68.
$$

{{< /details >}}

**3.** Un panal de abejas repite el mismo hexágono. ¿Sus vértices forman una red
de Bravais?

{{< details "Solución" >}}

No. Dos vértices vecinos no ven lo mismo: uno tiene una pared hacia arriba, y el
otro, hacia abajo. Es una red triangular con una base de dos puntos. Así se
ordenan los átomos del grafeno.

{{< /details >}}

**4.** El titanio es hcp, con $a = 2.95$ Å y $c/a = 1.586$. Calcula su densidad.
Su masa atómica es 47.87 u.

{{< details "Solución" >}}

La celda tiene dos átomos y volumen

$$
v = \frac{\sqrt{3}}{2}\,a^2c = \frac{\sqrt{3}}{2}\,(1.586)(2.95\ \text{Å})^3 = 35.3\ \text{Å}^3.
$$

La densidad es $2(47.87)(1.6605\times 10^{-24}\ \text{g})/(35.3\times
10^{-24}\ \text{cm}^3) = 4.51\ \text{g/cm}^3$, igual a la medida.

{{< /details >}}

**5.** El hierro pasa a 912 °C de una red centrada en el cuerpo, con $a = 2.904$
Å, a una centrada en las caras, con $a = 3.647$ Å. ¿Se dilata o se contrae?

{{< details "Solución" >}}

Compara el volumen por átomo. Antes es $a^3/2 = 12.24\ \text{Å}^3$, y después,
$a^3/4 = 12.13\ \text{Å}^3$. Se contrae 1 %, porque la red centrada en las caras
es más compacta.

Con esferas del mismo tamaño se habría contraído 8 %. Los átomos no son esferas
rígidas: con 12 vecinos, cada enlace es más débil y más largo que con 8.

{{< /details >}}

## Para practicar

Estos problemas de prácticas del curso tienen solución:

- [Problema 7 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-7" >}}):
  reconocer una red de Bravais por sus coordenadas.
- [Problema 8 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-8" >}}):
  el cociente ideal de la hcp y el sodio a baja temperatura.
- [Problema 10 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-10" >}}):
  la fracción de volumen que ocupan las esferas.
- [Problema 16 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-16" >}}):
  los índices de Miller de cuatro planos.
- [Problema 18 de la práctica dirigida
  3]({{< relref "/unmsm/pregrado/plan-2018/CFO802/practica-dirigida-3-landauro-2022-II#problema-18" >}}):
  la densidad de átomos a lo largo de tres direcciones.
- [Problema 1 de la lista
  4]({{< relref "/unmsm/pregrado/plan-2018/CFO802/lista-de-problemas-4-vento-2019-II#problema-1" >}}):
  los vectores primitivos del diamante.
