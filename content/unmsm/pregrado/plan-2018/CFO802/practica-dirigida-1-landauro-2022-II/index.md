---
title: "Física del Estado Sólido I: práctica dirigida 1, 2022-II (Landauro)"
layout: "exam"
exam: "Práctica dirigida 1 (Landauro)"
semester: "2022-II"
author: "carlos-vladimir-landauro-saenz"
original: "https://drive.google.com/file/d/1h0REPNN-8nkKK-Fk1VTec4NdkPmzdROq/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

_Modelo unidimensional de un átomo._ Dado el potencial $V(x) = -U_0\,\delta(x)$,
donde $U_0\gt 0$, determine la energía del estado ligado ($E\lt 0$) y su
correspondiente función de onda.

{{< details "Solución" >}}

Fuera del origen el potencial es cero. Con $E\lt 0$ definimos $\kappa =
\sqrt{-2mE}/\hbar$. La solución que se anula en el infinito y es continua en
$x = 0$ es

$$
\psi(x) = A\,e^{-\kappa|x|}.
$$

Integramos la ecuación de Schrödinger entre $-\epsilon$ y $\epsilon$, con
$\epsilon\to0$:

$$
-\frac{\hbar^2}{2m}\big[\psi'(0^+)-\psi'(0^-)\big]-U_0\,\psi(0) = 0.
$$

El salto de la derivada es $-2\kappa A$, así que

$$
\kappa = \frac{mU_0}{\hbar^2}, \qquad E = -\frac{\hbar^2\kappa^2}{2m} = -\frac{mU_0^2}{2\hbar^2}.
$$

La normalización da $A = \sqrt{\kappa}$:

$$
\psi(x) = \frac{\sqrt{mU_0}}{\hbar}\,e^{-mU_0|x|/\hbar^2}.
$$

Hay un solo estado ligado.

{{< /details >}}

## Problema 2

_Modelo de una partícula confinada._ Sea el potencial unidimensional $V(x)$ que
es cero en la región $x\in[0,L]$ e infinito fuera de dicha región. Determine las
energías ($E\gt 0$) y las correspondientes funciones de onda de una partícula
sometida a dicho potencial.

{{< details "Solución" >}}

Dentro de la región, $\psi'' = -k^2\psi$ con $k = \sqrt{2mE}/\hbar$. La solución
es $\psi = A\operatorname{sen}kx+B\cos kx$.

Fuera de la región la función es cero, y por continuidad $\psi(0) = \psi(L) =
0$. La primera condición da $B = 0$. La segunda da $kL = n\pi$. Entonces

$$
E_n = \frac{\hbar^2\pi^2n^2}{2mL^2}, \qquad \psi_n(x) = \sqrt{\frac{2}{L}}\operatorname{sen}\frac{n\pi x}{L}, \qquad n = 1,2,3,\ldots
$$

La constante sale de $\int_0^L|\psi_n|^2dx = 1$.

{{< /details >}}

## Problema 3

_El átomo de hidrógeno._

- (a) ¿Cuántos estados cuánticos posibles corresponden al número cuántico
  principal $n = 3$? Explique su respuesta.
- (b) ¿Cuáles son las energías correspondientes a estos estados?

{{< details "Solución" >}}

**(a)** Para $n = 3$, el número $l$ puede ser 0, 1 o 2. Para cada $l$ hay $2l+1$
valores de $m$:

$$
1+3+5 = 9 = n^2.
$$

Cada uno admite dos valores del espín, de modo que hay $2n^2 = 18$ estados.

**(b)** Sin correcciones relativistas, la energía depende solo de $n$. Los 18
estados tienen la misma:

$$
E_3 = -\frac{13{,}6\ \text{eV}}{3^2} = -1{,}51\ \text{eV}.
$$

{{< /details >}}

## Problema 4

