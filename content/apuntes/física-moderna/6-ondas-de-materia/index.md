---
title: "Ondas de materia"
description:
  "La hipótesis de De Broglie, la cuantización de Bohr como onda estacionaria,
  la difracción de electrones y el principio de incertidumbre."
lead:
  "La hipótesis de De Broglie, la cuantización de Bohr como onda estacionaria,
  la difracción de electrones y el principio de incertidumbre."
date: 2026-12-31T21:30:00-05:00
draft: false
weight: 60
types: ["física"]
---

La luz obligó a aceptar una dualidad incómoda. Se propaga como onda —interfiere
y difracta— y se intercambia como partícula, en fotones de energía $h\nu$. En
1924 De Broglie propuso que la dualidad no era privilegio de la luz. Si la
naturaleza es simétrica, la materia también debe tener una cara ondulatoria.

La idea podía haber quedado en una especulación elegante. No quedó en eso porque
hacía dos cosas concretas: daba una razón para la regla de cuantización de Bohr,
que hasta entonces era un postulado sin origen, y predecía un experimento. Tres
años después los electrones difractaron en cristales como lo hacen los rayos X.

## La hipótesis de De Broglie

A toda partícula de momento $p$ y energía $E$ se le asocia una onda con

$$
\boxed{\lambda=\frac hp},
\qquad
\nu=\frac Eh. \tag{1}
$$

La primera relación copia la del fotón, $p=h/\lambda$. La segunda copia
$E=h\nu$. Para la materia, sin embargo, hay una diferencia importante: la
energía incluye la energía en reposo $mc^2$, y el momento crece sin límite con
la velocidad. La longitud de onda se acorta cuando la partícula se mueve más
rápido, nunca al revés.

A velocidades pequeñas frente a $c$ el momento es $p=mv$ y basta la mecánica
clásica para los cálculos. Cuando la energía cinética se acerca a $mc^2$ hay que
usar el momento relativista,

$$
pc=\sqrt{K^2+2Kmc^2},
\qquad
\lambda=\frac{hc}{\sqrt{K^2+2Kmc^2}}. \tag{2}
$$

En el límite $K\ll mc^2$ esta expresión se reduce a $\lambda=h/\sqrt{2mK}$.

## La regla de Bohr es una onda que cierra

El capítulo del [átomo de
Bohr]({{< relref "/apuntes/física-moderna/5-el-átomo-de-bohr" >}}) terminaba con
una promesa: la condición de cuantización $mvr=n\hbar$ se puede leer de otra
manera. Despejando,

$$
2\pi r=n\frac{h}{mv}=n\lambda. \tag{3}
$$

La circunferencia de la órbita contiene exactamente $n$ longitudes de onda del
electrón. Es la condición de una **onda estacionaria**: la onda debe cerrar
sobre sí misma en fase, cresta con cresta, porque si no interferiría
destructivamente consigo misma al dar la vuelta.

{{< svg src="onda-orbita.typ" alt="Un círculo punteado con una onda sinusoidal cerrada alrededor. La onda sube y baja seis veces en la vuelta completa, de modo que la circunferencia contiene seis longitudes de onda." caption="La condición de Bohr leída como onda: la circunferencia $2\pi r$ contiene un número entero de longitudes de onda, aquí $n=6$. Solo esas órbitas dejan que la onda cierre en fase." >}}

De repente el entero $n$ deja de ser arbitrario. Es el número de longitudes de
onda que caben en la vuelta, como los armónicos de una cuerda fija por sus
extremos. El estado fundamental no puede tener $n=0$ porque una onda que no
oscila no existe: no hay onda estacionaria de longitud infinita alrededor de un
anillo. La cuantización deja de ser un postulado y se vuelve un problema de
contorno.

La comprobación numérica cierra el círculo. Con la rapidez del electrón en el
estado fundamental del hidrógeno, $v_1=2{,}19\times10^6\ \text{m/s}$,

$$
\lambda=\frac{h}{m_ev_1}=3{,}32\times10^{-10}\ \text m,
\qquad
2\pi a_0=3{,}32\times10^{-10}\ \text m, \tag{4}
$$

una longitud de onda exactamente en la primera órbita.

## Por qué no vemos las ondas a diario

Si todo tiene longitud de onda, ¿por qué una pelota no difracta en la ventana?
Porque la escala la fija $h$, que es minúscula. Una pelota de $0{,}1\ \text{kg}$
a $30\ \text{m/s}$ tiene

$$
\lambda=\frac{6{,}626\times10^{-34}}{0{,}1\times30}\ \text m
\approx2\times10^{-34}\ \text m, \tag{5}
$$

veinte órdenes de magnitud menor que un núcleo atómico. Ninguna abertura de ese
tamaño existe, así que la onda nunca tiene ocasión de mostrarse. La mecánica
clásica no es falsa: es el límite en que $\lambda$ es mucho menor que todo lo
relevante.

