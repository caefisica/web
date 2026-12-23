---
title: "Radiactividad"
description:
  "La ley del decaimiento, las cadenas radiactivas, y qué cambia en el núcleo
  cuando emite una partícula alfa, una beta o un fotón."
lead:
  "La ley del decaimiento, las cadenas radiactivas, y qué cambia en el núcleo
  cuando emite una partícula alfa, una beta o un fotón."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 40
types: ["física"]
---

## La ley del decaimiento

No se puede saber cuándo decaerá un núcleo. Solo se conoce su probabilidad por
unidad de tiempo, $\lambda$, que no depende de su edad ni de la temperatura. Con
$N$ núcleos,

$$
\frac{dN}{dt} = -\lambda N \quad\Rightarrow\quad N = N_0e^{-\lambda t}. \tag{1}
$$

El **periodo de semidesintegración** es el tiempo en que decae la mitad:

$$
T_{1/2} = \frac{\ln 2}{\lambda}. \tag{2}
$$

La vida media es $\tau = 1/\lambda$, que es mayor. No las confundas.

La **actividad** es el número de decaimientos por segundo:

$$
A = \lambda N = A_0e^{-\lambda t}. \tag{3}
$$

Se mide en becquerel (1 Bq = 1 decaimiento por segundo) o en curie (1 Ci =
$3.7\times10^{10}$ Bq). Para hallar $N$ a partir de una masa $m$, usa $N =
mN_A/M$ y pon $\lambda$ en $\text{s}^{-1}$.

Si mides la actividad varias veces, cada conteo da un número algo distinto. El
capítulo de [estadística nuclear]({{< relref "8-estadística-nuclear" >}})
explica cuánto.

### Fechar

Si conoces cuánto queda, puedes despejar el tiempo:

$$
t = T_{1/2}\log_2\frac{N_0}{N}. \tag{4}
$$

- **Carbono 14** ($T_{1/2} = 5730$ años). Un ser vivo renueva su
  $^{14}\text{C}$. Al morir, la actividad baja. Sirve hasta unos 50 000 años.
- **Rocas.** Si la muestra no tenía plomo al formarse, los átomos de plomo son
  los padres que decayeron: $N_0 = N_{\text{U}} + N_{\text{Pb}}$. Se comparan
  **átomos**, no masas.

## Cadenas

El uranio 238 decae en torio, que también decae, y así hasta un plomo estable.
Para un padre 1 y un hijo 2, el número de hijos cumple

$$
\frac{dN_2}{dt} = \lambda_1N_1 - \lambda_2N_2. \tag{5}
$$

Si empiezas solo con padres,

$$
N_2 = \frac{\lambda_1N_{10}}{\lambda_2 - \lambda_1}\left(e^{-\lambda_1t} - e^{-\lambda_2t}\right). \tag{6}
$$

Es la única solución. Lo prueba esta
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/NuclearPhysics/DecayChain.lean),
revisada por computadora, que también incluye la ecuación (8).

Lo que pasa después depende de cuál vive más:

- **Equilibrio secular.** El padre vive muchísimo más que el hijo. Tras unos
  periodos del hijo, las dos actividades son iguales:

$$
\lambda_1N_1 = \lambda_2N_2. \tag{7}
$$

- **Equilibrio transitorio.** El padre vive más, pero no tanto. Los dos decaen
  al ritmo del padre, y la actividad del hijo es algo **mayor**:

$$
\frac{A_2}{A_1} = \frac{\lambda_2}{\lambda_2 - \lambda_1}. \tag{8}
$$

- **Sin equilibrio.** Si el hijo vive más que el padre, el padre se acaba y
  queda el hijo.

{{< svg src="equilibrio.typ" alt="Dos gráficas de actividad contra el tiempo. A la izquierda, la del padre es constante y la del hijo sube hasta igualarla. A la derecha, la del padre baja, y la del hijo sube, la cruza y baja un poco por encima." caption="Equilibrio secular y transitorio. El tiempo se mide en periodos del hijo. A la derecha, el periodo del padre es 8 veces el del hijo." >}}

En una roca antigua, toda la cadena del uranio está en equilibrio secular. Cada
eslabón tiene la misma actividad, y el número de átomos es proporcional a su
periodo.

En cada decaimiento, $A$ baja 4 o no cambia. Por eso hay cuatro cadenas, según
el resto de dividir $A$ entre 4:

| Serie    | Empieza en        | Termina en        |
| -------- | ----------------- | ----------------- |
| $4n$     | $^{232}\text{Th}$ | $^{208}\text{Pb}$ |
| $4n + 1$ | $^{237}\text{Np}$ | $^{205}\text{Tl}$ |
| $4n + 2$ | $^{238}\text{U}$  | $^{206}\text{Pb}$ |
| $4n + 3$ | $^{235}\text{U}$  | $^{207}\text{Pb}$ |

