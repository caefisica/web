---
title: "Electromagnetismo I: práctica calificada 1, 2018-II"
layout: "exam"
exam: "Práctica calificada 1"
semester: "2018-II"
author: "fulgencio-villegas-silva"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Demostrar que una función vectorial $\vec F$ puede construirse a partir de su
divergencia $g(\vec r)=\nabla\cdot\vec F$ y su rotacional $\vec G(\vec
r)=\nabla\times\vec F$, de acuerdo con la expresión $\vec
F=-\nabla\varphi+\nabla\times\vec A$, siendo $\varphi$ y $\vec A$ los
denominados potencial escalar y vectorial, respectivamente, definidos de la
forma:

$$
\varphi(\vec r)=\frac{1}{4\pi\varepsilon_0}\int_{v'}\frac{g(\vec r')}{|\vec r-\vec r'|}\,dv',\qquad \vec A(\vec r)=\frac{1}{4\pi\varepsilon_0}\int_{v'}\frac{\vec G(\vec r')}{|\vec r-\vec r'|}\,dv'
$$

**Nota:** con $g$ y $\vec G$ definidos como la divergencia y el rotacional de
$\vec F$, el factor correcto delante de las integrales es $1/4\pi$. El factor
$1/4\pi\varepsilon_0$ corresponde a usar la densidad de carga en lugar de $g$.

{{< details "Solución" >}}

Se supone que $\vec F$ está definida en todo el espacio y se anula en el
infinito más rápido que $1/r$, con $g$ y $\vec G$ que se anulan más rápido que
$1/r^2$. Sea $\mathcal R=|\vec r-\vec r'|$. El punto de partida es la identidad

$$
\nabla^2\frac{1}{\mathcal R}=-4\pi\,\delta(\vec r-\vec r').
$$

Con ella, y como $\nabla$ no actúa sobre $\vec r'$,

$$
\vec F(\vec r)=\int\vec F(\vec r')\,\delta(\vec r-\vec r')\,dv'=-\nabla^2\vec W,\qquad \vec W=\frac{1}{4\pi}\int\frac{\vec F(\vec r')}{\mathcal R}\,dv'.
$$

La identidad $\nabla^2\vec W=\nabla(\nabla\cdot\vec
W)-\nabla\times(\nabla\times\vec W)$ da

$$
\vec F=-\nabla(\nabla\cdot\vec W)+\nabla\times(\nabla\times\vec W).
$$

Basta entonces con tomar $\varphi=\nabla\cdot\vec W$ y $\vec A=\nabla\times\vec
W$, y calcularlos.

**Potencial escalar.** Se usa $\nabla(1/\mathcal R)=-\nabla'(1/\mathcal R)$ y se
integra por partes:

$$
\varphi=-\frac{1}{4\pi}\int\vec F(\vec r')\cdot\nabla'\frac{1}{\mathcal R}\,dv'=\frac{1}{4\pi}\int\frac{\nabla'\cdot\vec F(\vec r')}{\mathcal R}\,dv'-\frac{1}{4\pi}\oint\frac{\vec F(\vec r')\cdot d\vec S'}{\mathcal R}.
$$

**Potencial vectorial.** Del mismo modo,

$$
\vec A=-\frac{1}{4\pi}\int\nabla'\frac{1}{\mathcal R}\times\vec F(\vec r')\,dv'=\frac{1}{4\pi}\int\frac{\nabla'\times\vec F(\vec r')}{\mathcal R}\,dv'-\frac{1}{4\pi}\oint\frac{d\vec S'\times\vec F(\vec r')}{\mathcal R}.
$$

Las integrales de superficie se hacen en una esfera de radio $r'\to\infty$. Su
área crece como $r'^2$ y el integrando disminuye más rápido que $1/r'^2$, así
que se anulan. Queda

$$
\varphi=\frac{1}{4\pi}\int\frac{g(\vec r')}{\mathcal R}\,dv',\qquad \vec A=\frac{1}{4\pi}\int\frac{\vec G(\vec r')}{\mathcal R}\,dv',
$$

con $\vec F=-\nabla\varphi+\nabla\times\vec A$. Este es el teorema de Helmholtz.
En electrostática $g=\rho/\varepsilon_0$ y $\vec G=0$, y se recupera el
potencial de Coulomb.

{{< /details >}}

## Problema 2

Calcular la intensidad de campo eléctrico $\vec E$ a una distancia $R$ del eje
de una barra cargada con densidad lineal de carga en función de la distancia
$\lambda=cx^2+d|x|$; $c$ y $d$ son constantes.

{{< img src="barra.png" alt="Barra sobre el eje x, desde una distancia a a la izquierda del origen hasta una distancia b a la derecha. El punto donde se pide el campo está en (0, R), sobre el eje y" >}}

{{< details "Solución" >}}

Un elemento de carga $\lambda\,dx$ en $(x,0)$ produce en $(0,R)$ un campo
dirigido a lo largo de $(-x,R)$. Con $k=1/4\pi\varepsilon_0$,

$$
E_x=-k\int_{-a}^{b}\frac{\lambda(x)\,x\,dx}{(x^2+R^2)^{3/2}},\qquad E_y=kR\int_{-a}^{b}\frac{\lambda(x)\,dx}{(x^2+R^2)^{3/2}}.
$$

Se necesitan tres integrales:

$$
\int_0^L\frac{x\,dx}{(x^2+R^2)^{3/2}}=\frac1R-\frac{1}{\sqrt{L^2+R^2}},
$$

$$
\int_0^L\frac{x^2\,dx}{(x^2+R^2)^{3/2}}=\operatorname{arcsenh}\frac LR-\frac{L}{\sqrt{L^2+R^2}}\equiv f(L),
$$

$$
\int\frac{x^3\,dx}{(x^2+R^2)^{3/2}}=\sqrt{x^2+R^2}+\frac{R^2}{\sqrt{x^2+R^2}}.
$$

Sean $\rho_a=\sqrt{a^2+R^2}$ y $\rho_b=\sqrt{b^2+R^2}$, las distancias del punto
a los extremos de la barra.

**Componente perpendicular.** El integrando es par, así que los dos lados se
suman:

$$
E_y=\frac{R}{4\pi\varepsilon_0}\left\{c\,\big[f(a)+f(b)\big]+d\left[\frac2R-\frac{1}{\rho_a}-\frac{1}{\rho_b}\right]\right\}.
$$

**Componente paralela.** El integrando es impar, así que los dos lados se
restan:

$$
E_x=-\frac{1}{4\pi\varepsilon_0}\left\{c\left[\rho_b-\rho_a+\frac{R^2}{\rho_b}-\frac{R^2}{\rho_a}\right]+d\,\big[f(b)-f(a)\big]\right\}.
$$

El campo es $\vec E=E_x\,\hat x+E_y\,\hat y$. Si $a=b$, la componente paralela
se anula por simetría.

{{< /details >}}

## Problema 3

Un cascarón cilíndrico infinito de radio $a$ es dividido longitudinalmente en
cuartos de cilindro que se fijan a potenciales $V$, $0$, $-V$, $0$
respectivamente. Calcule la distribución de potencial dentro y fuera del
cilindro.

{{< img src="cuadrantes.png" alt="Sección del cilindro dividida por los ejes x e y. El primer cuadrante está a potencial V, el segundo a 0, el tercero a -V y el cuarto a 0" >}}

{{< details "Solución" >}}

El potencial no depende de $z$. Las soluciones de la ecuación de Laplace que son
finitas en el origen, o en el infinito, son

$$
\Phi_{\text{dentro}}=\sum_n\left(\frac ra\right)^{n}(a_n\cos n\phi+b_n\operatorname{sen}n\phi),
$$

$$
\Phi_{\text{fuera}}=\sum_n\left(\frac ar\right)^{n}(a_n\cos n\phi+b_n\operatorname{sen}n\phi).
$$

Los coeficientes son los mismos porque ambas valen lo mismo en $r=a$. El término
constante es cero, porque el promedio del potencial en la superficie es cero.
Los demás son

$$
a_n=\frac V\pi\left[\int_0^{\pi/2}\cos n\phi\,d\phi-\int_{\pi}^{3\pi/2}\cos n\phi\,d\phi\right],
$$

$$
b_n=\frac V\pi\left[\int_0^{\pi/2}\operatorname{sen}n\phi\,d\phi-\int_{\pi}^{3\pi/2}\operatorname{sen}n\phi\,d\phi\right].
$$

Al sumar $\pi$ al ángulo, el potencial de la superficie cambia de signo. Por eso
solo quedan los $n$ impares, y para ellos

$$
a_n=\frac{2V}{n\pi}\operatorname{sen}\frac{n\pi}{2}=\frac{2V}{n\pi}(-1)^{(n-1)/2},\qquad b_n=\frac{2V}{n\pi}.
$$

Dentro del cilindro,

$$
\Phi=\frac{2V}{\pi}\sum_{n\text{ impar}}\frac1n\left(\frac ra\right)^n\left[(-1)^{(n-1)/2}\cos n\phi+\operatorname{sen}n\phi\right].
$$

Fuera se cambia $(r/a)^n$ por $(a/r)^n$.

**Forma cerrada.** Las dos series son conocidas. Para $s\lt1$,

$$
\sum_{n\text{ impar}}\frac{s^n}{n}\operatorname{sen}n\phi=\frac12\arctan\frac{2s\operatorname{sen}\phi}{1-s^2},
$$

y la de los cosenos es igual con $\cos\phi$ en lugar de
$\operatorname{sen}\phi$. Con $x=r\cos\phi$, $y=r\operatorname{sen}\phi$,

$$
\Phi(x,y)=\frac V\pi\left[\arctan\frac{2ax}{|a^2-r^2|}+\arctan\frac{2ay}{|a^2-r^2|}\right],
$$

que vale dentro y fuera. **Comprobación:** cuando $r\to a$ cada arcotangente
tiende a $\pm\pi/2$, según el signo de $x$ o de $y$. La suma da $V$ en el primer
cuadrante, $0$ en el segundo y el cuarto, y $-V$ en el tercero.

{{< /details >}}

## Problema 4

El campo electrostático promedio en la atmósfera terrestre, según se ha
encontrado experimentalmente, está dado por $\vec
E=-E_0\left(A\,e^{-az}+B\,e^{-bz}\right)\hat k$, siendo todas las constantes
empíricas y $z$ la altura sobre el plano local. Halle la densidad de carga
promedio en la atmósfera como función de la altura.

{{< details "Solución" >}}

El campo solo tiene componente $z$ y solo depende de $z$. La ley de Gauss en
forma diferencial da

$$
\rho(z)=\varepsilon_0\nabla\cdot\vec E=\varepsilon_0\frac{dE_z}{dz}=\varepsilon_0E_0\left(aA\,e^{-az}+bB\,e^{-bz}\right).
$$

Si las constantes son positivas, la carga de la atmósfera es positiva y
disminuye con la altura. Por unidad de área, la carga total del aire es

$$
\int_0^\infty\rho\,dz=\varepsilon_0E_0(A+B).
$$

Es igual y opuesta a la carga del suelo,
$\sigma=\varepsilon_0E_z(0)=-\varepsilon_0E_0(A+B)$. Las líneas de campo
empiezan en el aire y terminan en el suelo.

{{< /details >}}

## Problema 5

Una superficie esférica de radio $a$ tiene una carga uniformemente distribuida
sobre su superficie con densidad $Q/(4\pi a^2)$, excepto en un casquete o tapa
esférica en su polo norte, definido por $\theta=\alpha$.

- a) Determine el potencial dentro de la superficie esférica.
- b) Halle el potencial fuera de la esfera.
- c) Halle la magnitud y dirección de la intensidad de campo eléctrico en el
  origen.

{{< img src="casquete.png" alt="Esfera de radio a con un casquete en el polo norte, sobre el eje z. Las rectas del centro al borde del casquete forman un ángulo alfa a cada lado del eje" >}}

{{< details "Solución" >}}

Hay simetría azimutal. Dentro y fuera el potencial es una serie de polinomios de
Legendre, continua en $r=a$:

$$
\Phi_{\text{dentro}}=\sum_l A_l\frac{r^l}{a^{l}}P_l(\cos\theta),\qquad \Phi_{\text{fuera}}=\sum_l A_l\frac{a^{l+1}}{r^{l+1}}P_l(\cos\theta).
$$

El salto del campo normal en $r=a$ es $\sigma/\varepsilon_0$:

$$
\sum_l\frac{2l+1}{a}A_lP_l(\cos\theta)=\frac{\sigma(\theta)}{\varepsilon_0},\qquad \sigma=\begin{cases}0, & \theta\lt\alpha\\[2ex] Q/(4\pi a^2), & \theta\gt\alpha\end{cases}
$$

Se multiplica por $P_l$ y se integra en $u=\cos\theta$, entre $-1$ y
$\cos\alpha$:

$$
\frac{2l+1}{a}A_l\,\frac{2}{2l+1}=\frac{Q}{4\pi\varepsilon_0a^2}\int_{-1}^{\cos\alpha}P_l(u)\,du.
$$

La identidad $(2l+1)P_l=\dfrac{d}{du}\left(P_{l+1}-P_{l-1}\right)$ da la
integral. En $u=-1$ los dos términos se cancelan, así que

$$
A_l=\frac{Q}{8\pi\varepsilon_0a}\,\frac{P_{l+1}(\cos\alpha)-P_{l-1}(\cos\alpha)}{2l+1}.
$$

Para $l=0$ se toma $P_{-1}=-1$, y resulta
$A_0=Q(1+\cos\alpha)/(8\pi\varepsilon_0a)$.

**a)** Para $r\lt a$,

$$
\Phi=\frac{Q}{8\pi\varepsilon_0}\sum_{l=0}^{\infty}\frac{P_{l+1}(\cos\alpha)-P_{l-1}(\cos\alpha)}{2l+1}\,\frac{r^l}{a^{l+1}}P_l(\cos\theta).
$$

**b)** Para $r\gt a$,

$$
\Phi=\frac{Q}{8\pi\varepsilon_0}\sum_{l=0}^{\infty}\frac{P_{l+1}(\cos\alpha)-P_{l-1}(\cos\alpha)}{2l+1}\,\frac{a^l}{r^{l+1}}P_l(\cos\theta).
$$

El término $l=0$ es el de una carga puntual $Q(1+\cos\alpha)/2$, que es la carga
que queda en la esfera.

**c)** En el origen solo contribuye el término $l=1$, que es lineal en
$z=r\cos\theta$. Con $P_2(\cos\alpha)-1=-\tfrac32\operatorname{sen}^2\alpha$,

$$
\Phi_1=-\frac{Q\operatorname{sen}^2\alpha}{16\pi\varepsilon_0a^2}\,z\quad\Rightarrow\quad \vec E(0)=\frac{Q\operatorname{sen}^2\alpha}{16\pi\varepsilon_0a^2}\,\hat z.
$$

Si $Q\gt0$, el campo apunta hacia el casquete sin carga. Se anula para
$\alpha=0$ (esfera completa) y para $\alpha=\pi$ (esfera sin carga).

{{< /details >}}