La situación cambia cuando la partícula es ligera y lenta. Un neutrón en
equilibrio térmico a $300\ \text K$ tiene energía cinética media
$K=\tfrac32k_BT=38{,}8\ \text{meV}$, y su longitud de onda es

$$
\lambda=\frac{h}{\sqrt{2m_nK}}=0{,}15\ \text{nm}, \tag{6}
$$

el tamaño de la separación entre átomos de un cristal. Por eso los neutrones
térmicos son una sonda de la estructura de la materia: su onda es justo de la
escala que se quiere medir.

## Los electrones difractan como los rayos X

La prueba llegó en 1927. Davisson y Germer estudiaban cómo rebotan electrones en
una superficie de níquel cuando encontraron algo inesperado: a cierta energía,
el haz reflejado salía con mucha más intensidad en una dirección precisa. No era
un rebote de bolas. Era un máximo de difracción.

Un cristal es una red tridimensional de átomos separados por distancias de
décimas de nanómetro. Los rayos X, con longitudes de onda parecidas, forman en
él patrones de difracción conocidos desde Bragg y Laue. Los electrones de
Davisson y Germer hacían lo mismo. Con $54\ \text{eV}$ de energía,

$$
\lambda=\frac{h}{\sqrt{2m_eK}}
=\frac{1239{,}8\ \text{eV\,nm}}{\sqrt{2\times511000\times54}\ \text{eV}}
=0{,}167\ \text{nm}, \tag{7}
$$

y la condición de máximo sobre los planos del cristal reproduce la posición
observada del haz intenso. Independientemente, G. P. Thomson pasó electrones
rápidos por láminas delgadas y obtuvo anillos de difracción iguales a los de los
rayos X. Las dos experiencias comparten la conclusión: el electrón llega al
cristal como una onda y el cristal la trata como tal. Thomson recibió el Nobel
por mostrar que el electrón es una onda, treinta años después de que su padre lo
recibiera por mostrar que es una partícula.

La difracción no es exclusiva de los electrones. Se observa con neutrones, con
átomos de helio e incluso con moléculas de decenas de átomos. Donde la longitud
de onda es comparable a la estructura, la interferencia aparece.

## Una partícula localizada es un paquete

Una onda pura de una sola longitud de onda se extiende por todo el espacio: no
está en ninguna parte. Un electrón, en cambio, deja un punto en la pantalla. La
imagen que reconcilia ambos hechos es el **paquete de ondas**: la suma de muchas
ondas de longitudes cercanas, que interferencia constructiva en una región
pequeña y destructiva fuera de ella.

El paquete viaja con la velocidad de grupo, y es esa velocidad la que coincide
con la velocidad de la partícula. Para el electrón de longitud de onda
$1{,}0\ \text{Å}$,

$$
v_g=\frac{p}{m_e}=\frac{h}{m_e\lambda}
=7{,}3\times10^6\ \text{m/s}. \tag{8}
$$

Hay un precio. Construir el paquete exigió mezclar longitudes de onda distintas,
es decir, momentos distintos. Ya no se puede decir que la partícula tiene un
momento exacto: tiene un intervalo de momentos. Y al revés: exigir un momento
exacto significa usar una sola onda, extendida por todas partes.

## El principio de incertidumbre

Ese precio se puede medir. Para un paquete construido con ondas cuyos números de
onda $k=2\pi/\lambda$ abarcan un intervalo $\Delta k$, el ancho espacial obedece

$$
\Delta x\,\Delta k\ge\frac12. \tag{9}
$$

Es una propiedad general de las ondas, la misma que impide a un pulso corto de
luz ser monocromático. Como $p=\hbar k$ para la onda de De Broglie, la propiedad
se traduce en las variables de la partícula:

$$
\boxed{\Delta x\,\Delta p_x\ge\frac\hbar2}. \tag{10}
$$

Es el principio de incertidumbre de Heisenberg. No dice que el aparato de medida
perturbe al electrón, aunque también lo haga. Dice algo más profundo: no existe
el estado en que posición y momento tienen valores exactos a la vez, porque
ninguna onda puede estar concentrada en el espacio y tener una sola longitud de
onda. $\Delta x$ y $\Delta p_x$ son las anchuras de las distribuciones, no
errores de un instrumento.

**Ejemplo.** Un electrón se localiza en una región de $\Delta
x=2{,}5\ \text{μm}$. Su incertidumbre mínima en velocidad es

$$
\Delta v_x=\frac{\hbar}{2m_e\,\Delta x}
=\frac{1{,}055\times10^{-34}}{2\times9{,}11\times10^{-31}\times2{,}5\times10^{-6}}
=23\ \text{m/s}. \tag{11}
$$

Confinar más cuesta más velocidad. La relación no tiene excepciones.