_Molécula diatómica homonuclear._ Sea la molécula diatómica homonuclear
caracterizada por el hamiltoniano $H$ tal que su representación en la base
ortonormal $\{|1\rangle,|2\rangle\}$ está dada por $\langle1|H|1\rangle =
\langle2|H|2\rangle = E_0 = 0$ y $\langle1|H|2\rangle = \langle2|H|1\rangle =
-|\beta|$. Determine (a) las energías permitidas para el electrón y (b) sus
correspondientes vectores propios.

{{< details "Solución" >}}

**(a)** El determinante secular es

$$
\begin{vmatrix}-E & -|\beta|\\ -|\beta| & -E\end{vmatrix} = E^2-|\beta|^2 = 0,
$$

y las energías son $E_b = -|\beta|$ y $E_a = +|\beta|$.

**(b)** De $-E\,c_1-|\beta|\,c_2 = 0$ sale $c_2 = c_1$ para $E_b$ y $c_2 = -c_1$
para $E_a$. Normalizados,

$$
|\Psi_b\rangle = \frac{|1\rangle+|2\rangle}{\sqrt{2}}, \qquad |\Psi_a\rangle = \frac{|1\rangle-|2\rangle}{\sqrt{2}}.
$$

El estado de menor energía es el enlazante (_bonding_) y el otro es el
antienlazante (_anti-bonding_).

{{< /details >}}

## Problema 5

_Molécula diatómica homonuclear._ Encuentre una expresión para el parámetro de
_hopping_, $\beta = \langle1|V_{12}|2\rangle$, empleando los orbitales atómicos
del estado fundamental (1s) del átomo de hidrógeno. Simplifique su respuesta.

(Sugerencia: recuerde cómo se describen los orbitales del átomo de hidrógeno
para cada conjunto de números cuánticos $(n,m,l)$).

{{< details "Solución" >}}

Tomamos $V_{12}$ como la atracción de uno de los núcleos sobre el electrón, en
unidades gaussianas: $V_{12} = -e^2/r_2$, donde $r_i = |\vec{r}-\vec{R}_i|$. Por
simetría, con el otro núcleo sale lo mismo.

Los orbitales son $\psi_{1s}(r) = e^{-r/a_B}/\sqrt{\pi a_B^3}$. Entonces

$$
\beta = -\frac{e^2}{\pi a_B^3}\int\frac{e^{-(r_1+r_2)/a_B}}{r_2}\,d^3r.
$$

Usamos coordenadas elípticas con focos en los núcleos, separados una distancia
$d$:

$$
\xi = \frac{r_1+r_2}{d}, \qquad \eta = \frac{r_1-r_2}{d}, \qquad d^3r = \frac{d^3}{8}(\xi^2-\eta^2)\,d\xi\,d\eta\,d\varphi,
$$

con $1\le\xi\lt\infty$, $-1\le\eta\le1$ y $0\le\varphi\lt2\pi$. Como $r_2 =
\frac{d}{2}(\xi-\eta)$, el denominador se cancela con un factor de
$\xi^2-\eta^2$. Con $\bar{d} = d/a_B$,

$$
\beta = -\frac{e^2d^2}{2a_B^3}\int_1^\infty e^{-\bar{d}\xi}\,d\xi\int_{-1}^1(\xi+\eta)\,d\eta = -\frac{e^2d^2}{a_B^3}\int_1^\infty\xi\,e^{-\bar{d}\xi}\,d\xi.
$$

La última integral vale $e^{-\bar{d}}(1/\bar{d}+1/\bar{d}^2)$. El resultado es

$$
\beta = -\frac{e^2}{a_B}\left(1+\frac{d}{a_B}\right)e^{-d/a_B}.
$$

Es negativo y disminuye de forma exponencial con la distancia entre los átomos.

{{< /details >}}

## Problema 6

_Molécula de hidrógeno._ Verifique que los orbitales moleculares para la
molécula de hidrógeno

$$
\Psi_b(\vec{r}) = c_b\big[\psi_{1s}(\vec{r}-\vec{R}_1)+\psi_{1s}(\vec{r}-\vec{R}_2)\big]
$$

