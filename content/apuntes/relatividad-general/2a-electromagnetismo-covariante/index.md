---
title: "Electromagnetismo covariante"
description:
  "El campo electromagnético como tensor de Lorentz: las ecuaciones de Maxwell
  en forma covariante, la fuerza de Lorentz y los invariantes del campo."
lead:
  "El campo electromagnético como tensor de Lorentz: las ecuaciones de Maxwell
  en forma covariante, la fuerza de Lorentz y los invariantes del campo."
date: 2027-01-01T12:00:00-05:00
draft: false
weight: 25
types: ["física"]
---

Las ecuaciones de Maxwell son relativistas desde su nacimiento: no hay que
corregirlas para pasar de un sistema inercial a otro. Lo que sí está escondido
es esa invariancia. Las derivadas temporales y espaciales aparecen por separado,
y los campos eléctrico y magnético parecen dos objetos independientes.

La forma covariante junta las dos piezas. La carga y la corriente forman una
cuadricorriente, el potencial escalar y el potencial vector forman un
cuadripotencial, y las seis componentes de $\vec E$ y $\vec B$ forman un único
tensor antisimétrico. En este capítulo usamos la convención del curso: $c=1$ y
signatura $(-,+,+,+)$.

## De los potenciales al tensor de campo

El cuadripotencial es

$$
A^\mu=(\phi,\vec A),
\qquad
A_\mu=(-\phi,\vec A), \tag{1}
$$

y el tensor del campo electromagnético se define por

$$
\boxed{F_{\mu\nu}=\partial_\mu A_\nu-\partial_\nu A_\mu}. \tag{2}
$$

Con $\vec E=-\nabla\phi-\partial_t\vec A$ y $\vec B=\nabla\times\vec A$, sus
componentes covariantes son

$$
F_{\mu\nu}=
\begin{pmatrix}
0 & -E_x & -E_y & -E_z\\
E_x & 0 & B_z & -B_y\\
E_y & -B_z & 0 & B_x\\
E_z & B_y & -B_x & 0
\end{pmatrix}. \tag{3}
$$

Al subir los dos índices con $\eta^{\mu\nu}$ cambian de signo las componentes
eléctricas, pero no las magnéticas:

$$
F^{\mu\nu}=
\begin{pmatrix}
0 & E_x & E_y & E_z\\
-E_x & 0 & B_z & -B_y\\
-E_y & -B_z & 0 & B_x\\
-E_z & B_y & -B_x & 0
\end{pmatrix}. \tag{4}
$$

El tensor es antisimétrico:

$$
F_{\mu\nu}=-F_{\nu\mu}. \tag{5}
$$

Las cuatro componentes diagonales se anulan y solo quedan seis independientes:
las tres de $\vec E$ y las tres de $\vec B$. La parte magnética se recupera de
las componentes puramente espaciales. Si $\epsilon^{123}=1$,

$$
\boxed{B^i=\frac12\,\epsilon^{ijk}F_{jk}}. \tag{6}
$$

Por ejemplo, $B^3=\tfrac12(F_{12}-F_{21})=B_z$. El signo de esta relación
depende de la signatura y de la convención para $F$; la fórmula anterior es la
correcta con las matrices (3) y (4).

## Maxwell en dos ecuaciones

Una densidad de carga en movimiento es una corriente. Las dos forman la
cuadricorriente

$$
J^\mu=(\rho,\vec J). \tag{7}
$$

En unidades con $\epsilon_0=\mu_0=1$, las dos ecuaciones de Maxwell con fuentes
se escriben como una sola:

$$
\boxed{\partial_\nu F^{\mu\nu}=J^\mu}. \tag{8}
$$

La componente $\mu=0$ es la ley de Gauss:

$$
\partial_iF^{0i}=\partial_xE_x+\partial_yE_y+\partial_zE_z
=\nabla\cdot\vec E=\rho. \tag{9}
$$

La componente $\mu=1$ da

$$
\partial_0F^{10}+\partial_2F^{12}+\partial_3F^{13}
=-\partial_tE_x+\partial_yB_z-\partial_zB_y=J_x, \tag{10}
$$

la componente $x$ de la ley de Ampère-Maxwell. Las componentes $\mu=2,3$
completan su forma vectorial:

$$
\nabla\times\vec B-\partial_t\vec E=\vec J. \tag{11}
$$

La divergencia de la ecuación (8) se anula porque $F^{\mu\nu}$ es antisimétrico:

$$
\partial_\mu\partial_\nu F^{\mu\nu}=0. \tag{12}
$$

Por tanto $\partial_\mu J^\mu=0$, que es la conservación local de la carga. No
es una condición extra: ya está dentro de las ecuaciones de Maxwell.

## Las ecuaciones sin fuentes

Las otras dos ecuaciones se escriben como la identidad cíclica

$$
\boxed{
\partial_\lambda F_{\mu\nu}
+\partial_\mu F_{\nu\lambda}
+\partial_\nu F_{\lambda\mu}=0
}. \tag{13}
$$

Cuando los tres índices son espaciales, $(\lambda,\mu,\nu)=(1,2,3)$, se obtiene

$$
\nabla\cdot\vec B=0. \tag{14}
$$

Cuando uno es temporal, por ejemplo $(0,1,2)$,

$$
\partial_tB_z+\partial_xE_y-\partial_yE_x=0, \tag{15}
$$

la componente $z$ de la ley de Faraday. Las demás orientaciones dan las otras
dos componentes:

$$
\nabla\times\vec E+\partial_t\vec B=0. \tag{16}
$$

Si $F$ viene de un potencial como en (2), la ecuación (13) es automática: cada
término aparece dos veces con signos opuestos. Por eso las ecuaciones sin
fuentes no son independientes de la existencia de los potenciales.

## La fuerza de Lorentz covariante

La cuadrivelocidad es $u^\mu=\gamma(1,\vec v)$, con $u_\mu u^\mu=-1$ en la
signatura del curso. La ecuación de movimiento de una carga $q$ es

$$
\boxed{\frac{dp^\mu}{d\tau}=qF^{\mu\nu}u_\nu}. \tag{17}
$$

Para la componente espacial $x$,

$$
\frac{dp_x}{d\tau}
=q\left(F^{10}u_0+F^{12}u_2+F^{13}u_3\right)
=q\gamma\left(E_x+v_yB_z-v_zB_y\right). \tag{18}
$$

Como $dt=\gamma\,d\tau$, esta es

$$
\frac{d\vec p}{dt}=q(\vec E+\vec v\times\vec B), \tag{19}
$$

la fuerza de Lorentz. La componente temporal no es una ecuación aparte:

$$
\frac{dp^0}{d\tau}=q\gamma\,\vec E\cdot\vec v
\quad\Longrightarrow\quad
\frac{d\mathcal E}{dt}=q\,\vec E\cdot\vec v. \tag{20}
$$

El campo magnético no aparece en la potencia porque la fuerza magnética es
perpendicular a la velocidad. La energía cinética solo la cambia el campo
eléctrico.

## Cómo se transforman los campos

El tensor transforma con dos matrices de Lorentz. Para un observador que se
mueve con rapidez $\beta$ en la dirección $+x$, con

$$
x'=\gamma(x-\beta t),
\qquad
t'=\gamma(t-\beta x), \tag{21}
$$

las componentes paralelas al movimiento no cambian:

$$
\boxed{E'_x=E_x,\qquad B'_x=B_x}. \tag{22}
$$

Las transversales se mezclan:

$$
\boxed{
\begin{aligned}
E'_y&=\gamma(E_y-\beta B_z),&
E'_z&=\gamma(E_z+\beta B_y),\\
B'_y&=\gamma(B_y+\beta E_z),&
B'_z&=\gamma(B_z-\beta E_y).
\end{aligned}
} \tag{23}
$$

En forma vectorial, con $\vec v=\beta\hat x$ y $c=1$,

$$
\vec E'_\perp=\gamma(\vec E+\vec v\times\vec B)_\perp,
\qquad
\vec B'_\perp=\gamma(\vec B-\vec v\times\vec E)_\perp. \tag{24}
$$

Un campo puramente eléctrico en un sistema produce campo magnético en otro. No
hay contradicción: la separación entre fuerza eléctrica y magnética depende del
observador. Lo covariante es el tensor completo.

## Los invariantes del campo

Aunque las componentes cambian, dos combinaciones no:

$$
\boxed{
\frac12F_{\mu\nu}F^{\mu\nu}=B^2-E^2
} \tag{25}
$$

y

$$
\boxed{\vec E\cdot\vec B=\text{invariante}}. \tag{26}
$$

