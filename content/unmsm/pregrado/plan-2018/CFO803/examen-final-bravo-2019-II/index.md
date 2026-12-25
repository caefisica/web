---
title: "Física Nuclear I: examen final 2019-II (Bravo)"
layout: "exam"
exam: "Examen final (Bravo)"
semester: "2019-II"
author: "jorge-aurelio-bravo-cabrejos"
date: 2026-12-22
draft: false
math: true
---

La hoja se titula "Segundo parcial". El examen dura dos horas.

## Problema 1

(5 puntos) Defina e ilustre los siguientes conceptos:

- a) Paridad de una función de onda
- b) Apareamiento de nucleones
- c) Momento dipolar magnético nuclear
- d) Dosis de exposición
- e) Efecto túnel

{{< details "Solución" >}}

- a) **Paridad de una función de onda.** Es su comportamiento al invertir las
  coordenadas: $\psi(-\vec r) = \pi\,\psi(\vec r)$, con $\pi = +1$ (par) o
  $\pi = -1$ (impar). En un potencial central $\pi = (-1)^\ell$. Por ejemplo, un
  nucleón en un estado $s$ o $d$ tiene paridad par, y en un estado $p$ o $f$,
  impar.
- b) **Apareamiento de nucleones.** Dos nucleones iguales en un mismo nivel $j$
  tienden a unirse con momento angular total cero, porque así se gana energía.
  Por eso los núcleos par-par tienen $I^\pi = 0^+$ y están más ligados que sus
  vecinos. Entre los núcleos estables, unos 150 son par-par y solo cuatro son
  impar-impar ($^2\text{H}$, $^6\text{Li}$, $^{10}\text{B}$ y $^{14}\text{N}$).
- c) **Momento dipolar magnético nuclear.** Mide la interacción del núcleo con
  un campo magnético, $E = -\vec\mu\cdot\vec B$. Se debe al movimiento orbital
  de los protones y al espín de todos los nucleones: $\mu = g\,\mu_N I$, con
  $\mu_N = e\hbar/(2m_p) = 3{,}152\times10^{-8}\ \text{eV/T}$. El protón tiene
  $\mu = 2{,}793\,\mu_N$ y el neutrón, $\mu = -1{,}913\,\mu_N$.
- d) **Dosis de exposición.** Es la carga de un solo signo que los rayos X o
  gamma liberan por unidad de masa de aire, $X = dQ/dm$. Se mide en C/kg. La
  unidad antigua es el roentgen: $1\ \text{R} =
  2{,}58\times10^{-4}\ \text{C/kg}$. Solo se define para fotones y en aire.
- e) **Efecto túnel.** Una partícula puede atravesar una barrera de potencial
  más alta que su energía, porque su función de onda no se anula dentro de la
  barrera. La desintegración alfa lo ilustra: en el $^{238}\text{U}$ la
  partícula alfa sale con 4,2 MeV, aunque la barrera eléctrica mide más de 25
  MeV.

{{< /details >}}

## Problema 2

(3 puntos) Teniendo como referencia las propiedades nucleares de espín
intrínseco, iso espín y el modelo nuclear de capas, explique la razón por la que
en la naturaleza el único sistema ligado de dos nucleones es el deuterón.

{{< details "Solución" >}}

**Estado orbital.** En el modelo de capas, los dos nucleones ocupan el nivel más
bajo, $1s_{1/2}$, con $\ell = 0$. La parte espacial es simétrica al
intercambiarlos.

**Pauli con isospín.** Los nucleones son fermiones, así que la función total
debe ser antisimétrica. Como la parte espacial es simétrica, el producto de
espín e isospín debe ser antisimétrico. Solo hay dos casos:

| Espín                   | Isospín                 | Sistemas posibles |
| ----------------------- | ----------------------- | ----------------- |
| $S = 0$ (antisimétrico) | $T = 1$ (simétrico)     | $nn$, $np$, $pp$  |
| $S = 1$ (simétrico)     | $T = 0$ (antisimétrico) | solo $np$         |

**Dependencia del espín.** La fuerza nuclear es más atractiva con los espines
paralelos ($S = 1$) que con los espines opuestos ($S = 0$). Con $S = 1$ alcanza
para formar un estado ligado, de $2{,}22\ \text{MeV}$. Con $S = 0$ falta poco,
pero no alcanza.

**Conclusión.** Dos neutrones o dos protones en $\ell = 0$ no pueden tener $S =
1$, porque lo prohíbe el principio de Pauli. Solo les queda $S = 0$, que no
liga; en el caso de $pp$ se suma la repulsión eléctrica. El par $np$ sí puede
tener $S = 1$ y $T = 0$: ese es el deuterón. Su espín medido, $I = 1$, lo
confirma.

{{< /details >}}

## Problema 3

(6 puntos) Considere un kilo de una roca con la antigüedad de la Tierra
($4{,}5\times10^9$ años), que contiene en masa 1 % de uranio.

- a) Calcule las concentraciones relativas de los isótopos de $^{238}\text{U}$ y
  $^{235}\text{U}$ a la fecha de la formación de esta roca teniendo como
  referencia los valores actuales.
- b) Calcule la cantidad de uranio que ha decaído durante este periodo de tiempo
  y la cantidad de isótopos de Pb que se han formado.
- c) Teniendo como base la condición de equilibrio secular, determine las
  concentraciones actuales de los isótopos de Po presentes en la roca.

{{< details "Solución" >}}

**Datos.** Suponemos que el 1 % es el contenido actual: 10 g de uranio. Los
valores actuales son 99,27 % de $^{238}\text{U}$, con $T = 4{,}468\times10^9$
años, y 0,72 % de $^{235}\text{U}$, con $T = 0{,}704\times10^9$ años. El número
total de átomos de uranio es