$$
\Psi_a(\vec{r}) = c_a\big[\psi_{1s}(\vec{r}-\vec{R}_1)-\psi_{1s}(\vec{r}-\vec{R}_2)\big]
$$

están normalizados con la constante de normalización dada por

$$
c_{b,a} = \Big\{2\big[1\pm(1+d/a_B)\,e^{-d/a_B}\big]\Big\}^{-1/2}
$$

con $d = |\vec{R}_2-\vec{R}_1|$ como la separación entre los dos núcleos
localizados en los puntos $\vec{R}_1$ y $\vec{R}_2$, respectivamente.

(Sugerencia: recuerde cómo se describen los orbitales del átomo de hidrógeno
para cada conjunto de números cuánticos $(n,m,l)$).

{{< details "Solución" >}}

Cada orbital 1s está normalizado y es real. Entonces

$$
\int|\Psi_{b,a}|^2d^3r = |c_{b,a}|^2(2\pm2S) = 1 \quad\Rightarrow\quad c_{b,a} = \big\{2[1\pm S]\big\}^{-1/2},
$$

donde $S$ es la integral de solapamiento. La calculamos en las coordenadas
elípticas del [problema 5](#problema-5), con $\bar{d} = d/a_B$:

$$
S = \frac{1}{\pi a_B^3}\int e^{-(r_1+r_2)/a_B}\,d^3r = \frac{\bar{d}^3}{4}\int_1^\infty e^{-\bar{d}\xi}\,d\xi\int_{-1}^1(\xi^2-\eta^2)\,d\eta = \frac{\bar{d}^3}{2}\int_1^\infty\left(\xi^2-\frac{1}{3}\right)e^{-\bar{d}\xi}\,d\xi.
$$

Con $\int_1^\infty\xi^2e^{-\bar{d}\xi}d\xi =
e^{-\bar{d}}\left(\frac{1}{\bar{d}}+\frac{2}{\bar{d}^2}+\frac{2}{\bar{d}^3}\right)$
resulta

$$
S = \left(1+\bar{d}+\frac{\bar{d}^2}{3}\right)e^{-\bar{d}}.
$$

**Nota:** a la constante del enunciado le falta el término $\bar{d}^2/3$. La
constante correcta es

$$
c_{b,a} = \left\{2\left[1\pm\left(1+\frac{d}{a_B}+\frac{d^2}{3a_B^2}\right)e^{-d/a_B}\right]\right\}^{-1/2}.
$$

La expresión impresa solo es una buena aproximación si $d\ll a_B$. En la
molécula de hidrógeno $d\approx1{,}4\,a_B$: el solapamiento exacto es $0{,}753$
y la expresión impresa da $0{,}592$.

{{< /details >}}

## Problema 7

_Carga de enlace._ Conociendo del problema anterior los orbitales moleculares
$\Psi_b(\vec{r})$ para una molécula de hidrógeno con dos electrones, encuentre
una expresión para la distribución de carga de enlace
$\rho_{\text{bond}}(\vec{r})$. Simplifique su respuesta.

{{< details "Solución" >}}

Los dos electrones ocupan $\Psi_b$ con espines opuestos. La densidad electrónica
de la molécula es $\rho(\vec{r}) = 2|\Psi_b(\vec{r})|^2$. Con $\psi_i =
\psi_{1s}(\vec{r}-\vec{R}_i)$ y el solapamiento $S$ del
[problema 6](#problema-6),

$$
\rho(\vec{r}) = \frac{\psi_1^2+\psi_2^2+2\psi_1\psi_2}{1+S}.
$$

La carga de enlace es lo que cambia respecto de dos átomos separados, cuya
densidad es $\psi_1^2+\psi_2^2$:

$$
\rho_{\text{bond}}(\vec{r}) = 2|\Psi_b|^2-(\psi_1^2+\psi_2^2) = \frac{2\psi_1\psi_2-S\,(\psi_1^2+\psi_2^2)}{1+S}.
$$

Con los orbitales 1s y $r_i = |\vec{r}-\vec{R}_i|$,

$$
\rho_{\text{bond}}(\vec{r}) = \frac{2e^{-(r_1+r_2)/a_B}-S\left(e^{-2r_1/a_B}+e^{-2r_2/a_B}\right)}{\pi a_B^3\,(1+S)}.
$$

Para obtener la carga eléctrica se multiplica por $-e$. La integral de
$\rho_{\text{bond}}$ en todo el espacio es cero: el enlace solo redistribuye la
carga. Es positiva entre los núcleos, donde $r_1\approx r_2$, y negativa detrás
de ellos.

{{< /details >}}

## Problema 8

_Molécula de hidrógeno con sobrelapamiento._ Considere el estado fundamental de
la molécula de $\text{H}_2$. Sean $|1\rangle$ y $|2\rangle$ estados atómicos 1s
de los átomos de hidrógeno y asuma que ellos forman una base en la cual se puede
expresar el estado $|\Psi\rangle$ de la molécula; es decir,

$$
|\Psi\rangle = c_1|1\rangle+c_2|2\rangle.
$$

Considere que $\langle1|1\rangle = \langle2|2\rangle = 1$, $\langle1|2\rangle =
\langle2|1\rangle = S$. Además, $\langle1|H|1\rangle = \langle2|H|2\rangle =
E_0$, $\langle1|H|2\rangle = \langle2|H|1\rangle = \beta$.

Determine las energías de los estados _bonding_ y _anti-bonding_ y los
correspondientes estados normalizados. Compare sus resultados para el caso $S =
0$.

{{< details "Solución" >}}

Proyectamos $H|\Psi\rangle = E|\Psi\rangle$ sobre $\langle1|$ y $\langle2|$:

$$
\begin{pmatrix}E_0-E & \beta-ES\\ \beta-ES & E_0-E\end{pmatrix}\begin{pmatrix}c_1\\ c_2\end{pmatrix} = 0.
$$

El determinante se anula si $E_0-E = \pm(\beta-ES)$. Con $\beta\lt0$, las
energías son

$$
E_b = \frac{E_0+\beta}{1+S}, \qquad E_a = \frac{E_0-\beta}{1-S}.
$$

A $E_b$ le corresponde $c_1 = c_2$ y a $E_a$, $c_1 = -c_2$. La norma de
$|1\rangle\pm|2\rangle$ es $\sqrt{2(1\pm S)}$:

$$
|\Psi_b\rangle = \frac{|1\rangle+|2\rangle}{\sqrt{2(1+S)}}, \qquad |\Psi_a\rangle = \frac{|1\rangle-|2\rangle}{\sqrt{2(1-S)}}.
$$

**Comparación.** Con $S = 0$ se recupera $E = E_0\pm\beta$, con los niveles a la
misma distancia de $E_0$. Con $S\neq0$,

$$
E_b-E_0 = \frac{\beta-SE_0}{1+S}, \qquad E_a-E_0 = -\frac{\beta-SE_0}{1-S}.
$$

Si $0\lt S\lt1$, el nivel antienlazante sube más de lo que baja el enlazante.
Por eso una molécula con los dos niveles llenos, como $\text{He}_2$, no es
estable.

{{< /details >}}

## Problema 9

_Molécula diatómica heteronuclear._ Sea la molécula diatómica heteronuclear
caracterizada por el hamiltoniano $H$ tal que su representación en la base
ortonormal $\{|A\rangle,|B\rangle\}$ está dada por $\langle A|H|A\rangle = E_A$,
$\langle B|H|B\rangle = E_B$ y $\langle A|H|B\rangle = \langle B|H|A\rangle =
-|\beta|$. Demuestre que las energías _anti-bonding_ ($\varepsilon_a$) y
_bonding_ ($\varepsilon_b$) están dadas por

$$
\varepsilon_{a,b} = \epsilon\pm|\beta|\,(1+x)^{1/2}
$$

donde $\epsilon = (E_A+E_B)/2$ y $x = \Delta/|\beta|$, con $\Delta =
(E_A-E_B)/2\gt 0$.

{{< details "Solución" >}}

**Nota:** en la fórmula del enunciado falta un cuadrado. Debe decir
$(1+x^2)^{1/2}$, como muestra el cálculo.

Escribimos $E_A = \epsilon+\Delta$ y $E_B = \epsilon-\Delta$. El determinante
secular es

$$
\begin{vmatrix}\epsilon+\Delta-\varepsilon & -|\beta|\\ -|\beta| & \epsilon-\Delta-\varepsilon\end{vmatrix} = (\epsilon-\varepsilon)^2-\Delta^2-|\beta|^2 = 0.
$$

Entonces

$$
\varepsilon_{a,b} = \epsilon\pm\sqrt{\Delta^2+|\beta|^2} = \epsilon\pm|\beta|\,(1+x^2)^{1/2}.
$$

Con $x = 0$ se recupera la molécula homonuclear, $\varepsilon =
\epsilon\pm|\beta|$.

{{< /details >}}

## Problema 10

_Covalencia y polaridad._ Determine la diferencia de energías entre los estados
_anti-bonding_ y _bonding_ de una molécula diatómica heteronuclear cuya
covalencia de enlace es igual a su polaridad de enlace. Compare este resultado
con el caso de la molécula homonuclear.

{{< details "Solución" >}}

Con la notación del [problema 9](#problema-9), la covalencia y la polaridad del
enlace son

$$
\alpha_c = \frac{|\beta|}{\sqrt{\Delta^2+|\beta|^2}} = \frac{1}{\sqrt{1+x^2}}, \qquad \alpha_p = \frac{\Delta}{\sqrt{\Delta^2+|\beta|^2}} = \frac{x}{\sqrt{1+x^2}}.
$$

Cumplen $\alpha_c^2+\alpha_p^2 = 1$. Son iguales cuando $x = 1$, es decir,
cuando $\Delta = |\beta|$. La diferencia de energías es

$$
\varepsilon_a-\varepsilon_b = 2|\beta|\sqrt{1+x^2} = 2\sqrt{2}\,|\beta|.
$$

En la molécula homonuclear $x = 0$ y la diferencia es $2|\beta|$. La de la
molécula heteronuclear es $\sqrt{2}\approx1{,}41$ veces mayor, para el mismo
$|\beta|$.

{{< /details >}}

## Problema 11

_Molécula triatómica: trímero._ Una molécula que consiste de tres átomos puede
existir en dos formas alternativas: como un triángulo equilátero o como una
cadena lineal. Las longitudes de enlace son constantes y los elementos de la
matriz hamiltoniana son todos cero excepto en aquellos elementos que
corresponden a átomos vecinos (más próximos), donde toman el valor de
$-|\beta|$.

- (a) Determine la configuración molecular con la energía electrónica menor como
  una función del número total de electrones en la molécula (de cero a seis).
- (b) Considerando las dos configuraciones discutidas en (a) y los enlaces
  equivalentes, calcule los órdenes de enlace en enlaces representativos de la
  cadena lineal y del triángulo equilátero para los casos donde se tengan 0, 1,
  2, 3, 4, 5 y 6 electrones en la molécula. Compare los resultados gráficamente.
  ¿Cuál es la razón entre el orden de enlace en la cadena lineal y el triángulo
  equilátero cuando el número total de electrones en la molécula es el valor
  obtenido en la parte (a) y cuando las energías electrónicas son iguales?
  ¿Podría haber usted deducido esta razón sin calcular el orden de enlace?

{{< details "Solución" >}}

**(a)** Los hamiltonianos son

$$
H_{\text{cad}} = -|\beta|\begin{pmatrix}0&1&0\\1&0&1\\0&1&0\end{pmatrix}, \qquad H_{\text{tri}} = -|\beta|\begin{pmatrix}0&1&1\\1&0&1\\1&1&0\end{pmatrix}.
$$

Sus niveles, en unidades de $|\beta|$, son

- Cadena: $-\sqrt{2}$, $0$ y $+\sqrt{2}$.
- Triángulo: $-2$, $+1$ y $+1$.

Cada nivel admite dos electrones. Llenamos los niveles de abajo hacia arriba y
sumamos:

| Electrones | Cadena, $E/\lvert\beta\rvert$ | Triángulo, $E/\lvert\beta\rvert$ | Menor energía |
| :--------: | :---------------------------: | :------------------------------: | :-----------: |
|     0      |              $0$              |               $0$                |    iguales    |
|     1      |           $-1{,}41$           |               $-2$               |   triángulo   |
|     2      |           $-2{,}83$           |               $-4$               |   triángulo   |
|     3      |           $-2{,}83$           |               $-3$               |   triángulo   |
|     4      |           $-2{,}83$           |               $-2$               |    cadena     |
|     5      |           $-1{,}41$           |               $-1$               |    cadena     |
|     6      |              $0$              |               $0$                |    iguales    |

Con uno, dos o tres electrones conviene el triángulo. Con cuatro o cinco
conviene la cadena.

**(b)** El orden de enlace entre los átomos $i$ y $j$ es $\Theta_{ij} =
\sum_nN_n\,c_i^{(n)}c_j^{(n)}$, donde $N_n$ es el número de electrones del nivel
$n$. Con esta definición, un enlace con dos electrones enlazantes, como el de
$\text{H}_2$, tiene orden 1.

- Cadena. El nivel $-\sqrt{2}$ es
  $\left(\frac{1}{2},\frac{1}{\sqrt{2}},\frac{1}{2}\right)$ y aporta
  $\frac{1}{2\sqrt{2}} = 0{,}354$ por electrón. El nivel $0$ no aporta. El nivel
  $+\sqrt{2}$ aporta $-0{,}354$.
- Triángulo. El nivel $-2$ es $\frac{1}{\sqrt{3}}(1,1,1)$ y aporta $\frac{1}{3}$
  por electrón. El nivel $+1$, promediado sobre sus dos estados, aporta
  $-\frac{1}{6}$.

| Electrones | $\Theta$ cadena | $\Theta$ triángulo |
| :--------: | :-------------: | :----------------: |
|     0      |       $0$       |        $0$         |
|     1      |    $0{,}354$    |     $0{,}333$      |
|     2      |    $0{,}707$    |     $0{,}667$      |
|     3      |    $0{,}707$    |     $0{,}500$      |
|     4      |    $0{,}707$    |     $0{,}333$      |
|     5      |    $0{,}354$    |     $0{,}167$      |
|     6      |       $0$       |        $0$         |

{{< svg src="orden-de-enlace.typ" alt="Orden de enlace contra número de electrones, de cero a seis. La cadena sube a 0,707 con dos electrones, se mantiene hasta cuatro y baja a cero; el triángulo sube a 0,667 con dos y baja en línea recta hasta cero." >}}

**Razón.** La energía electrónica es la suma de la energía de los enlaces, y
cada enlace aporta $2(-|\beta|)\Theta$. La cadena tiene dos enlaces y el
triángulo, tres:

$$
E_{\text{cad}} = -4|\beta|\,\Theta_{\text{cad}}, \qquad E_{\text{tri}} = -6|\beta|\,\Theta_{\text{tri}}.
$$

Si las dos energías son iguales, entonces

$$
\frac{\Theta_{\text{cad}}}{\Theta_{\text{tri}}} = \frac{6}{4} = \frac{3}{2}.
$$

Sí se puede deducir sin calcular los órdenes de enlace: es la razón inversa del
número de enlaces.

El cambio de configuración ocurre entre tres y cuatro electrones. Las energías
más parecidas son las de tres electrones, $-2{,}83|\beta|$ y $-3|\beta|$. Ahí la
razón es $0{,}707/0{,}5 = 1{,}41$, cerca de $3/2$.

{{< /details >}}
