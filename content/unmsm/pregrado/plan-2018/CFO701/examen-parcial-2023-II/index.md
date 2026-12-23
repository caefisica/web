---
title: "Electromagnetismo II: examen parcial 2023-II"
layout: "exam"
exam: "Examen parcial"
semester: "2023-II"
author: "fulgencio-villegas-silva"
original: "https://drive.google.com/file/d/1QJLDxaZ3DUml0YlEtW07M-tpkwWzkpAt/view"
date: 2026-12-22
draft: false
math: true
---

Resuelva cinco de los seis problemas. Solo se permite el uso de calculadora y
tablas de integración.

## Problema 1

Un solenoide cilíndrico de radio $R$, centrado en el eje $z$, está localizado en
la región $z_1 < z < z_2$ y transporta una corriente superficial azimutal
$\vec{K} = K\,\hat{\varphi}$, como se muestra en la figura.

{{< svg src="solenoide.typ" alt="Cilindro de radio R con eje en z, entre las alturas z1 y z2, con una corriente superficial azimutal K." >}}

1. Usando la ley de Biot-Savart, calcule el valor del campo magnético a lo largo
   del eje $z$.
2. Haga una gráfica aproximada de $B$ versus $z$.
3. Calcule el potencial vectorial $\vec{A}(\vec{r})$.
4. Calcule el campo magnético $\vec{B} = \nabla\times\vec{A}$ para puntos
   próximos al eje $z$ y compare con los resultados obtenidos en la parte 1.
5. Suponga que la amplitud de la corriente varía lentamente en la forma $K(t) =
   K_0\cos(\omega t)$. Obtenga el campo eléctrico próximo al eje $z$.

{{< details "Solución" >}}

**1.** Un anillo de ancho $dz'$ lleva la corriente $K\,dz'$. Al sumar los campos
de los anillos en el eje:

$$
B(z) = \frac{\mu_0KR^2}{2}\int_{z_1}^{z_2}\frac{dz'}{\left[R^2+(z-z')^2\right]^{3/2}}.
$$

El resultado apunta en la dirección $\hat{z}$:

$$
B(z) = \frac{\mu_0K}{2}\left[\frac{z-z_1}{\sqrt{R^2+(z-z_1)^2}} - \frac{z-z_2}{\sqrt{R^2+(z-z_2)^2}}\right].
$$

**2.** Sea $L = z_2-z_1$. La gráfica es una campana simétrica respecto al centro
del solenoide:

- El máximo está en el centro y vale $\mu_0K\,L/\sqrt{4R^2+L^2}$.
- En los extremos $z_1$ y $z_2$ vale $\mu_0K\,L/(2\sqrt{R^2+L^2})$.
- Lejos del solenoide decae como $1/|z|^3$, igual que un dipolo.

Si $L \gg R$, la curva es casi plana dentro, con valor $\mu_0K$, y baja a la
mitad en los extremos.

**3.** Por simetría $\vec{A} = A_\varphi(\rho,z)\,\hat{\varphi}$. Evaluando en
$\varphi=0$:

$$
A_\varphi(\rho,z) = \frac{\mu_0KR}{4\pi}\int_{z_1}^{z_2}dz'\int_0^{2\pi}
\frac{\cos\varphi'\,d\varphi'}{\sqrt{\rho^2+R^2-2\rho R\cos\varphi'+(z-z')^2}}.
$$