$$
N = \frac{10}{238{,}03}(6{,}022\times10^{23}) = 2{,}53\times10^{22}.
$$

Hoy hay $N_8 = 2{,}51\times10^{22}$ átomos de $^{238}\text{U}$ y $N_5 =
1{,}82\times10^{20}$ de $^{235}\text{U}$.

**a)** El número inicial es $N_0 = N\,2^{t/T}$:

$$
N_{8,0} = (2{,}51\times10^{22})\,2^{4{,}5/4{,}468} = 5{,}05\times10^{22},
$$

$$
N_{5,0} = (1{,}82\times10^{20})\,2^{4{,}5/0{,}7038} = 1{,}53\times10^{22}.
$$

El total inicial era $6{,}58\times10^{22}$. Las concentraciones eran 76,7 % de
$^{238}\text{U}$ y 23,3 % de $^{235}\text{U}$.

**b)** Han decaído $N_0 - N$ átomos. Cada $^{238}\text{U}$ termina en
$^{206}\text{Pb}$ y cada $^{235}\text{U}$, en $^{207}\text{Pb}$. Se forma un
átomo de plomo por cada átomo de uranio que decae, si no contamos los pocos que
siguen en los pasos intermedios:

| Cadena                               | Átomos                | U (g)    | Pb (g)  |
| ------------------------------------ | --------------------- | -------- | ------- |
| $^{238}\text{U}\to{}^{206}\text{Pb}$ | $2{,}54\times10^{22}$ | $10{,}0$ | $8{,}7$ |
| $^{235}\text{U}\to{}^{207}\text{Pb}$ | $1{,}51\times10^{22}$ | $5{,}9$  | $5{,}2$ |

En total han decaído unos 15,9 g de uranio y se han formado unos 13,9 g de
plomo.

**c)** En equilibrio secular todos los miembros de una cadena tienen la misma
actividad, $\lambda_{\text{Po}}N_{\text{Po}} = \lambda_{\text{U}}N_{\text{U}}$.
Entonces

$$
N_{\text{Po}} = N_{\text{U}}\,\frac{T_{\text{Po}}}{T_{\text{U}}}.
$$

Las actividades son $1{,}23\times10^5\ \text{Bq}$ para la cadena del
$^{238}\text{U}$ y $5{,}7\times10^3\ \text{Bq}$ para la del $^{235}\text{U}$.
Los isótopos de polonio en 1 kg de roca son:

| Isótopo           | Cadena           | Semivida             | Átomos por kg        |
| ----------------- | ---------------- | -------------------- | -------------------- |
| $^{218}\text{Po}$ | $^{238}\text{U}$ | $3{,}10\ \text{min}$ | $3{,}3\times10^7$    |
| $^{214}\text{Po}$ | $^{238}\text{U}$ | $164\ \text{μs}$     | $29$                 |
| $^{210}\text{Po}$ | $^{238}\text{U}$ | $138{,}4\ \text{d}$  | $2{,}1\times10^{12}$ |
| $^{215}\text{Po}$ | $^{235}\text{U}$ | $1{,}78\ \text{ms}$  | $15$                 |
| $^{211}\text{Po}$ | $^{235}\text{U}$ | $0{,}516\ \text{s}$  | $12$                 |

El $^{211}\text{Po}$ aparece solo en el 0,28 % de las desintegraciones de su
cadena, y ya se incluyó ese factor. Casi todo el polonio es $^{210}\text{Po}$,
unos $7\times10^{-10}\ \text{g}$ por kilo de roca.

{{< /details >}}

## Problema 4

(6 puntos)

- a) Explique el origen de la interacción Zeeman nuclear.
- b) Utilizando la Regla de Schmidt determine el momento dipolar magnético de un
  nucleído que tiene un neutrón con momento angular orbital unidad orbitando
  alrededor de una coraza completa.
- c) Calcule el desdoblamiento magnético para el nivel de menor espín en la
  presencia de un campo magnético de 50 T. Exprese su respuesta en eV.

{{< details "Solución" >}}

**a)** Un núcleo con espín $I \neq 0$ tiene un momento magnético $\vec\mu =
g\mu_N\vec I/\hbar$. En un campo $\vec B$ su energía es

$$
E_m = -\vec\mu\cdot\vec B = -g\mu_NBm,
$$

con $m = -I, \ldots, I$. El nivel, que sin campo tiene $2I + 1$ estados con la
misma energía, se separa en $2I + 1$ subniveles equidistantes. El campo puede
ser externo o el que producen los electrones del propio átomo.

**b)** La coraza completa no aporta momento angular ni magnético, así que todo
se debe al neutrón. Con $\ell = 1$ hay dos valores posibles, $j = 3/2$ y $j =
1/2$. El neutrón no tiene carga, por lo que $g_\ell = 0$, y $g_s = -3{,}826$. La
regla de Schmidt da, para $j = \ell + 1/2 = 3/2$,

$$
\mu = \frac{g_s}{2}\mu_N = -1{,}91\,\mu_N,
$$

y para $j = \ell - 1/2 = 1/2$,

$$
\mu = -\frac{g_s}{2}\,\frac{j}{j+1}\,\mu_N = +0{,}638\,\mu_N.
$$

**c)** El nivel de menor espín es $j = 1/2$, con $g = \mu/(j\mu_N) = 1{,}275$.
Se separa en dos subniveles, $m = \pm 1/2$, con diferencia

$$
\Delta E = g\mu_NB = 2{,}0\times10^{-6}\ \text{eV},
$$

con $\mu_N = 3{,}152\times10^{-8}\ \text{eV/T}$ y $B = 50\ \text{T}$.

**Nota:** en la hoja, la última parte lleva la letra d).

{{< /details >}}