La del neptunio ya casi no existe en la naturaleza: su periodo, de 2 millones de
años, es muy corto comparado con la edad de la Tierra.

## Los tres decaimientos

En todos se libera una energía $Q$, que es la masa que se pierde por $c^2$. Con
masas atómicas:

| Decaimiento         | Cambio                       | $Q/c^2$                         |
| ------------------- | ---------------------------- | ------------------------------- |
| $\alpha$            | $Z - 2$, $A - 4$             | $M - M' - M(^4\text{He})$       |
| $\beta^-$           | $n\to p + e^- + \bar{\nu}_e$ | $M - M'$                        |
| $\beta^+$           | $p\to n + e^+ + \nu_e$       | $M - M' - 2m_e$                 |
| Captura electrónica | $p + e^-\to n + \nu_e$       | $M - M'$                        |
| $\gamma$            | Baja de nivel                | La diferencia entre los niveles |

$M$ es la masa del átomo inicial y $M'$, la del final. El $\beta^+$ necesita que
el átomo inicial pese al menos 1.022 MeV$/c^2$ más. Si no, solo puede haber
captura.

### Alfa

Salen solo dos cuerpos, y la conservación del momento fija sus energías. La alfa
se lleva casi todo:

$$
K_\alpha \approx Q\,\frac{A - 4}{A}. \tag{9}
$$

**Ejemplo.** Para $^{210}\text{Po}\to{}^{206}\text{Pb} + \alpha$, $Q = 5.41$ MeV
y $K_\alpha = 5.30$ MeV.

La alfa no tiene energía suficiente para pasar por encima de la barrera
eléctrica, que en estos núcleos mide más de 20 MeV. La cruza por **efecto
túnel**. La probabilidad depende tanto de la energía que, entre 4 y 9 MeV, los
periodos van de miles de millones de años a menos de un microsegundo.

### Beta

El electrón sale con cualquier energía entre cero y $Q$. Con dos cuerpos saldría
siempre con la misma. En 1930, Pauli propuso que una tercera partícula se lleva
el resto: el **neutrino**. Los neutrinos solo sienten la interacción débil y
casi nunca chocan.

### Gamma

Después de un decaimiento alfa o beta, el núcleo suele quedar en un nivel
excitado. Al bajar emite un fotón. No cambian ni $Z$ ni $A$.

## La dosis

| Magnitud          | Qué mide                                              | Unidad       |
| ----------------- | ----------------------------------------------------- | ------------ |
| Exposición        | Carga que los fotones liberan en un kilogramo de aire | C/kg (o R)   |
| Dosis absorbida   | Energía absorbida por kilogramo                       | gray, 1 J/kg |
| Dosis equivalente | Dosis absorbida por un factor según la radiación      | sievert      |

El factor es 1 para los fotones y los electrones, y 20 para las alfas. Con la
misma energía, una alfa daña mucho más porque la deja en un trayecto muy corto.

## Preguntas

**1.** Halla la actividad de 1 g de $^{226}\text{Ra}$, con $T_{1/2} = 1600$
años.

{{< details "Solución" >}}

$\lambda = \ln2/(1600\times3.156\times10^7\ \text{s}) = 1.37\times10^{-11}\
\text{s}^{-1}$ y $N = 6.022\times10^{23}/226 = 2.66\times10^{21}$. Entonces $A =
3.7\times10^{10}$ Bq, o 1 Ci. De ahí viene la definición del curie.

{{< /details >}}

**2.** Una madera antigua tiene el 60 % de la actividad de una madera viva. ¿Qué
edad tiene?

{{< details "Solución" >}}

$t = 5730\log_2(1/0.60) = 4200$ años.

{{< /details >}}

**3.** ¿Cuántas partículas alfa y beta emite la cadena de $^{238}\text{U}$ a
$^{206}\text{Pb}$?

{{< details "Solución" >}}

Solo las alfas cambian $A$: $(238 - 206)/4 = 8$. Bajan $Z$ en 16, de 92 a 76.
Para llegar a 82 hacen falta 6 decaimientos $\beta^-$.

{{< /details >}}

**4.** En una roca antigua, ¿cuántos átomos de $^{226}\text{Ra}$ hay por cada
átomo de $^{238}\text{U}$, cuyo periodo es $4.47\times10^9$ años?

{{< details "Solución" >}}

Por (7), $N_{\text{Ra}}/N_{\text{U}} = 1600/(4.47\times10^9) =
3.6\times10^{-7}$. Hay un átomo de radio por cada 2.8 millones de uranio. Por
eso los Curie necesitaron toneladas de mineral.

{{< /details >}}