La misma estructura aparece en el tiempo. Una onda que solo dura un intervalo
$\Delta t$ no puede tener una sola frecuencia, y como $E=h\nu$, el estado tiene
un intervalo de energías:

$$
\Delta E\,\Delta t\ge\frac\hbar2. \tag{12}
$$

Aquí $\Delta t$ no es una incertidumbre en un reloj, sino el tiempo que el
sistema tarda en cambiar de manera apreciable. Para un nivel excitado de un
átomo es su vida media. Un nivel que vive $\Delta t=4{,}0\times10^{-8}\ \text s$
no puede tener una energía exacta, y la línea que emite tiene un ancho mínimo

$$
\Delta f=\frac{1}{4\pi\,\Delta t}=2{,}0\times10^6\ \text{Hz}. \tag{13}
$$

Las líneas espectrales nunca son matemáticamente finas: la propia vida finita
del nivel les pone un piso al ancho. Los niveles de vida larga emiten líneas
angostas; los de vida corta, líneas anchas.

## El confinamiento tiene un precio en energía

El principio de incertidumbre es también una herramienta de estimación. Si una
partícula está confinada a una región de tamaño $d$, su momento no puede ser
cero: como mucho está tan bien definido como $p\approx\hbar/d$. Ese momento
implica energía cinética. Confinar cuesta energía, y cuesta más cuanto más
pequeña es la región.

El átomo de hidrógeno es el primer ejemplo. El electrón vive en una región del
tamaño del radio de Bohr. La estimación da

$$
K\approx\frac{\hbar^2}{2m_ea_0^2}
=\frac{(197{,}3\ \text{eV\,nm})^2}{2\times511000\ \text{eV}\times(0{,}0529\ \text{nm})^2}
=13{,}6\ \text{eV}, \tag{14}
$$

exactamente la energía de ionización. No es casualidad: el átomo existe en el
equilibrio entre la atracción del núcleo, que quiere colapsar la región, y la
energía cinética que el confinamiento impone. Achicar $a_0$ abarata energía
potencial pero encarece la cinética más rápido.

El segundo ejemplo explica por qué el núcleo no tiene electrones dentro. Un
neutrón confinado al diámetro de un núcleo, unos $10\ \text{fm}$, lleva

$$
pc\approx\frac{\hbar c}{\Delta x}
=\frac{197{,}3\ \text{MeV\,fm}}{10\ \text{fm}}=19{,}7\ \text{MeV},
\qquad
K=\frac{(pc)^2}{2m_nc^2}=0{,}21\ \text{MeV}. \tag{15}
$$

Es la escala correcta de las energías nucleares. Ahora repite el cálculo con un
electrón. El momento de confinamiento es el mismo, porque solo depende de
$\Delta x$, pero para el electrón $pc=19{,}7\ \text{MeV}$ es casi cuarenta veces
su energía en reposo de $0{,}511\ \text{MeV}$: ya no vale la expresión no
relativista y la energía cinética es prácticamente $pc$, unos $20\ \text{MeV}$.
Los electrones que salen en la radiación beta tienen energías del orden de
$1\ \text{MeV}$, muy por debajo. Si vivieran dentro del núcleo tendrían que
llevarse veinte veces más. La conclusión histórica es que no vivían dentro: se
crean en el momento de la desintegración.

El tercer ejemplo deriva un resultado exacto desde la estimación. Una partícula
en un pozo armónico tiene energía media

$$
E=\frac{(\Delta p)^2}{2m}+\frac12m\omega^2(\Delta x)^2. \tag{16}
$$

En el estado de mínima energía la incertidumbre se satura, $\Delta
p=\hbar/2\Delta x$, así que

$$
E(\Delta x)=\frac{\hbar^2}{8m(\Delta x)^2}+\frac12m\omega^2(\Delta x)^2. \tag{17}
$$

El primer término cae al ensanchar el paquete y el segundo crece. El mínimo está
en $(\Delta x)^2=\hbar/2m\omega$, donde ambos términos valen $\hbar\omega/4$. La
suma es

$$
E_0=\frac12\hbar\omega, \tag{18}
$$

la energía de punto cero del oscilador. El resultado exacto de la mecánica
cuántica sale aquí de contar hasta dos: la energía cinética del confinamiento
más la energía elástica del pozo, minimizadas juntas.

## El microscopio electrónico

El microscopio óptico no distingue detalles menores que una fracción de la
longitud de onda de la luz, unos pocos cientos de nanómetros. Si la resolución
la limita $\lambda$, la mejora obvia es usar ondas más cortas, y los electrones
acelerados las tienen extraordinariamente cortas.

Un electrón de $100\ \text{keV}$ —la energía cinética ya no es despreciable
frente a $m_ec^2=511\ \text{keV}$, así que se usa la expresión relativista—
tiene

