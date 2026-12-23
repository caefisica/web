---
title: "Mecanismos focales y tensor de momento"
description:
  "El primer movimiento en cada estación dice cómo está orientada la falla y
  hacia dónde se deslizó."
lead:
  "El primer movimiento en cada estación dice cómo está orientada la falla y
  hacia dónde se deslizó."
date: 2026-12-23T00:00:00-05:00
draft: false
weight: 110
types: ["física"]
---

Las estaciones están lejos de la falla y la falla suele estar enterrada. Aun
así, las ondas llevan escrita su orientación. Primero veremos por qué una falla
se rompe de golpe y después cómo leer hacia dónde se movió. Este capítulo sigue
las clases 39 a 43.

## Por qué una falla se traba y se suelta

Las placas se mueven sin parar, pero el rozamiento traba la falla. La roca a los
lados se dobla durante décadas o siglos. Cuando el esfuerzo vence al rozamiento,
la falla se desliza metros en segundos y la roca se endereza. Es el **rebote
elástico**. Reid lo propuso después del sismo de San Francisco de 1906, al
comparar medidas del terreno hechas antes y después.

### El rozamiento

Un plano se desliza cuando el esfuerzo de corte $\tau$ alcanza una fracción del
esfuerzo que lo aprieta, $\sigma_n$. En esta sección la compresión es positiva:

$$
\tau = \mu_s(\sigma_n - P_f). \tag{1}
$$

$\mu_s$ es el coeficiente de rozamiento, cerca de 0.6 a 0.85 en casi todas las
rocas. $P_f$ es la presión del agua en los poros. El agua empuja las dos caras
hacia afuera, y la falla resiste menos.

Al bajar, la roca aprieta más y resiste más. Pero también se calienta, y la roca
caliente fluye en vez de romperse. En la corteza continental el cambio ocurre
cerca de 300 °C, a unos 15 km. Por eso las fallas se traban solo en su parte
superior.

### Un bloque y un resorte

Un modelo sencillo explica los tirones. Un bloque de masa $m$ descansa en una
mesa que lo aprieta con una fuerza $N$. Lo jalas con un resorte de constante
$k$, cuyo extremo avanza despacio a la velocidad $v$. El bloque es la falla, el
resorte es la roca y $v$ es el movimiento de las placas.

**Paso 1: trabado.** El resorte se estira hasta que su fuerza llega a $\mu_sN$.

**Paso 2: se suelta.** Al moverse, el rozamiento baja a $\mu_dN$, con
$\mu_d<\mu_s$. Sea $u$ lo que avanza el bloque. El resorte pierde $ku$ de
fuerza, y la segunda ley de Newton es

$$
m\ddot u = (\mu_s - \mu_d)N - ku.
$$

**Paso 3: resuelve.** Es un oscilador que parte del reposo:

$$
u = \frac{(\mu_s - \mu_d)N}{k}\left(1 - \cos\omega t\right), \qquad \omega = \sqrt{k/m}.
$$

**Paso 4: se detiene** cuando la velocidad vuelve a cero, en $\omega t = \pi$.
El rozamiento solo frena, así que el bloque se queda ahí. Avanzó

$$
D = \frac{2(\mu_s - \mu_d)N}{k}, \tag{2}
$$

y el resorte tarda $T = D/v$ en volver a cargarse.

{{< svg src="deslizador.typ" alt="Dos gráficas contra el tiempo. Arriba, la fuerza del resorte sube en línea recta hasta 11.8 newtons y cae de golpe a 5.9, una y otra vez. Abajo, la posición del bloque es una escalera que sigue a la recta del extremo del resorte." caption="Fuerza del resorte y posición del bloque. Cada escalón es un sismo." >}}

**Ejemplo.** Un ladrillo de 2 kg, un elástico de 50 N/m, $\mu_s = 0.60$ y
$\mu_d = 0.45$. Lo jalas a 1 cm/s. Con $N = 19.6$ N, salta 11.8 cm en 0.63 s, y
espera otros 11.8 s para el siguiente salto.

El salto no depende de $v$, pero la espera sí. Además, la fuerza baja solo en
parte: de 11.8 a 5.9 N. En una falla real el rozamiento cambia de un lugar a
otro y las fallas vecinas también empujan. Por eso los sismos no llegan a
intervalos iguales.

## Tres ángulos

La falla es un plano y el deslizamiento es una flecha en ese plano. Hacen falta
tres ángulos:

