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
weight: 90
types: ["física"]
---

Las estaciones están lejos de la falla y la falla suele estar enterrada. Aun
así, las ondas llevan escrita su orientación. Este capítulo sigue las clases 39
a 43.

## Rebote elástico

Las placas se mueven sin parar, pero el rozamiento traba la falla. La roca a los
lados se dobla durante décadas o siglos. Cuando el esfuerzo vence al rozamiento,
la falla se desliza metros en segundos y la roca se endereza. Reid lo propuso
después del sismo de San Francisco de 1906, al ver cercas rectas que quedaron
cortadas y corridas.

## Tres ángulos

- **Rumbo** $\phi_f$: dirección de la traza de la falla, desde el norte en
  sentido horario, de modo que el plano baje hacia tu derecha.
- **Buzamiento** $\delta$: inclinación del plano desde la horizontal, de 0 a
  90°.
- **Deslizamiento** $\lambda$: dirección en que se mueve el bloque de arriba,
  medida sobre el plano desde el rumbo.

| $\lambda$ | Falla               | Qué pasa                                 |
| --------- | ------------------- | ---------------------------------------- |
| 0°        | De rumbo, sinistral | El bloque del frente va a la izquierda   |
| 180°      | De rumbo, dextral   | El bloque del frente va a la derecha     |
| 90°       | Inversa             | El bloque de arriba sube: hay compresión |
| $-90°$    | Normal              | El bloque de arriba baja: hay extensión  |

En ejes norte, oeste y arriba, la normal de la falla $\hat n$ y la dirección del
deslizamiento $\hat d$ son

$$
\begin{aligned}
\hat n &= (-\text{sen}\,\delta\,\text{sen}\,\phi_f,\ -\text{sen}\,\delta\cos\phi_f,\ \cos\delta),\\
\hat d &= (\cos\lambda\cos\phi_f + \text{sen}\,\lambda\cos\delta\,\text{sen}\,\phi_f,\\
&\qquad -\cos\lambda\,\text{sen}\,\phi_f + \text{sen}\,\lambda\cos\delta\cos\phi_f,\ \text{sen}\,\lambda\,\text{sen}\,\delta).
\end{aligned} \tag{1}
$$

## El primer movimiento

Si el material cerca de la falla se mueve hacia la estación, la primera P empuja
el suelo hacia arriba: es una **compresión**. Si se aleja, lo jala hacia abajo:
es una **dilatación**. Alrededor del foco hay cuatro cuadrantes, dos de cada
tipo. Los separan dos planos perpendiculares, el de la falla y el **plano
auxiliar**.

El dibujo de esos cuadrantes es la **pelota de playa**. Muestra la mitad
inferior de una esfera alrededor del foco, vista desde arriba. Lo coloreado es
compresión.

{{< svg src="pelotas.typ" alt="Tres pelotas de playa. La falla de rumbo tiene cuatro cuartos alternados. La inversa tiene el centro coloreado. La normal tiene el centro blanco y los lados coloreados. Debajo de cada una, un esquema de los bloques que se mueven." caption="Los tres tipos básicos, con rumbo al norte. Abajo: vista desde arriba para la falla de rumbo y corte vertical para las otras dos." >}}

Las ondas no distinguen la falla de su plano auxiliar. Para elegir se usan las
réplicas, la geología, la deformación del suelo o la dirección en que avanzó la
ruptura.

### La fuerza equivalente

Lejos de la falla, el deslizamiento radia igual que dos pares de fuerzas
opuestos, un **doble par**. Un solo par haría girar la roca. Con $\theta$ medido
desde la normal de la falla y $\phi$ desde el deslizamiento, la P y la S lejanas
son

$$
\begin{aligned}
u_r &= \frac{\dot M(t - r/\alpha)}{4\pi\rho\alpha^3r}\,\text{sen}\,2\theta\cos\phi,\\
u_\theta &= \frac{\dot M(t - r/\beta)}{4\pi\rho\beta^3r}\cos2\theta\cos\phi, \qquad
u_\phi = -\frac{\dot M(t - r/\beta)}{4\pi\rho\beta^3r}\cos\theta\,\text{sen}\,\phi.
\end{aligned} \tag{2}
$$