$$
\lambda=\frac{hc}{\sqrt{K^2+2Km_ec^2}}
=\frac{1239{,}8\ \text{eV\,nm}}{3{,}35\times10^5\ \text{eV}}
=3{,}7\ \text{pm}. \tag{19}
$$

La longitud de onda es más de cien mil veces menor que la de la luz visible. Los
lentes ópticos no sirven para electrones, pero los campos magnéticos sí los
enfocan: el microscopio electrónico usa lentes magnéticas y registra la imagen
en una pantalla o un detector. La resolución real no llega a la escala del
picómetro porque las aberraciones de las lentes magnéticas son mucho peores que
las del vidrio, pero sí alcanza la escala atómica, imposible para la luz.

## ¿Una onda de qué?

Queda la pregunta difícil. La onda difracta e interfiere, pero el electrón
siempre llega como un punto. En el experimento de doble rendija con electrones
se puede bajar la intensidad hasta que solo haya un electrón en el aparato a la
vez. Cada uno deja una marca puntual en la pantalla, imposible de predecir. Sin
embargo, al acumular miles de marcas aparece el patrón de interferencia de las
dos rendijas, franja por franja.

Ningún electrón se parte en dos. Lo que pasa por las dos rendijas es la onda, y
la onda no es una onda de materia como el agua es una onda de agua: es una onda
de probabilidad. Su amplitud en cada punto fija la probabilidad de que el
electrón aparezca allí. La partícula es indivisible; la distribución de sus
llegadas es la de una onda.

Esa interpretación exige una matemática precisa: una función de onda, una
ecuación que la gobierne y reglas para extraer de ella las predicciones. Es la
ecuación de Schrödinger, el tema que sigue.

## En las clases

Este capítulo sigue el hilo de la unidad
[La materia ondulatoria](https://drive.google.com/file/d/1FbcQIcH7vlZIFbyih8gYD-VWjM0HdXpl/view)
de Sthy Flores Daorta: la hipótesis de De Broglie, la difracción de electrones y
su comparación con los rayos X, el principio de incertidumbre y el microscopio
electrónico. La última parte de la unidad introduce la función de onda y la
ecuación de Schrödinger, que corresponden al tema posterior.

## Problemas de práctica

- [Examen final
  2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-2022-I#problema-4" >}}),
  problema 4: la incertidumbre porcentual en la velocidad de un electrón.
- [Examen final 2020-I
  A]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-a-2020-I#problema-12" >}}),
  problema 12: la longitud de onda relativista de un neutrón de
  $531{,}8\ \text{MeV}$ y el tamaño del objeto que lo difracta.
- [Examen final 2020-I
  A]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-a-2020-I#problema-13" >}}),
  problema 13: la energía cinética de un neutrón confinado al núcleo.
- [Examen final 2020-I
  A]({{< relref "/unmsm/pregrado/plan-2018/CFO505/examen-final-a-2020-I#problema-16" >}}),
  problema 16: la energía del estado fundamental del oscilador por
  incertidumbre.
- [Práctica 2,
  2020-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/practica-2-2020-I#problema-3" >}}),
  problema 3: la red de difracción de Rupp para electrones a incidencia rasante.
- [Práctica 2,
  2020-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/practica-2-2020-I#problema-2" >}}),
  problema 2: la longitud de onda de De Broglie relativista de un electrón a
  $0{,}80c$.
- [Práctica dirigida 10,
  2020-I]({{< relref "/unmsm/pregrado/plan-2018/CFO505/practica-dirigida-10-2020-I#problema-6" >}}),
  problema 6: las velocidades de grupo y de fase de la onda de De Broglie.

## Preguntas

**1.** Una pelota y un electrón se mueven con la misma velocidad. ¿Cuál tiene la
mayor longitud de onda de De Broglie?

**2.** Si la velocidad de una partícula se duplica, ¿qué pasa con su longitud de
onda? ¿Depende la respuesta de si la partícula es relativista?

**3.** ¿Por qué la condición $2\pi r=n\lambda$ no admite la solución $n=0$? ¿Qué
significaría físicamente?

**4.** Un cristal sirve de red de difracción para electrones de $54\ \text{eV}$
pero no para electrones de $54\ \text{meV}$. ¿Por qué?

**5.** ¿El principio de incertidumbre desaparecería si se construyeran
instrumentos de medida perfectos?

**6.** Un nivel atómico metaestable vive mil veces más que uno ordinario. ¿Cómo
se comparan los anchos de sus líneas de emisión?

**7.** ¿Por qué la energía cinética de confinamiento crece más rápido que lo que
la atracción coulombiana gana al achicar el átomo?

**8.** Si el núcleo tuviera electrones dentro, ¿qué energía cinética mínima
tendrían? ¿Es compatible con las energías de la radiación beta, del orden de
$1\ \text{MeV}$?