- **Rumbo** $\phi_f$: dirección de la línea horizontal del plano, desde el norte
  en sentido horario. Se elige de modo que el plano baje hacia tu derecha.
- **Buzamiento** $\delta$: inclinación del plano desde la horizontal, de 0 a
  90°.
- **Deslizamiento** $\lambda$: dirección en que se mueve el bloque de arriba. Se
  mide dentro del plano, desde el rumbo y en sentido antihorario visto desde el
  bloque de arriba, de $-180°$ a $180°$.

| $\lambda$ | Falla               | Qué pasa                                 |
| --------- | ------------------- | ---------------------------------------- |
| 0°        | De rumbo, sinistral | El bloque del frente va a la izquierda   |
| 180°      | De rumbo, dextral   | El bloque del frente va a la derecha     |
| 90°       | Inversa             | El bloque de arriba sube: hay compresión |
| $-90°$    | Normal              | El bloque de arriba baja: hay extensión  |

{{< svg src="falla.typ" alt="Un plano inclinado en perspectiva. Sobre él, la flecha s va a lo largo del rumbo y la flecha q sube por la pendiente. La flecha d del deslizamiento está entre las dos, a un ángulo lambda de s. La normal n sale del plano hacia arriba. El plano hace un ángulo delta con la horizontal." caption="Los vectores de una falla. El bloque de arriba se mueve según $\hat d$." >}}

Ahora los pasamos a vectores. Los ejes son norte, oeste y arriba.

**Paso 1: a lo largo del rumbo.** $\hat s = (\cos\phi_f, -\text{sen}\,\phi_f,
0)$. El signo menos aparece porque el segundo eje es el oeste.

**Paso 2: subiendo por el plano.** El plano baja hacia la derecha, así que sube
hacia la izquierda: $\hat q = (\cos\delta\,\text{sen}\,\phi_f,
\cos\delta\cos\phi_f, \text{sen}\,\delta)$.

**Paso 3: la normal y el deslizamiento.**

$$
\begin{aligned}
\hat n &= (-\text{sen}\,\delta\,\text{sen}\,\phi_f,\ -\text{sen}\,\delta\cos\phi_f,\ \cos\delta),\\
\hat d &= \cos\lambda\,\hat s + \text{sen}\,\lambda\,\hat q.
\end{aligned} \tag{3}
$$

$\hat n$ va del bloque de abajo al de arriba. Como $\hat d$ está en el plano,
$\hat n\cdot\hat d = 0$.

**Ejemplo.** Una falla inversa como las de la costa del Perú: rumbo 320°,
buzamiento 20° y deslizamiento 90°. De (3), $\hat n = (0.220, -0.262, 0.940)$ y
$\hat d = (-0.604, 0.720, 0.342)$. El bloque de arriba va al suroeste y sube.

## El primer movimiento

Si la roca se mueve hacia la estación, la primera P empuja el suelo hacia
arriba: es una **compresión**. Si se aleja, lo jala hacia abajo: es una
**dilatación**. Alrededor del foco hay cuatro cuadrantes, dos de cada tipo. Los
separan dos planos perpendiculares: el de la falla y el **plano auxiliar**.

Con $\hat\gamma$ la dirección en que sale el rayo, el tamaño y el signo de la P
los da

$$
R = 2(\hat n\cdot\hat\gamma)(\hat d\cdot\hat\gamma). \tag{4}
$$

Es cero si el rayo sale por el plano de la falla, donde $\hat n\cdot\hat\gamma =
0$, o por el auxiliar, donde $\hat d\cdot\hat\gamma = 0$. Es máximo a 45° de los
dos.

Para dibujarlo, imagina una esfera pequeña alrededor del foco. Los rayos hacia
estaciones lejanas salen hacia abajo, con el ángulo $i$ desde la vertical que da
el [parámetro del
rayo]({{< relref "/apuntes/sismología/8-el-interior-de-la-tierra" >}}). Cada
estación marca un punto en la mitad inferior de la esfera. Vista desde arriba y
coloreada donde $R>0$, esa mitad es la **pelota de playa**.

{{< svg src="pelotas.typ" alt="Tres pelotas de playa. La falla de rumbo tiene cuatro cuartos alternados. La inversa tiene el centro coloreado. La normal tiene el centro blanco y los lados coloreados. Debajo de cada una, un esquema de los bloques que se mueven." caption="Los tres tipos básicos, con rumbo al norte. Abajo: vista desde arriba para la falla de rumbo y corte vertical para las otras dos." >}}

