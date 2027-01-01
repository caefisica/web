---
title: "Momento angular y simetría rotacional"
description:
  "El momento angular orbital como generador de rotaciones, las reglas de
  conmutación de los operadores vectoriales, la separación del problema de dos
  cuerpos, los armónicos esféricos y la suma de momentos angulares."
lead:
  "El momento angular orbital como generador de rotaciones, las reglas de
  conmutación de los operadores vectoriales, la separación del problema de dos
  cuerpos, los armónicos esféricos y la suma de momentos angulares."
date: 2026-12-31T12:00:00-05:00
draft: false
weight: 80
contributors: ["david-duran"]
types: ["física"]
---

Un potencial central no distingue direcciones. Esa simetría convierte al momento
angular en la herramienta que ordena los estados de los átomos, de los rotores y
de los sistemas de dos cuerpos: sus operadores generan las rotaciones, sus
autovalores clasifican la parte angular de las funciones de onda y sus reglas de
suma explican la estructura fina.

## Dos cuerpos y coordenadas relativas

Los grados de libertad de dos partículas distintas son independientes. Por eso
los operadores de una conmutan con los de la otra; en particular,

$$
[\hat p_{1i},\hat p_{2j}]=0,
\qquad
[\hat x_{1i},\hat p_{2j}]=0. \tag{1}
$$

No hay que demostrarlo perturbando una sola partícula: es parte de la
construcción del espacio de estados compuesto. Con masa total $M=m_1+m_2$ y masa
reducida $\mu=m_1m_2/M$, las coordenadas del centro de masa y relativas son

$$
\vec R=\frac{m_1\vec r_1+m_2\vec r_2}{M},
\qquad
\vec r=\vec r_1-\vec r_2, \tag{2}
$$

y los momentos conjugados correspondientes,

$$
\vec P=\vec p_1+\vec p_2,
\qquad
\vec p=\frac{m_2\vec p_1-m_1\vec p_2}{M}. \tag{3}
$$

La energía cinética se separa sin término cruzado:

$$
\frac{\hat p_1^2}{2m_1}+\frac{\hat p_2^2}{2m_2}
=\frac{\hat P^2}{2M}+\frac{\hat p^2}{2\mu}. \tag{4}
$$

Si la interacción depende solo de la separación, $V(\vec r_1,\vec r_2)=V(r)$, el
hamiltoniano es

$$
\hat H=\frac{\hat P^2}{2M}
+\left[\frac{\hat p^2}{2\mu}+V(\hat r)\right]. \tag{5}
$$

El centro de masa se mueve como una partícula libre de masa $M$; toda la física
de la ligadura queda en el problema relativo de una sola partícula de masa
$\mu$. El momento angular total también se separa,

$$
\hat{\vec L}_{\mathrm{tot}}=\vec R\times\vec P+\vec r\times\vec p, \tag{6}
$$

y la parte que decide la estructura interna es el momento angular relativo
$\hat{\vec L}=\hat{\vec r}\times\hat{\vec p}$.

## Las reglas de conmutación

En componentes cartesianas,

$$
\hat L_x=\hat y\hat p_z-\hat z\hat p_y,
\qquad
\hat L_y=\hat z\hat p_x-\hat x\hat p_z,
\qquad
\hat L_z=\hat x\hat p_y-\hat y\hat p_x. \tag{7}
$$

El conmutador canónico $[\hat x_i,\hat p_j]=i\hbar\delta_{ij}$ produce el
álgebra del momento angular:

$$
[\hat L_i,\hat L_j]=i\hbar\varepsilon_{ijk}\hat L_k,
\qquad
[\hat L^2,\hat L_i]=0. \tag{8}
$$

Las tres componentes no pueden medirse simultáneamente con certeza, pero $\hat
L^2$ y una componente —por convención $\hat L_z$— sí. Sus autoestados comunes se
escriben $|l,m\rangle$ y cumplen

$$
\hat L^2|l,m\rangle=\hbar^2l(l+1)|l,m\rangle,
\qquad
\hat L_z|l,m\rangle=\hbar m|l,m\rangle, \tag{9}
$$

con $m=-l,-l+1,\ldots,l$. El álgebra admite valores enteros y semienteros de
$l$; para momento angular orbital, la unicidad de la función de onda bajo
$\phi\to\phi+2\pi$ selecciona $l$ entero.