La primera sale de contraer el tensor consigo mismo. La segunda puede escribirse
con el tensor dual, salvo un factor numérico y un signo de convención. La
demostración directa también es sencilla: en las transformaciones (23), los
términos proporcionales a $\beta$ se cancelan al formar $B'^2-E'^2$ y $\vec
E'\cdot\vec B'$.

Estos invariantes deciden qué aspecto puede tener el campo:

- Si $\vec E\cdot\vec B=0$ en un sistema, los campos son perpendiculares en
  todos.
- Si $\vec E\cdot\vec B\ne0$, ningún observador ve desaparecer por completo uno
  de los dos campos.
- Si $\vec E\cdot\vec B=0$ y $E^2>B^2$, hay un sistema con campo puramente
  eléctrico.
- Si $\vec E\cdot\vec B=0$ y $B^2>E^2$, hay un sistema con campo puramente
  magnético.

El ángulo entre $\vec E$ y $\vec B$ no es invariante en general, porque aunque
el producto escalar lo es, los módulos $E$ y $B$ cambian por separado. La
excepción es el ángulo recto: $\vec E\cdot\vec B=0$ permanece cero. Por eso la
perpendicularidad de los campos de una onda plana en el vacío vale para todos
los observadores.

## Advertencia sobre signaturas

La signatura $(+,-,-,-)$ es igual de correcta que la del curso, pero no es la
misma convención. En esa signatura la matriz covariante suele escribirse con
$F_{01}=E_x$ y $F_{12}=-B_z$, opuesta a la matriz (3), y la ecuación con fuentes
aparece como $\partial_\mu F^{\mu\nu}=J^\nu$. La práctica calificada usa esa
convención y la declara al inicio. Lo importante es no mezclar piezas: el tensor
de una signatura no puede insertarse en la ecuación escrita para la otra sin
revisar el orden de los índices y los signos.

## Problemas de práctica

Todos son de la [práctica calificada 3,
2023-I]({{< relref "/unmsm/pregrado/plan-2018/CFE903A/practica-3-2023-I" >}}):

- [Problema
  1]({{< relref "/unmsm/pregrado/plan-2018/CFE903A/practica-3-2023-I#problema-1" >}}):
  reducir las ecuaciones de Maxwell a dos ecuaciones tensoriales.
- [Problema
  2]({{< relref "/unmsm/pregrado/plan-2018/CFE903A/practica-3-2023-I#problema-2" >}}):
  recuperar $\vec B$ de las componentes espaciales de $F$.
- [Problema
  3]({{< relref "/unmsm/pregrado/plan-2018/CFE903A/practica-3-2023-I#problema-3" >}}):
  derivar la fuerza de Lorentz en forma tensorial.
- [Problema
  4]({{< relref "/unmsm/pregrado/plan-2018/CFE903A/practica-3-2023-I#problema-4" >}}):
  transformar el tensor completo y demostrar los dos invariantes.
- [Problema
  5]({{< relref "/unmsm/pregrado/plan-2018/CFE903A/practica-3-2023-I#problema-5" >}}):
  decidir cuándo el ángulo entre los campos es invariante.

## Preguntas

**1.** ¿Por qué un tensor antisimétrico en cuatro dimensiones tiene exactamente
seis componentes independientes?

**2.** ¿Qué ecuaciones de Maxwell dependen de las fuentes y cuáles son
identidades del potencial?

**3.** ¿Por qué la componente temporal de la fuerza de Lorentz no contiene al
campo magnético?

**4.** Un observador mide solo campo eléctrico en una región. ¿Qué invariante
impide que otro observador mida solo campo magnético?

**5.** Si $\vec E$ y $\vec B$ son paralelos en un sistema, ¿siguen siendo
paralelos en todos los sistemas? ¿Qué invariante queda fijo aunque el ángulo
cambie?

**6.** ¿Qué cambia al pasar de la signatura $(-,+,+,+)$ a $(+,-,-,-)$ y qué no
cambia?

## Bibliografía

- John R. Reitz, Frederick J. Milford y Robert W. Christy, _Foundations of
  Electromagnetic Theory_, 4.ª edición, Addison-Wesley. Capítulo 22.
- David J. Griffiths, _Introduction to Electrodynamics_, 4.ª edición, Cambridge
  University Press. Capítulo 12.
- George B. Arfken, Hans J. Weber y Frank E. Harris, _Mathematical Methods for
  Physicists_, 7.ª edición, Academic Press. Sección 17.9.