**Ejemplo.** En la falla anterior, un rayo que sale con acimut 50° e $i = 25°$
tiene $R = 1.00$: el suelo sube con fuerza. Con acimut 230° e $i = 60°$, $R =
-0.98$: baja. Con acimut 230° e $i = 25°$, $R = -0.17$: la señal es débil,
porque está cerca de un plano nodal.

Las ondas no distinguen la falla de su plano auxiliar, porque en (4) puedes
intercambiar $\hat n$ y $\hat d$. Más estaciones no lo resuelven. Para elegir se
usan las réplicas, la geología, la deformación del suelo o la dirección en que
avanzó la ruptura.

### La fuerza equivalente

¿Qué fuerzas, en una roca sin falla, darían las mismas ondas? Empieza con dos
fuerzas opuestas $F$, separadas una distancia $\epsilon$ a lo largo de $\hat n$.
Sus ondas casi se cancelan. Queda algo porque una llega antes que la otra, por
$\epsilon(\hat n\cdot\hat\gamma)/\alpha$. La resta de dos señales casi iguales
es la derivada por ese retraso:

$$
F(t + \Delta t) - F(t)\approx\dot F\,\Delta t = \frac{\hat n\cdot\hat\gamma}{\alpha}\,\epsilon\dot F.
$$

El producto $M = F\epsilon$ es el momento del par. Por eso las ondas lejanas
siguen la rapidez $\dot M$ con que crece, no $M$.

Un solo par haría girar la roca. Hace falta otro, con $\hat n$ y $\hat d$
intercambiados, que cancele el giro. Es un **doble par**. Esas fuerzas no
existen en la falla: solo dan el mismo resultado. Con $\theta$ medido desde
$\hat n$, y $\phi$ dentro del plano de la falla desde $\hat d$, la P y la S
lejanas son

$$
\begin{aligned}
u_r &= \frac{\dot M(t - r/\alpha)}{4\pi\rho\alpha^3r}\,\text{sen}\,2\theta\cos\phi,\\
u_\theta &= \frac{\dot M(t - r/\beta)}{4\pi\rho\beta^3r}\cos2\theta\cos\phi, \qquad
u_\phi = -\frac{\dot M(t - r/\beta)}{4\pi\rho\beta^3r}\cos\theta\,\text{sen}\,\phi.
\end{aligned} \tag{5}
$$

El factor de la P es el mismo $R$ de (4). En sus máximos, la S es mayor que la P
por $\alpha^3/\beta^3$, unas cinco veces en un sólido de Poisson.

{{< svg src="lóbulos.typ" alt="Dos figuras de radiación alrededor de una falla horizontal. La de la P tiene cuatro lóbulos a 45 grados de la falla, dos con signo más y dos con signo menos. La de la S tiene cuatro lóbulos a lo largo de la falla y de su perpendicular." caption="Amplitud según la dirección, con la falla horizontal. Cada figura tiene su propia escala." >}}

Donde la P es cero, la S es máxima. Donde la P es máxima, la S es cero.

## Tensor de momento

El tamaño de la fuente es el **momento sísmico**, con $S$ el área que se
deslizó, $\bar D$ el deslizamiento medio y $\mu$ la rigidez de la roca:

$$
M_0 = \mu\bar DS. \tag{6}
$$

**Ejemplo.** Una falla de 100 km por 20 km se desliza 2 m en roca de 30 GPa.
Entonces $M_0 = 1.2\times10^{20}$ N·m. Aunque N·m también es la unidad de la
energía, el momento no es la energía de las ondas.

El tamaño y la orientación se guardan juntos en una tabla de $3\times3$, el
**tensor de momento**:

$$
M_{ij} = M_0(n_id_j + n_jd_i). \tag{7}
$$

Cada componente es un par: la fuerza va a lo largo de $i$ y la separación, a lo
largo de $j$. La tabla es simétrica, así que tiene seis números distintos.

Para entenderla, aplícala a un vector: $M\vec v = M_0[\hat n(\hat d\cdot\vec
v) + \hat d(\hat n\cdot\vec v)]$. Prueba tres vectores:

- **T**, $\hat n + \hat d$. Los dos productos escalares valen 1 y sale $M_0(\hat
  n + \hat d)$. Es un vector propio con valor $M_0$. Está en medio de los
  cuadrantes de compresión.