Los operadores de subida y bajada,

$$
\hat L_\pm=\hat L_x\pm i\hat L_y, \tag{10}
$$

cambian $m$ en una unidad sin cambiar $l$:

$$
\hat L_\pm|l,m\rangle
=\hbar\sqrt{l(l+1)-m(m\pm1)}\,|l,m\pm1\rangle. \tag{11}
$$

El estado con $m=l$ se anula con $\hat L_+$ y el estado con $m=-l$ con $\hat
L_-$. Esa cadena finita es la razón de la cuantización de $m$.

## Rotaciones y operadores vectoriales

El momento angular genera las rotaciones igual que el momento lineal genera las
traslaciones. Una rotación de ángulo $\theta$ alrededor de la dirección
$\hat{\vec n}$ es

$$
\hat R_{\vec n}(\theta)
=\exp\left(-\frac{i\theta}{\hbar}\hat{\vec L}\cdot\hat{\vec n}\right). \tag{12}
$$

Para una rotación alrededor de $z$, el desarrollo a primer orden es

$$
\hat R_z(\theta)\hat V\hat R_z^\dagger(\theta)
=\hat V-\frac{i\theta}{\hbar}[\hat L_z,\hat V]+O(\theta^2). \tag{13}
$$

Un operador vectorial $\hat{\vec V}$ es aquel cuyas componentes rotan como un
vector. Esa condición equivale a las reglas

$$
[\hat L_i,\hat V_j]=i\hbar\varepsilon_{ijk}\hat V_k. \tag{14}
$$

Alrededor de $z$ se leen componente a componente:

$$
[\hat L_z,\hat V_x]=i\hbar\hat V_y,
\qquad
[\hat L_z,\hat V_y]=-i\hbar\hat V_x,
\qquad
[\hat L_z,\hat V_z]=0. \tag{15}
$$

La posición, el momento lineal y el propio momento angular son operadores
vectoriales: cada uno cumple (14). En cambio, $\hat r^2$, $\hat p^2$, $\hat L^2$
y $\hat{\vec r}\cdot\hat{\vec p}$ son escalares bajo rotaciones y conmutan con
las tres componentes de $\hat{\vec L}$.

## Potenciales centrales

Para una sola partícula en un potencial central,

$$
\hat H=\frac{\hat p^2}{2m}+V(\hat r),
$$

los escalares $\hat p^2$ y $\hat r$ conmutan con $\hat{\vec L}$, de modo que

$$
[\hat H,\hat{\vec L}]=0. \tag{16}
$$

El momento angular se conserva y el hamiltoniano puede diagonalizarse junto con
$\hat L^2$ y $\hat L_z$. La relación operatoria

$$
\hat L^2
=(\hat{\vec r}\times\hat{\vec p})\cdot(\hat{\vec r}\times\hat{\vec p})
=\hat r^2\hat p^2-(\hat{\vec r}\cdot\hat{\vec p})^2
+i\hbar\,\hat{\vec r}\cdot\hat{\vec p} \tag{17}
$$

separa el momento cinético en sus partes radial y angular. En coordenadas
esféricas toma la forma más directa

$$
\hat p^2=-\hbar^2\left(\frac{\partial^2}{\partial r^2}
+\frac2r\frac{\partial}{\partial r}\right)+\frac{\hat L^2}{r^2}. \tag{18}
$$

Así, la ecuación de Schrödinger se separa como

$$
\psi(r,\theta,\phi)=R_{nl}(r)Y_l^m(\theta,\phi), \tag{19}
$$

y la ecuación radial contiene la barrera centrífuga:

$$
\left[-\frac{\hbar^2}{2m}\left(\frac{\mathrm d^2}{\mathrm dr^2}
+\frac2r\frac{\mathrm d}{\mathrm dr}\right)
+\frac{\hbar^2l(l+1)}{2mr^2}+V(r)\right]R(r)=ER(r). \tag{20}
$$

El número $l$ mide cuánta energía cinética está en el movimiento angular. A $l$
mayor, la barrera centrífuga aleja más la función de onda del origen.