La P es cero sobre los dos planos y máxima a 45° de ellos. La S es mayor que la
P por un factor cercano a $\alpha^3/\beta^3$, unas cinco veces en un sólido de
Poisson.

## Tensor de momento

El tamaño de la fuente es el **momento sísmico**, con $S$ el área que se deslizó
y $\bar D$ el deslizamiento medio:

$$
M_0 = \mu\bar DS. \tag{3}
$$

**Ejemplo.** Una falla de 100 km por 20 km se desliza 2 m en roca de 30 GPa.
Entonces $M_0 = 1.2\times10^{20}$ N·m.

La orientación y el tamaño juntos forman el **tensor de momento**:

$$
M_{ij} = M_0(n_id_j + n_jd_i). \tag{4}
$$

Intercambia $\hat n$ y $\hat d$ y no cambia nada: es la ambigüedad de los dos
planos. La traza es $2M_0\,\hat n\cdot\hat d = 0$, porque deslizar no cambia el
volumen. Sus vectores propios son tres ejes:

- **T**, $(\hat n + \hat d)/\sqrt2$, con valor $M_0$. Está en medio de los
  cuadrantes de compresión.
- **P**, $(\hat n - \hat d)/\sqrt2$, con valor $-M_0$. Está en medio de los de
  dilatación.
- **B**, $\hat n\times\hat d$, con valor cero. Es la línea donde se cortan los
  dos planos.

La ventaja del tensor es que las ondas dependen de él de forma lineal. Sus
componentes salen de los sismogramas con mínimos cuadrados, y muchos
observatorios lo hacen en minutos.

### Fuentes que no son una falla

- **Explosión**: los tres valores propios son iguales y positivos. Todas las
  estaciones ven compresión. Hay mucha P y poca onda superficial.
- **Dipolo compensado (CLVD)**: valores $2, -1, -1$. Aparece en volcanes, y
  también al sumar dos fallas distintas que se mueven casi a la vez.

El tensor de un sismo común suele traer un residuo pequeño de este segundo tipo.
Muchas veces es solo error del modelo de la Tierra.

## Preguntas

**1.** Halla $\hat n$ y $\hat d$ de una falla inversa con rumbo al norte,
buzamiento de 30° y deslizamiento de 90°. Comprueba que son perpendiculares.

{{< details "Solución" >}}

De (1), $\hat n = (0, -0.5, 0.866)$ y $\hat d = (0, 0.866, 0.5)$. El producto
escalar es $-0.433 + 0.433 = 0$. El bloque de arriba se mueve hacia el oeste y
hacia arriba.

{{< /details >}}

**2.** Escribe el tensor de esa falla y halla el eje T.

{{< details "Solución" >}}

De (4), en ejes norte, oeste y arriba, con $n_2d_2 = -0.433$, $n_3d_3 = 0.433$ y
$n_2d_3 + n_3d_2 = 0.5$:

$$
M = M_0\begin{pmatrix}0 & 0 & 0\\0 & -0.866 & 0.5\\0 & 0.5 & 0.866\end{pmatrix}.
$$

El eje T es $(0, 0.259, 0.966)$: casi vertical, a 15° de la vertical. En una
falla inversa T apunta hacia arriba y P es casi horizontal.

{{< /details >}}

**3.** Separa un dipolo vertical, $M = \text{diag}(0, 0, M_{zz})$, en una parte
que cambia el volumen y un CLVD.

{{< details "Solución" >}}

La parte isótropa es un tercio de la traza en cada eje:

$$
\text{diag}(0, 0, M_{zz}) = \tfrac{1}{3}M_{zz}\,\text{diag}(1, 1, 1) + \tfrac{1}{3}M_{zz}\,\text{diag}(-1, -1, 2).
$$

{{< /details >}}