- **P**, $\hat n - \hat d$. Sale el mismo vector con valor $-M_0$. Está en medio
  de los de dilatación.
- **B**, $\hat n\times\hat d$. Sale cero. Es la línea donde se cortan los dos
  planos.

La traza es la suma de los tres valores: $M_0 - M_0 + 0 = 0$. Deslizar no cambia
el volumen.

Estos tres ejes y la traza tienen una
[demostración en Lean](https://github.com/caefisica/lean/blob/master/Caefisica/Seismology/DoubleCouple.lean),
revisada por computadora.

Los nombres confunden. El eje T, de tensión, está en el cuadrante de compresión:
allí las fuerzas jalan desde el foco y empujan a la estación. Además, T y P
están a 45° de la falla por construcción. Una falla nueva suele romperse a unos
30° del esfuerzo mayor, porque a 45° el plano está más apretado. Los ejes solo
aproximan los esfuerzos de la corteza.

La ventaja del tensor es que las ondas dependen de él de forma lineal: el doble
de $M_{ij}$ da el doble de señal. Sus seis números salen de los sismogramas con
mínimos cuadrados, y muchos observatorios lo hacen en minutos.

### Fuentes que no son una falla

- **Explosión**: los tres valores propios son iguales y positivos. Todas las
  estaciones ven compresión. Hay mucha P y poca onda superficial.
- **Dipolo compensado (CLVD)**: los valores están en proporción $2, -1, -1$, o
  al revés. Aparece en volcanes, y también al sumar dos fallas distintas que se
  mueven casi a la vez.

El tensor de un sismo común suele traer un residuo pequeño de este segundo tipo.
Muchas veces es solo error del modelo de la Tierra.

## Preguntas

**1.** Halla $\hat n$ y $\hat d$ de una falla inversa con rumbo al norte,
buzamiento de 30° y deslizamiento de 90°. Comprueba que son perpendiculares.

{{< details "Solución" >}}

De (3), $\hat n = (0, -0.5, 0.866)$ y $\hat d = (0, 0.866, 0.5)$. El producto
escalar es $-0.433 + 0.433 = 0$. El bloque de arriba se mueve hacia el oeste y
hacia arriba.

{{< /details >}}

**2.** Escribe el tensor de esa falla y halla el eje T.

{{< details "Solución" >}}

De (7), en ejes norte, oeste y arriba, con $2n_2d_2 = -0.866$, $2n_3d_3 = 0.866$
y $n_2d_3 + n_3d_2 = 0.5$:

$$
M = M_0\begin{pmatrix}0 & 0 & 0\\0 & -0.866 & 0.5\\0 & 0.5 & 0.866\end{pmatrix}.
$$

El eje T es $(\hat n + \hat d)/\sqrt2 = (0, 0.259, 0.966)$, a 15° de la
vertical. En una falla inversa T apunta hacia arriba y P es casi horizontal.

{{< /details >}}

**3.** ¿Cuál es el plano auxiliar de esa falla?

{{< details "Solución" >}}

Intercambia los vectores: la normal del auxiliar es $\hat d = (0, 0.866, 0.5)$.
Su componente vertical es $\cos\delta_2 = 0.5$, y $\delta_2 = 60°$. La normal se
inclina al oeste, así que el plano baja al oeste y su rumbo es 180°. En una
falla inversa o normal pura, los dos buzamientos suman 90°.

{{< /details >}}

**4.** Una falla normal en los Andes mide 30 km de largo, tiene buzamiento de
40° y llega desde la superficie hasta 12 km de profundidad. Se desliza 1 m en
roca de 30 GPa. Halla su momento.

{{< details "Solución" >}}

El ancho se mide sobre el plano: $12/\text{sen}\,40° = 18.7$ km, no 12. Entonces
$M_0 = 30\times10^9(30\,000)(18\,700)(1) = 1.7\times10^{19}$ N·m.

{{< /details >}}

**5.** Separa un dipolo vertical, $M = \text{diag}(0, 0, M_{zz})$, en una parte
que cambia el volumen y un CLVD.

{{< details "Solución" >}}

La parte que cambia el volumen es un tercio de la traza en cada eje:

$$
\text{diag}(0, 0, M_{zz}) = \tfrac{1}{3}M_{zz}\,\text{diag}(1, 1, 1) + \tfrac{1}{3}M_{zz}\,\text{diag}(-1, -1, 2).
$$

{{< /details >}}