Para el potencial coulombiano la ecuación radial produce además el número
cuántico principal $n$, con $l=0,1,\ldots,n-1$. La distribución radial no es
$|R_{nl}|^2$ sola: el volumen de una cáscara esférica aporta el factor $r^2$, de
modo que la probabilidad por unidad de radio es $r^2|R_{nl}|^2$.

{{< quantum-explorer mode="hydrogen" >}}

## Un ejemplo cilíndrico: el pozo circular

La misma separación aparece en geometría cilíndrica. Para una partícula de masa
$\mu$ en el pozo

$$
V(\rho)=\begin{cases}
0, & \rho<a,\\
\infty, & \rho>a,
\end{cases}
\qquad
\rho=\sqrt{x^2+y^2}, \tag{21}
$$

la simetría alrededor del eje $z$ conserva $\hat L_z$. Sus autofunciones
angulares son $e^{im\phi}$, con $m$ entero y $\hat L_z=m\hbar$. Como el
potencial no depende de $z$, fijar $p_z=0$ reduce el problema al plano
transversal. Su parte radial obedece

$$
\frac{\mathrm d^2R}{\mathrm d\rho^2}
+\frac1\rho\frac{\mathrm dR}{\mathrm d\rho}
+\left(k^2-\frac{m^2}{\rho^2}\right)R=0,
\qquad
E=\frac{\hbar^2k^2}{2\mu}. \tag{22}
$$

La solución regular en el eje es la función de Bessel $R(\rho)=J_{|m|}(k\rho)$;
la otra solución, $Y_{|m|}$, diverge en $\rho=0$ y no pertenece al espacio de
estados. La pared infinita exige $J_{|m|}(ka)=0$. Si $j_{|m|,n}$ es el cero
positivo $n$-ésimo de $J_{|m|}$, los niveles son

$$
E_{m,n}=\frac{\hbar^2j_{|m|,n}^2}{2\mu a^2}. \tag{23}
$$

Con $\varepsilon_a=\hbar^2/(2\mu a^2)$, los tres niveles más bajos sin momento
angular, $m=0$, son

$$
E_{0,1}=5{,}783\,\varepsilon_a,
\qquad
E_{0,2}=30{,}471\,\varepsilon_a,
\qquad
E_{0,3}=74{,}887\,\varepsilon_a, \tag{24}
$$

de los ceros $j_{0,1}=2{,}4048$, $j_{0,2}=5{,}5201$ y $j_{0,3}=8{,}6537$. Si se
exige $L_z\neq0$ sin fijar su valor, los tres niveles distintos más bajos son

$$
E_{\pm1,1}=14{,}682\,\varepsilon_a,
\qquad
E_{\pm2,1}=26{,}375\,\varepsilon_a,
\qquad
E_{\pm3,1}=40{,}706\,\varepsilon_a. \tag{25}
$$

Cada uno es doblemente degenerado: los sentidos opuestos de rotación, $+m$ y
$-m$, tienen la misma energía porque el pozo no rompe la simetría bajo
$\phi\to-\phi$.

## Armónicos esféricos

La parte angular de los autoestados comunes de $\hat L^2$ y $\hat L_z$ es un
armónico esférico:

$$
\langle\theta,\phi|l,m\rangle=Y_l^m(\theta,\phi). \tag{26}
$$

Los primeros son

$$
Y_0^0=\frac1{\sqrt{4\pi}},
\qquad
Y_1^0=\sqrt{\frac3{4\pi}}\cos\theta,
\qquad
Y_1^{\pm1}=\mp\sqrt{\frac3{8\pi}}\operatorname{sen}\theta\,e^{\pm i\phi}. \tag{27}
$$

Están normalizados sobre la esfera,

$$
\int_0^{2\pi}\mathrm d\phi\int_0^\pi\operatorname{sen}\theta\,\mathrm d\theta\,
[Y_{l'}^{m'}(\theta,\phi)]^*Y_l^m(\theta,\phi)
=\delta_{ll'}\delta_{mm'}, \tag{28}
$$

y forman una base completa de las funciones angulares. Una combinación angular
como $\operatorname{sen}\theta\operatorname{sen}\phi$ no es un autoestado de
$\hat L_z$, pero sí una superposición de $Y_1^{+1}$ y $Y_1^{-1}$; esa
descomposición es el primer paso de los problemas de evolución temporal de un
rotor.

Los armónicos tienen paridad definida:

$$
Y_l^m(\pi-\theta,\phi+\pi)=(-1)^lY_l^m(\theta,\phi). \tag{29}
$$

Por eso los orbitales $s$ y $d$ son pares mientras que los $p$ son impares. El
teorema de adición,

$$
P_l(\cos\gamma)=\frac{4\pi}{2l+1}
\sum_{m=-l}^l[Y_l^m(\theta_2,\phi_2)]^*Y_l^m(\theta_1,\phi_1), \tag{30}
$$

reexpresa el ángulo $\gamma$ entre dos direcciones en términos de los ángulos
esféricos de cada una. Para $l=1$ reproduce la identidad geométrica
$\cos\gamma=\hat{\vec r}_1\cdot\hat{\vec r}_2$.

{{< quantum-explorer mode="spherical" >}}

## El rotor rígido

Una molécula diatómica o un ion cuyas vibraciones están congeladas puede
describirse, a primera aproximación, como un rotor rígido:

$$
\hat H_{\mathrm{rot}}=\frac{\hat L^2}{2I}. \tag{31}
$$

Sus autofunciones son los armónicos esféricos y sus energías,

$$
E_l=\frac{\hbar^2l(l+1)}{2I}, \tag{32}
$$

tienen degeneración $2l+1$ porque no dependen de $m$. Un campo magnético o
cualquier interacción axial añade un término $\omega_0\hat L_z$, separa los
niveles $m$ y hace que cada componente evolucione con su propia fase. En la
función angular, esa diferencia de fases aparece como una rotación del patrón de
probabilidad.

## Suma de momentos angulares

Un electrón atómico tiene momento angular orbital $\vec L$ y espín $\vec S$.
Como actúan en espacios independientes, sus componentes conmutan entre sí, pero
el observado en la estructura fina es el momento angular total

$$
\hat{\vec J}=\hat{\vec L}+\hat{\vec S}. \tag{33}
$$

Las componentes de $\hat{\vec J}$ cumplen la misma álgebra (8). Para espín
$s=1/2$ y $l>0$, los valores posibles son

$$
j=l+\frac12
\qquad\text{o}\qquad
j=l-\frac12, \tag{34}
$$

cada uno con $2j+1$ proyecciones $m_j$. La identidad

$$
\hat{\vec L}\cdot\hat{\vec S}
=\frac12\left(\hat J^2-\hat L^2-\hat S^2\right) \tag{35}
$$

diagonaliza la interacción espín-órbita en la base acoplada $|l,s;j,m_j\rangle$.
Sus valores para un electrón son

$$
\langle\hat{\vec L}\cdot\hat{\vec S}\rangle=
\begin{cases}
\dfrac{\hbar^2l}{2}, & j=l+\dfrac12,\\[8pt]
-\dfrac{\hbar^2(l+1)}{2}, & j=l-\dfrac12.
\end{cases} \tag{36}
$$

El signo cambia porque en el estado $j=l+1/2$ los momentos están en promedio
paralelos y en $j=l-1/2$ antiparalelos. Esa diferencia es el desdoblamiento de
la estructura fina.

## Problemas de práctica

- [Examen parcial
  2023-II]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2023-II" >}}),
  problema 1: la identidad entre $\hat L^2$, $\hat r^2\hat p^2$ y $\hat{\vec
  r}\cdot\hat{\vec p}$.
- [Examen parcial
  2023-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2023-I" >}}),
  problema 1: construcción de $Y_3^{+3}$ con el operador de subida.
- [Examen parcial
  2022-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2022-I" >}}),
  problemas 1 y 2: un armónico esférico del rotor y $\hat L_z$ en operadores de
  creación y aniquilación.
- [Examen parcial
  2018-II]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2018-II" >}}),
  problema 1: evolución de una superposición $|1,+1\rangle$ y $|1,-1\rangle$ en
  un campo magnético.
- [Examen parcial
  2016-II]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2016-II" >}}),
  problemas 1 y 2: valores esperados de $\hat L^2$ y $\hat L_z$, y precesión de
  un rotor.
- [Examen parcial
  2018-I]({{< relref "/unmsm/pregrado/plan-2018/CFO703/examen-parcial-2018-I" >}}),
  problema 1: el teorema de adición de armónicos esféricos para $l=1$.
