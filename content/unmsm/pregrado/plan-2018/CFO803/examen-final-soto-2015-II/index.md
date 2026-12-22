---
title: "Física Nuclear I: examen final 2015-II (Soto)"
layout: "exam"
exam: "Examen final (Soto)"
semester: "2015-II"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

(5 puntos) Considere la información que se adjunta en la Tabla siguiente para
juzgar si los procesos que se describen corresponden o no con hechos que ocurren
en la naturaleza.

| Núcleos                 | $^2\text{H}$ | $^4\text{He}$ | $^6\text{Li}$ | $^8\text{Be}$ | $^{12}\text{C}$ |
| ----------------------- | ------------ | ------------- | ------------- | ------------- | --------------- |
| Energía de enlace (MeV) | $2{,}22$     | $28{,}3$      | $31{,}99$     | $56{,}5$      | $92{,}16$       |

- A. El $^8\text{Be}$ puede desintegrarse espontáneamente en dos partículas alfa
  que quedan en reposo en el entorno de la superficie del núcleo.
- B. El $^{12}\text{C}$ puede desintegrarse mediante la emisión de tres
  partículas alfa que al ser emitidas abandonan definitivamente el núcleo con
  una energía de 7,26 MeV.

{{< details "Solución" >}}

La energía liberada es la diferencia entre la energía de enlace final y la
inicial. Un proceso espontáneo necesita $Q \gt 0$.

**A.** Para $^8\text{Be} \rightarrow 2\,{}^4\text{He}$,

$$
Q = 2(28{,}3) - 56{,}5 = +0{,}1\ \text{MeV}.
$$

La desintegración espontánea es posible, y de hecho ocurre en unos
$10^{-16}\ \text{s}$. Pero las partículas alfa no quedan en reposo junto al
núcleo. Cuando sus superficies se tocan, sus centros están a unos
$3{,}8\ \text{fm}$ y su repulsión eléctrica vale

$$
U = \frac{(2)(2)(1{,}44)}{3{,}8} = 1{,}5\ \text{MeV},
$$

mayor que $Q$. Deben atravesar esta barrera por efecto túnel, y luego la
repulsión las aleja. Al final cada una se lleva la mitad de $Q$, unos
$0{,}05\ \text{MeV}$. El proceso, tal como se describe, no ocurre.

**B.** Para $^{12}\text{C} \rightarrow 3\,{}^4\text{He}$,

$$
Q = 3(28{,}3) - 92{,}16 = -7{,}26\ \text{MeV}.
$$

El valor es negativo: el $^{12}\text{C}$ no puede desintegrarse así por sí solo,
y las partículas alfa no salen con 7,26 MeV. Al contrario, hay que entregar al
menos esa energía para separarlo en tres partículas alfa. En la naturaleza
ocurre el proceso inverso: en las estrellas, tres partículas alfa se unen en
$^{12}\text{C}$ y liberan 7,26 MeV.

{{< /details >}}

## Problema 2

(5 puntos) Usted dispone de una muestra radiactiva de $^{232}\text{Th}$ que al
momento de ser analizada contiene 3,65 g de este elemento y 0,75 g de
$^{208}\text{Pb}$, ya que la cadena radiactiva del Torio tiene como núcleo
estable a éste. Determine cuánto tiempo ha transcurrido desde que fue
encapsulada la muestra hasta ser analizada, tomando en cuenta la relación
$\text{Th}/\text{Pb}$ y que el período de semidesintegración vale $T_{1/2} =
27\ \text{días}$.

{{< details "Solución" >}}

**Número de átomos.** Cada $^{232}\text{Th}$ que decae termina en un
$^{208}\text{Pb}$. Suponemos que al inicio no había plomo y que casi no quedan
núcleos en los pasos intermedios. En moles,

$$
n_{\text{Th}} = \frac{3{,}65}{232} = 0{,}01573, \qquad n_{\text{Pb}} = \frac{0{,}75}{208} = 0{,}00361.
$$

