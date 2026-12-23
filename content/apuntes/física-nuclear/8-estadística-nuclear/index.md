---
title: "Estadística nuclear"
description:
  "Por qué dos conteos de la misma fuente no dan lo mismo, qué incertidumbre
  tiene un conteo y cómo restar el fondo."
lead:
  "Por qué dos conteos de la misma fuente no dan lo mismo, qué incertidumbre
  tiene un conteo y cómo restar el fondo."
date: 2026-12-22T00:00:00-05:00
draft: false
weight: 80
types: ["física"]
---

## La distribución de Poisson

Cuenta los decaimientos de una fuente durante un minuto. Repite la medida y
saldrá otro número, aunque nada haya cambiado. Cada núcleo decae al azar, así
que solo podemos hablar de la probabilidad de contar $n$.

Un núcleo decae durante el tiempo $t$ con probabilidad $p = 1 - e^{-\lambda t}$.
Con $N$ núcleos independientes, el número de decaimientos sigue la distribución
binomial. En una fuente real $N$ es enorme, y si mides durante mucho menos que
un periodo, $p$ es muy pequeña. En ese límite solo importa la media $\mu = Np
\approx \lambda Nt$:

$$
P(n) = \frac{\mu^n e^{-\mu}}{n!}. \tag{1}
$$

Esta es la **distribución de Poisson**. Su varianza es igual a su media, así que
la desviación estándar es

$$
\sigma = \sqrt{\mu}. \tag{2}
$$

Un detector solo registra una parte de los decaimientos. Lo que cuenta también
sigue (1), con una $\mu$ menor.

### Cuando la media es grande

Si $\mu$ pasa de unos 20, la distribución de Poisson casi coincide con una
gaussiana de media $\mu$ y desviación $\sqrt\mu$. Entonces el 68 % de los
conteos cae a menos de $\sigma$ de la media, y el 95 %, a menos de $2\sigma$.

{{< svg src="poisson.typ" alt="Distribuciones de Poisson de medias 3 y 20 con sus gaussianas. Con media 3 la distribución es asimétrica y la gaussiana no la sigue. Con media 20 casi coinciden." caption="Los puntos son la distribución de Poisson y las curvas, la gaussiana de igual media y desviación. Con media 3 no coinciden; con media 20, casi." >}}

## La incertidumbre de un conteo

No conoces $\mu$, pero si cuentas $N$ y es un número grande, $N$ es una buena
estimación. (Desde aquí, $N$ es el número de cuentas, no de núcleos). El
resultado de un solo conteo es

$$
N \pm \sqrt N, \qquad \frac{\sigma}{N} = \frac{1}{\sqrt N}. \tag{3}
$$

Con 100 cuentas la incertidumbre es del 10 %; con 10 000, del 1 %. Para
reducirla a la mitad tienes que contar cuatro veces más.

La raíz se aplica a las **cuentas**, nunca a la tasa. Si mides $N$ cuentas en un
tiempo $t$, la tasa es

$$
r = \frac Nt \pm \frac{\sqrt N}{t}. \tag{4}
$$

Si repites el conteo $k$ veces con el mismo tiempo, la media $\bar n$ tiene una
incertidumbre $\sqrt{\bar n/k}$. Es lo mismo que obtendrías con un solo conteo
$k$ veces más largo.

## Restar el fondo

Sin la fuente, el detector también cuenta: hay rayos cósmicos y materiales
radiactivos alrededor. Mide el total $N_T$ con la fuente durante $t_T$ y el
fondo $N_F$ sin ella durante $t_F$. La tasa neta es

$$
r = \frac{N_T}{t_T} - \frac{N_F}{t_F}. \tag{5}
$$

Las tasas se restan, pero las varianzas se **suman**:

$$
\sigma_r = \sqrt{\frac{N_T}{t_T^2} + \frac{N_F}{t_F^2}}. \tag{6}
$$

Por eso cuesta tanto medir una fuente débil. Si el total y el fondo se parecen,
la resta es pequeña y su incertidumbre no.

Si tienes un tiempo fijo para las dos medidas, $\sigma_r$ es mínima cuando
$t_T/t_F = \sqrt{r_T/r_F}$, donde $r_T$ y $r_F$ son las tasas total y de fondo.

## El tiempo muerto

Después de cada cuenta, el detector queda ciego durante un **tiempo muerto**
$\tau$. En un contador Geiger es del orden de 100 μs. Si registra una tasa $m$,
en cada segundo está ciego una fracción $m\tau$. La tasa verdadera es

$$
n = \frac{m}{1 - m\tau}. \tag{7}
$$

Esta fórmula supone que una partícula que llega durante el tiempo muerto no lo
alarga. La corrección importa cuando la tasa es alta.

## ¿Funciona bien el detector?

Si solo actúa el azar del decaimiento, varios conteos iguales $n_1, \dots, n_k$
deben dispersarse como dice (2). Para comprobarlo, calcula

$$
\chi^2 = \sum_{i=1}^{k}\frac{(n_i - \bar n)^2}{\bar n}. \tag{8}
$$

Debe salir cerca de $k - 1$. La desviación típica de $\chi^2$ es $\sqrt{2(k -
1)}$.

- **Mucho mayor:** hay otra causa de variación, como una tensión inestable o una
  fuente que se movió.
- **Mucho menor:** los conteos son demasiado parecidos para ser independientes.
  Revisa cómo se tomaron.

## Preguntas

**1.** Un detector registra en promedio 5 cuentas por segundo. ¿Cuál es la
probabilidad de que registre 3 en un segundo? ¿Y ninguna?

{{< details "Solución" >}}

Por (1), $P(3) = 5^3e^{-5}/3! = 0.14$ y $P(0) = e^{-5} = 0.0067$. En promedio,
uno de cada 150 segundos pasa sin cuentas.

{{< /details >}}

**2.** Una fuente da 50 cuentas por segundo. ¿Cuánto tiempo debes medir para
tener una incertidumbre del 1 %?

{{< details "Solución" >}}

Por (3), $1/\sqrt N = 0.01$, así que $N = 10^4$. Hacen falta $10^4/50 = 200$ s.

{{< /details >}}

**3.** Con una fuente registras 1000 cuentas en 2 minutos. Sin ella, 400 cuentas
en 4 minutos. Halla la tasa neta.

{{< details "Solución" >}}

Las tasas son 500 y 100 cuentas por minuto. La neta es 400. Por (6),

$$
\sigma_r = \sqrt{\frac{1000}{2^2} + \frac{400}{4^2}} = \sqrt{250 + 25} = 17,
$$

así que $r = 400 \pm 17$ cuentas por minuto. Casi toda la incertidumbre viene de
la medida con la fuente: conviene alargar esa.

{{< /details >}}

**4.** Cinco conteos de un minuto dan 98, 110, 91, 104 y 97. ¿Son compatibles
con un decaimiento al azar? ¿Cuál es la tasa?

{{< details "Solución" >}}

La media es 100. Por (8),

$$
\chi^2 = \frac{4 + 100 + 81 + 16 + 9}{100} = 2.1.
$$

Se espera $4 \pm 2.8$, así que son compatibles. La tasa es $100 \pm
\sqrt{100/5} = 100.0 \pm 4.5$ cuentas por minuto.

{{< /details >}}

**5.** Un contador Geiger con $\tau = 200$ μs registra 1000 cuentas por segundo.
¿Cuál es la tasa verdadera?

{{< details "Solución" >}}

$m\tau = 1000\times2\times10^{-4} = 0.20$. Por (7), $n = 1000/0.80 = 1250$
cuentas por segundo. El detector pierde una de cada cinco.

{{< /details >}}