La integral no tiene forma elemental para $\rho$ cualquiera. Cerca del eje,
$\rho \ll R$, se expande el integrando a primer orden en $\rho$. Con $s^2 =
R^2+(z-z')^2$,

$$
\frac{1}{\sqrt{s^2-2\rho R\cos\varphi'}} \approx \frac{1}{s} + \frac{\rho R\cos\varphi'}{s^3}.
$$

El primer término se anula al integrar en $\varphi'$ y el segundo da $\pi\rho
R/s^3$. Queda

$$
A_\varphi \approx \frac{\mu_0KR^2\rho}{4}\int_{z_1}^{z_2}\frac{dz'}{s^3}
= \frac{\rho}{2}\,B(z),
$$

donde $B(z)$ es el campo en el eje de la parte 1.

**4.** El rotacional en coordenadas cilíndricas da

$$
B_z = \frac{1}{\rho}\frac{\partial}{\partial\rho}(\rho A_\varphi) = B(z),
\qquad
B_\rho = -\frac{\partial A_\varphi}{\partial z} = -\frac{\rho}{2}\frac{dB}{dz}.
$$

La componente axial es la misma de la parte 1. Fuera del eje aparece además una
componente radial pequeña, proporcional a $\rho$, que se anula en el eje.

**5.** Como la variación es lenta, el potencial sigue a la corriente en cada
instante: $A_\varphi = (\rho/2)B_0(z)\cos\omega t$, donde $B_0(z)$ es el campo
de la parte 1 con $K = K_0$. No hay carga acumulada, así que $\vec{E} =
-\partial\vec{A}/\partial t$:

$$
\vec{E} = \frac{\omega\rho}{2}\,B_0(z)\sin(\omega t)\,\hat{\varphi}.
$$

{{< /details >}}

## Problema 2

Considere una espira circular de radio $R$ recorrida por una corriente eléctrica
constante $I$. La espira se encuentra en el plano $xy$, con centro en el origen.
Su vector densidad de corriente es dado en coordenadas cilíndricas por
$\vec{J}(\vec{r}) = I\,\delta(\rho-R)\,\delta(z)\,\hat{\vartheta}$. En el gauge
de Coulomb, el potencial vectorial es dado por

$$
\vec{A}(\vec{r}) = \frac{\mu_0}{4\pi}\int\frac{\vec{J}(\vec{r}\,')\,dv'}{|\vec{r}-\vec{r}\,'|}.
$$

El término $|\vec{r}-\vec{r}\,'|^{-1}$ del integrando puede ser expandido en
serie para $r > r'$, de modo que

$$
\frac{1}{|\vec{r}-\vec{r}\,'|} = \frac{1}{r} + \frac{\vec{r}\cdot\vec{r}\,'}{r^3} + \dots
$$

1. Demuestre, en el caso de la espira, que el primer término de la expansión en
   serie de $\vec{A}(\vec{r})$ es nulo.
2. Demuestre que $\displaystyle\int J_x(\vec{r}\,')\,\vec{r}\,'\,dv' = -I\pi
   R^2\,\hat{\jmath}$ y $\displaystyle\int J_y(\vec{r}\,')\,\vec{r}\,'\,dv' =
   I\pi R^2\,\hat{\imath}$. Escriba el segundo término de la expansión de
   $\vec{A}(\vec{r})$.
3. El resultado de la parte 2 puede ser escrito en la forma $\vec{A}(\vec{r}) =
   \dfrac{\mu_0}{4\pi}\dfrac{\vec{m}\times\vec{r}}{r^3}$, donde $\vec{m} =
   m\,\hat{k}$. Identifique el vector $\vec{m}$ e interprete físicamente.

{{< details "Solución" >}}

Al integrar las deltas, $\vec{J}\,dv'$ se reduce a $I\,d\vec{l}\,'$ sobre la
espira, con

$$
\vec{r}\,' = R(\cos\vartheta\,\hat{\imath} + \sin\vartheta\,\hat{\jmath}),
\qquad
d\vec{l}\,' = R(-\sin\vartheta\,\hat{\imath} + \cos\vartheta\,\hat{\jmath})\,d\vartheta.
$$

**1.** El primer término es proporcional a $\oint d\vec{l}\,'$, que es cero
porque las integrales de $\sin\vartheta$ y $\cos\vartheta$ en una vuelta son
nulas:

$$
\vec{A}_1 = \frac{\mu_0I}{4\pi r}\oint d\vec{l}\,' = 0.
$$

**2.** Para la componente $x$,

$$
\int J_x\,\vec{r}\,'\,dv' = -IR^2\int_0^{2\pi}\sin\vartheta
\left(\cos\vartheta\,\hat{\imath}+\sin\vartheta\,\hat{\jmath}\right)d\vartheta
= -I\pi R^2\,\hat{\jmath}.
$$

Para la componente $y$,

$$
\int J_y\,\vec{r}\,'\,dv' = IR^2\int_0^{2\pi}\cos\vartheta
\left(\cos\vartheta\,\hat{\imath}+\sin\vartheta\,\hat{\jmath}\right)d\vartheta
= I\pi R^2\,\hat{\imath}.
$$

En el segundo término de la expansión aparece el producto de $\vec{r}$ con estas
integrales: $A_x$ lleva $\vec{r}\cdot(-I\pi R^2\,\hat{\jmath})$ y $A_y$ lleva
$\vec{r}\cdot(I\pi R^2\,\hat{\imath})$. Entonces

$$
\vec{A}_2(\vec{r}) = \frac{\mu_0}{4\pi}\,\frac{I\pi R^2}{r^3}
\left(-y\,\hat{\imath} + x\,\hat{\jmath}\right).
$$

**3.** Como $\hat{k}\times\vec{r} = -y\,\hat{\imath}+x\,\hat{\jmath}$, se
identifica

$$
\vec{m} = I\pi R^2\,\hat{k}.
$$

Es el momento dipolar magnético de la espira: la corriente por el área, con la
dirección normal que da la regla de la mano derecha. Lejos de la espira, el
campo es el de un dipolo magnético y solo depende de $\vec{m}$. No hay término
monopolar, de acuerdo con la parte 1.

{{< /details >}}

## Problema 3

Un dipolo magnético $\vec{m}$ está inmerso en el centro de una esfera de radio
$R$ y material magnetizado lineal con permeabilidad $\mu$.

1. Demuestre que el campo magnético dentro de la esfera es

   $$
   \vec{B}(\vec{r}) = \frac{\mu}{4\pi}\left\{\frac{1}{r^3}\left[3(\vec{m}\cdot\hat{r})\hat{r}-\vec{m}\right]
   \;{+}\;\frac{2(\mu_0-\mu)\,\vec{m}}{(2\mu_0+\mu)R^3}\right\}.
   $$

2. Determine el campo magnético fuera de la esfera.

El examen original escribe el factor como $\mu/\pi$. El correcto es $\mu/4\pi$,
como muestra la solución.

{{< details "Solución" >}}

No hay corrientes libres fuera del centro, así que $\vec{H} = -\nabla\Phi$ y
$\nabla^2\Phi = 0$. Tomamos $\vec{m} = m\,\hat{z}$. Cerca del centro el campo
debe ser el del dipolo en el medio $\mu$. La solución general con esa simetría
es

$$
\Phi_\text{d} = \frac{\cos\theta}{4\pi}\left(\frac{m}{r^2} - \beta r\right),
\qquad
\Phi_\text{f} = \frac{\cos\theta}{4\pi}\,\frac{m'}{r^2},
$$

dentro y fuera de la esfera, con $\beta$ y $m'$ por determinar.

En $r=R$, la componente normal de $\vec{B}$ y la componente tangencial de
$\vec{H}$ son continuas:

$$
\mu\left(\frac{2m}{R^3}+\beta\right) = \mu_0\,\frac{2m'}{R^3},
\qquad
\frac{m}{R^3}-\beta = \frac{m'}{R^3}.
$$

Al resolver el sistema:

$$
\beta = \frac{2(\mu_0-\mu)\,m}{(2\mu_0+\mu)R^3},
\qquad
m' = \frac{3\mu}{2\mu_0+\mu}\,m.
$$

**1.** El término $m/r^2$ da el campo dipolar y el término $-\beta r\cos\theta =
-\beta z$ da un campo uniforme $\beta\,\hat{z}$. Con $\vec{B} = \mu\vec{H}$ se
obtiene

$$
\vec{B} = \frac{\mu}{4\pi}\left\{\frac{1}{r^3}\left[3(\vec{m}\cdot\hat{r})\hat{r}-\vec{m}\right]
\;{+}\;\frac{2(\mu_0-\mu)\,\vec{m}}{(2\mu_0+\mu)R^3}\right\}.
$$

**2.** Fuera de la esfera el campo es el de un dipolo de momento $\vec{m}\,'$:

$$
\vec{B} = \frac{\mu_0}{4\pi r^3}\,\frac{3\mu}{2\mu_0+\mu}
\left[3(\vec{m}\cdot\hat{r})\hat{r}-\vec{m}\right].
$$

Si $\mu = \mu_0$, ambos resultados se reducen al dipolo en el vacío.

{{< /details >}}

## Problema 4

Dentro de una tubería metálica cilíndrica de radio $a$ circula un fluido viscoso
con una cierta densidad de carga. En los puntos al interior de la tubería se ha
determinado que el campo magnético vale

$$
\vec{B} = \frac{\mu_0 J_0 r}{2}\left(1 - \frac{r^2}{2a^2}\right)\hat{\theta},
$$

donde $J_0$ es una constante y $r$ es la distancia al eje del cilindro.
Determine:

{{< svg src="../examen-parcial-2022-I/tuberia.typ" alt="Tubería cilíndrica de radio a con densidad de corriente J paralela a su eje." >}}

1. El vector densidad de corriente y la intensidad de corriente eléctrica dentro
   de la tubería.
2. El campo magnético fuera de la tubería.
3. El valor de la densidad superficial de corriente $\vec{K}$ que debe circular
   por el borde de la tubería para que el campo magnético en el exterior sea
   nulo (considere que $\vec{K}$ se distribuye uniformemente por la superficie).

Este problema se repite del
[examen parcial 2022-I](../examen-parcial-2022-i/#problema-3), donde está
resuelto.

## Problema 5

Una esfera maciza de radio $R$ está hecha de material magnético lineal de
permeabilidad $\mu$. La esfera se sumerge en una región donde inicialmente hay
aplicado un campo $\vec{B}_0$ uniforme.

1. Sabiendo que la magnetización que aparece en la esfera es uniforme, halle
   dicha magnetización $\vec{M}$, el momento dipolar $\vec{m}$ inducido en la
   esfera y el campo magnético $\vec{B}$ inducido en todo el espacio.
2. Determine las densidades de corriente $\vec{J}_M$ y $\vec{K}_M$ que aparecen
   en la esfera.

{{< details "Solución" >}}

**1.** Una esfera con magnetización uniforme $\vec{M}$ produce en su interior
los campos uniformes $\vec{B}_M = \frac23\mu_0\vec{M}$ y $\vec{H}_M =
-\frac13\vec{M}$. Los campos totales dentro son

$$
\vec{B} = \vec{B}_0 + \frac23\mu_0\vec{M},
\qquad
\vec{H} = \frac{\vec{B}_0}{\mu_0} - \frac13\vec{M}.
$$

El material es lineal, $\vec{B} = \mu\vec{H}$. Al despejar:

$$
\vec{M} = \frac{3(\mu-\mu_0)}{\mu_0(\mu+2\mu_0)}\,\vec{B}_0.
$$

El momento dipolar es la magnetización por el volumen:

$$
\vec{m} = \frac43\pi R^3\vec{M} = \frac{4\pi R^3(\mu-\mu_0)}{\mu_0(\mu+2\mu_0)}\,\vec{B}_0.
$$

El campo inducido es uniforme dentro y dipolar fuera:

$$
\vec{B}_\text{ind} = \begin{cases}
\dfrac{2(\mu-\mu_0)}{\mu+2\mu_0}\,\vec{B}_0 & r<R \\[2ex]
\dfrac{\mu_0}{4\pi r^3}\left[3(\vec{m}\cdot\hat{r})\hat{r}-\vec{m}\right] & r>R
\end{cases}
$$

El campo total se obtiene al sumar $\vec{B}_0$. Dentro de la esfera vale
$3\mu\vec{B}_0/(\mu+2\mu_0)$.

**2.** Como $\vec{M}$ es uniforme, $\vec{J}_M = \nabla\times\vec{M} = 0$. En la
superficie, con $\theta$ medido desde la dirección de $\vec{B}_0$,

$$
\vec{K}_M = \vec{M}\times\hat{r} = M\sin\theta\,\hat{\varphi}
= \frac{3(\mu-\mu_0)}{\mu_0(\mu+2\mu_0)}\,B_0\sin\theta\,\hat{\varphi}.
$$

{{< /details >}}

## Problema 6

En una pequeña región sin corriente eléctrica considere un campo magnético
estático no uniforme $\vec{B}(x,y)$ paralelo al plano $xy$, $B_z = 0$. La
componente $x$ del campo es dada por $B_x(x,y) = B_1\sin(ky)$, donde $k$ es una
constante positiva.

1. ¿$B_x(x,y)$ podría expresar un campo magnético si $B_1$ fuera independiente
   de la posición? Justifique su respuesta.
2. Obtenga la ecuación diferencial para $B_1(x)$.
3. Admita que $B_1 = B_1(x)$ y que tiene un valor máximo $B_M$ en $x=0$, o sea
   $B_1(0) = B_M$ y $\left(\dfrac{dB_1}{dx}\right)_{x=0} = 0$. Con esta
   información determine las componentes $B_x$ y $B_y$ del campo.
4. Obtenga el potencial vectorial $\vec{A}(x,y)$ asociado al campo.

{{< details "Solución" >}}

Sin corrientes y en el caso estático, $\nabla\cdot\vec{B}=0$ y
$\nabla\times\vec{B}=0$:

$$
\frac{\partial B_x}{\partial x} + \frac{\partial B_y}{\partial y} = 0,
\qquad
\frac{\partial B_y}{\partial x} = \frac{\partial B_x}{\partial y}.
$$

**1.** No. Si $B_1$ es constante, la segunda ecuación da $B_y = kB_1x\cos(ky) +
g(y)$. La primera exige entonces $-k^2B_1x\sin(ky) + g'(y) = 0$ para todo $x$,
lo que solo es posible si $B_1=0$.

**2.** Derivamos la primera ecuación respecto a $x$ y la segunda respecto a $y$.
Al eliminar $B_y$ queda $\nabla^2B_x = 0$. Con $B_x = B_1(x)\sin(ky)$:

$$
\frac{d^2B_1}{dx^2} = k^2B_1.
$$

**3.** La solución con $B_1(0)=B_M$ y $B_1'(0)=0$ es $B_1 = B_M\cosh(kx)$. De la
segunda ecuación, $\partial B_y/\partial x = kB_M\cosh(kx)\cos(ky)$. Se integra
en $x$, y la primera ecuación obliga a que lo que quede sea una constante, que
corresponde a un campo uniforme y se toma igual a cero:

$$
B_x = B_M\cosh(kx)\sin(ky),
\qquad
B_y = B_M\sinh(kx)\cos(ky).
$$

El enunciado llama máximo a $B_M$, pero $\cosh(kx)$ tiene su mínimo en $x=0$.
Las dos condiciones que da el enunciado se cumplen igual.

**4.** Buscamos $\vec{A} = A(x,y)\,\hat{z}$, con $B_x = \partial A/\partial y$ y
$B_y = -\partial A/\partial x$. Al integrar:

$$
\vec{A} = -\frac{B_M}{k}\cosh(kx)\cos(ky)\,\hat{z},
$$

salvo el gradiente de una función cualquiera.

{{< /details >}}