La cantidad inicial de torio era $n_{\text{Th}} + n_{\text{Pb}}$.

**Tiempo.** De $n_{\text{Th}} = (n_{\text{Th}} + n_{\text{Pb}})\,2^{-t/T}$ se
obtiene

$$
t = T\,\frac{\ln\left(1 + n_{\text{Pb}}/n_{\text{Th}}\right)}{\ln 2} = T\,\frac{\ln 1{,}229}{0{,}693} = 0{,}298\,T.
$$

Con $T = 27$ días, $t \approx 8{,}0$ días.

**Nota:** la semivida real del $^{232}\text{Th}$ es de $1{,}4\times10^{10}$
años, no de 27 días. Con ese valor, la misma relación $\text{Th}/\text{Pb}$ da
$t = 0{,}298(1{,}4\times10^{10}) \approx 4{,}2\times10^9$ años, una edad típica
de las rocas más antiguas.

{{< /details >}}

## Problema 3

(5 puntos) Se dispone de 1 litro de agua; si todo el deuterio que contiene se
fusionara mediante la reacción d-d, determine la cantidad de energía que se
liberaría en el proceso, considerando que el deuterio constituye el 0,0148 % del
hidrógeno natural.

**Sugerencia:** Tome en cuenta que hay dos posibles reacciones nucleares que
tienen un 50 % de ocurrencia:

$$
\,{}^2_1\text{H} + {}^2_1\text{H} \rightarrow {}^3_2\text{He} + n + 3{,}27\ \text{MeV},
$$

$$
\,{}^2_1\text{H} + {}^2_1\text{H} \rightarrow {}^3_1\text{H} + {}^1_1\text{H} + 4{,}03\ \text{MeV}.
$$

{{< details "Solución" >}}

**Núcleos de deuterio.** Un litro de agua tiene una masa de 1000 g y cada
molécula tiene dos átomos de hidrógeno:

$$
N_d = \frac{1000}{18{,}02}(6{,}022\times10^{23})(2)(1{,}48\times10^{-4}) = 9{,}89\times10^{21}.
$$

**Energía.** Cada reacción consume dos deuterones, así que hay $N_d/2 =
4{,}95\times10^{21}$ reacciones. La energía media por reacción es $(3{,}27 +
4{,}03)/2 = 3{,}65\ \text{MeV}$:

$$
E = (4{,}95\times10^{21})(3{,}65\ \text{MeV}) = 1{,}81\times10^{22}\ \text{MeV} = 2{,}9\times10^9\ \text{J}.
$$

Son unos 800 kWh, casi lo mismo que se obtiene al quemar 85 litros de gasolina.
No contamos la energía de las fusiones posteriores del $^3\text{H}$ y del
$^3\text{He}$.

{{< /details >}}

## Problema 4

(5 puntos) En cada uno de los procesos que se muestran, establezca el tipo y
características de las partículas que faltan. Explique cada ley utilizada y los
elementos distintivos de la interacción en las que se involucran.

- A. $\mu^+ \rightarrow \square + \nu_e + \bar\nu_\mu$
- B. $\bar n \rightarrow \square + e^+ + \nu_e$
- C. $\nu_e + \square \rightarrow e^- + p$
- D. $\square + p \rightarrow \pi^0 + n$

{{< details "Solución" >}}

En todos los casos se conservan la carga eléctrica $Q$, el número bariónico $B$
y los números leptónicos $L_e$ y $L_\mu$.

**A. Un positrón, $e^+$.** La carga exige $Q = +1$. A la izquierda $L_\mu = -1$
y $L_e = 0$. El $\bar\nu_\mu$ ya tiene $L_\mu = -1$, y el $\nu_e$ tiene $L_e =
+1$, así que falta $L_e = -1$. Es un leptón de espín 1/2 y masa
$0{,}511\ \text{MeV}/c^2$.

**B. Un antiprotón, $\bar p$.** El antineutrón tiene $Q = 0$ y $B = -1$. El
$e^+$ y el $\nu_e$ cancelan sus números leptónicos y suman carga $+1$. Falta una
partícula con $Q = -1$ y $B = -1$. Es un antibarión ($\bar u\bar u\bar d$) de
espín 1/2 y masa $938{,}3\ \text{MeV}/c^2$. El proceso es la desintegración beta
del neutrón, con todas las partículas cambiadas por sus antipartículas.

**C. Un neutrón, $n$.** A la derecha, la carga total es 0 y $B = 1$. El número
$L_e = 1$ ya está en ambos lados. Falta un barión neutro. Es el neutrón ($udd$),
de espín 1/2 y masa $939{,}6\ \text{MeV}/c^2$.

**D. Un pion negativo, $\pi^-$.** A la derecha, $Q = 0$ y $B = 1$. El protón ya
aporta $B = 1$ y $Q = +1$. Falta una partícula con $Q = -1$, $B = 0$ y sin
número leptónico ni extrañeza. El más ligero de estos mesones es el $\pi^-$
($\bar ud$), de espín 0 y masa $139{,}6\ \text{MeV}/c^2$.

**Interacciones.**

- **A, B y C son débiles.** Participan neutrinos, que solo sienten esta
  interacción, y cambia el tipo de los quarks o de los leptones. La transmiten
  los bosones $W^\pm$, de unos 80 GeV. Por eso su alcance es muy corto, unos
  $10^{-3}\ \text{fm}$, y los procesos son lentos: el muon vive
  $2{,}2\ \text{μs}$ y el neutrón, unos 15 minutos.
- **D es fuerte.** Solo participan hadrones y no cambia el tipo de los quarks,
  solo se reagrupan. Conserva además el isospín y ocurre en unos
  $10^{-23}\ \text{s}$.

{{< /details >}}

## Problema 5

(5 puntos) Explique brevemente en qué consiste el Modelo de los Quarks y sobre
esta base justifique desde el punto de vista del mismo la comprobada
inestabilidad del neutrón en estado libre.

{{< details "Solución" >}}

**Modelo de los quarks.** Lo propusieron Gell-Mann y Zweig en 1964. Los hadrones
no son elementales, sino que están formados por quarks, partículas de espín 1/2
con carga eléctrica fraccionaria:

- Hay seis tipos: $u$, $c$ y $t$, con carga $+2/3$, y $d$, $s$ y $b$, con carga
  $-1/3$.
- Los bariones tienen tres quarks y los mesones, un quark y un antiquark.
- Cada quark lleva una de tres cargas de color. Solo se observan combinaciones
  sin color neto, y por eso no se ven quarks libres.

El protón es $uud$, con carga $\frac23 + \frac23 - \frac13 = 1$. El neutrón es
$udd$, con carga $\frac23 - \frac13 - \frac13 = 0$.

**Inestabilidad del neutrón.** El quark $d$ tiene más masa que el $u$, unos
$4{,}7$ frente a $2{,}2\ \text{MeV}/c^2$. La interacción débil permite que un
quark $d$ del neutrón pase a $u$ al emitir un bosón $W^-$, que enseguida forma
un electrón y un antineutrino:

$$
d \rightarrow u + W^-, \qquad W^- \rightarrow e^- + \bar\nu_e.
$$

El neutrón $udd$ queda convertido en un protón $uud$:

$$
n \rightarrow p + e^- + \bar\nu_e.
$$

El proceso es posible porque el neutrón pesa más que los productos. La energía
liberada es

$$
Q = (939{,}57 - 938{,}27 - 0{,}51)\ \text{MeV} = 0{,}78\ \text{MeV}.
$$

Como interviene la interacción débil, es lento: la vida media del neutrón libre
es de unos 880 s. El protón no puede hacer lo contrario por sí solo, porque es
el barión más ligero. Dentro de un núcleo estable el neutrón no decae, ya que el
protón resultante tendría que ocupar un nivel de mayor energía y el proceso no
liberaría energía.

{{< /details >}}
