---
title: "Mecánica en tres dimensiones"
description:
  "La ley de Newton con vectores, el trabajo y la energía, y el lagrangiano de
  una partícula en 3D a partir de las simetrías del espacio."
lead:
  "La ley de Newton con vectores, el trabajo y la energía, y el lagrangiano de
  una partícula en 3D a partir de las simetrías del espacio."
date: 2026-12-22T08:20:00-05:00
draft: false
weight: 20
toc: true
types: ["física"]
source: landi-mc-02
---

En el [capítulo
anterior]({{< relref "/apuntes/mecánica-analítica/1-principio-de-mínima-acción" >}})
la partícula se movía sobre una recta. Ahora se mueve en el espacio. Casi todo
se conserva: aparece una ecuación de Euler-Lagrange por cada coordinada.

## La ley de Newton en 3D

Para ubicar una partícula en el espacio necesitas tres coordenadas, $x$, $y$ y
$z$. Son las componentes del **vector posición**:

$$
\vec r = (x, y, z). \tag{1}
$$

{{< svg
  src="posicion.typ"
  alt="Ejes x, y, z con el vector posición r que parte del origen. Líneas discontinuas bajan desde la punta del vector hasta el plano xy y de ahí a los ejes x e y."
  caption="El vector posición y sus proyecciones sobre los ejes." >}}

A veces conviene numerar las coordenadas en lugar de darles letras. En este
curso se usan las dos notaciones:

$$
\vec r = (x, y, z) = (x_1, x_2, x_3). \tag{2}
$$

La velocidad también es un vector,

$$
\vec v = \dot{\vec r} = (\dot{x}, \dot{y}, \dot{z}), \tag{3}
$$

igual que la aceleración, $\vec a = \dot{\vec v}$. El movimiento sigue la ley de
Newton:

$$
m \frac{d\vec v}{dt} = \vec F, \tag{4}
$$

donde $\vec F = (F_x, F_y, F_z)$ es la fuerza sobre la partícula. En una sola
línea hay tres ecuaciones:

$$
\begin{aligned}
m \dot{v}_x &= F_x, \\
m \dot{v}_y &= F_y, \\
m \dot{v}_z &= F_z.
\end{aligned}
$$

Con las coordenadas numeradas se escriben así:

$$
m \dot{v}_i = F_i, \qquad i = 1, 2, 3. \tag{5}
$$

El **momento lineal** de la partícula es

$$
\vec p = m \vec v, \tag{6}
$$

y con él la ley de Newton queda

$$
\frac{d\vec p}{dt} = \vec F. \tag{7}
$$

Si ninguna fuerza actúa sobre la partícula, entonces

$$
\frac{d\vec p}{dt} = 0, \tag{8}
$$

y $\vec p$ es constante. Es la **partícula libre**: se mueve en línea recta y
con rapidez constante.

### Fuerzas conservativas

Casi todas las fuerzas del curso serán **conservativas**. Una fuerza
conservativa es, con el signo cambiado, el gradiente de una **energía
potencial** $U(x, y, z)$:

$$
\vec F = -\nabla U. \tag{9}
$$

Con todas las componentes a la vista,

$$
\vec F = -\left( \frac{\partial U}{\partial x}, \frac{\partial U}{\partial y}, \frac{\partial U}{\partial z} \right), \tag{10}
$$

o, con las coordenadas numeradas,

$$
F_i = -\frac{\partial U}{\partial x_i}. \tag{11}
$$

Hay una tercera notación, muy cómoda:

$$
\vec F = -\frac{\partial U}{\partial \vec r}. \tag{12}
$$

Parece una derivada respecto a un vector. Solo es una forma corta de escribir el
vector cuya componente $i$ es $-\partial U / \partial x_i$. Es decir,

$$
\frac{\partial}{\partial \vec r} = \nabla = \left( \frac{\partial}{\partial x}, \frac{\partial}{\partial y}, \frac{\partial}{\partial z} \right). \tag{13}
$$

## Trabajo y energía

El **trabajo** que hace una fuerza $\vec F$ al llevar la partícula del punto
$\vec r_1$ al punto $\vec r_2$ es

$$
W = \int_1^2 \vec F \cdot d\vec r. \tag{14}
$$

Solo cuenta la parte de la fuerza que apunta en la dirección del desplazamiento.
Como $\vec v = d\vec r/dt$, puedes escribir

$$
d\vec r = \vec v \, dt. \tag{15}
$$

Si $\vec F$ es la fuerza total, la ley de Newton convierte el trabajo en

$$
W = \int_1^2 m \frac{d\vec v}{dt} \cdot \vec v \, dt.
$$

Ahora usa la regla del producto:

$$
\frac{d}{dt} (\vec v \cdot \vec v) = \frac{d\vec v}{dt} \cdot \vec v + \vec v \cdot \frac{d\vec v}{dt} = 2 \, \frac{d\vec v}{dt} \cdot \vec v.
$$

El producto de $\vec v$ consigo mismo es el cuadrado de su módulo,

$$
\vec v \cdot \vec v = v^2 = v_x^2 + v_y^2 + v_z^2, \tag{16}
$$

y por eso

$$
\frac{d\vec v}{dt} \cdot \vec v = \frac{1}{2} \frac{d}{dt} (v^2).
$$

El integrando es una derivada total, y la integral es inmediata:

$$
W = \frac{m}{2} \int_1^2 \frac{d}{dt} (v^2) \, dt = \frac{1}{2} m (v_2^2 - v_1^2). \tag{17}
$$

La cantidad

$$
T = \frac{1}{2} m v^2 \tag{18}
$$

es la **energía cinética**. La ecuación (17) dice entonces que **el trabajo de
la fuerza total es el cambio de la energía cinética**.

### La energía se conserva

Si además la fuerza es conservativa, hay otra manera de calcular el trabajo:

$$
W = \int_1^2 \vec F \cdot d\vec r = -\int_1^2 \frac{\partial U}{\partial \vec r} \cdot d\vec r. \tag{19}
$$

El integrando es la diferencial $dU$, así que solo importan los extremos:

$$
W = -(U_2 - U_1). \tag{20}
$$

Iguala este resultado con la ecuación (17) y pasa cada punto a un lado:

$$
\frac{1}{2} m v_1^2 + U_1 = \frac{1}{2} m v_2^2 + U_2. \tag{21}
$$

La misma combinación vale lo mismo en los dos puntos. Se llama **energía**:

$$
\boxed{E = \frac{1}{2} m v^2 + U.} \tag{22}
$$

Cuando la fuerza es conservativa, la energía es una cantidad conservada. El
resultado supone que $U$ no depende del tiempo. Si $U$ cambia con el tiempo, $E$
no se conserva.

## El lagrangiano en 3D

Igual que en una dimensión, el lagrangiano es la energía cinética **menos** la
energía potencial:

$$
\boxed{\mathcal{L} = \frac{1}{2} m v^2 - U(\vec r).} \tag{23}
$$

Muchas veces conviene escribir la energía cinética por componentes:

$$
\boxed{\mathcal{L} = \frac{1}{2} m (\dot{x}^2 + \dot{y}^2 + \dot{z}^2) - U(\vec r).} \tag{24}
$$

### Lo que exigen las simetrías

El lagrangiano caracteriza por completo al sistema. Por eso su forma te dice qué
simetrías tiene. También funciona al revés: las simetrías limitan la forma del
lagrangiano.

Piensa en una partícula libre. Con $U = 0$,

$$
\mathcal{L} = \frac{1}{2} m v^2. \tag{25}
$$

Imagina que no conoces este resultado. Solo sabes que el lagrangiano puede
depender de la posición y de la velocidad:

$$
\mathcal{L} = \mathcal{L}(\vec r, \vec v). \tag{26}
$$

Para una partícula libre el espacio es **homogéneo**: ningún punto se distingue
de otro. Si $\mathcal{L}$ dependiera de $\vec r$, una región se comportaría
distinto de otra. La homogeneidad exige entonces que

$$
\mathcal{L}(\vec r, \vec v) = \mathcal{L}(\vec v). \tag{27}
$$

El espacio también es **isótropo**: ninguna dirección se distingue de otra. Un
lagrangiano como

$$
\mathcal{L} \propto v_x^2 + 2 v_y^2 + v_z^2
$$

no sirve, porque trata al eje $y$ de una manera especial. La velocidad solo
puede aparecer de una forma que no dependa de su orientación, y eso deja solo a
su módulo:

$$
\mathcal{L}(\vec v) = \mathcal{L}(v). \tag{28}
$$

Falta saber qué función de $v$ es. Podría ser $v^2$, $\sin(v)$ o cualquier otra.
Para decidirlo hace falta una simetría más, la **invariancia de Galileo**, que
verás en el [capítulo
4]({{< relref "/apuntes/mecánica-analítica/4-momento-y-energía" >}}). Si en su
lugar pides la **invariancia de Lorentz**, llegas al lagrangiano de una
partícula relativista:

$$
\mathcal{L} = -mc^2 \sqrt{1 - v^2/c^2}. \tag{29}
$$

### Una ecuación por coordenada

La acción ahora es un funcional del camino $\vec r(t)$:

$$
S[\vec r(t)] = \int_{t_1}^{t_2} \mathcal{L} \, dt. \tag{30}
$$

Al pedir que sea estacionaria obtienes una ecuación de Euler-Lagrange para cada
coordenada:

$$
\boxed{\frac{\partial \mathcal{L}}{\partial x_i} - \frac{d}{dt} \left( \frac{\partial \mathcal{L}}{\partial \dot{x}_i} \right) = 0, \qquad i = 1, 2, 3.} \tag{31}
$$

Comprueba que de aquí sale la ley de Newton. Parte de

$$
\mathcal{L} = \frac{1}{2} m (\dot{x}_1^2 + \dot{x}_2^2 + \dot{x}_3^2) - U(x_1, x_2, x_3). \tag{32}
$$

La derivada respecto a una coordenada es la fuerza,

$$
\boxed{\frac{\partial \mathcal{L}}{\partial x_i} = -\frac{\partial U}{\partial x_i} = F_i,} \tag{33}
$$

y la derivada respecto a una velocidad es el momento lineal:

$$
\boxed{\frac{\partial \mathcal{L}}{\partial \dot{x}_i} = m \dot{x}_i = p_i.} \tag{34}
$$

La ecuación (31) queda entonces como

$$
\frac{dp_i}{dt} = F_i. \tag{35}
$$

## Coordenadas cíclicas

El momento $p_i$ es constante cuando $F_i = 0$. Por la ecuación (33), eso pasa
cuando $\mathcal{L}$ no depende de $x_i$.

Toma como ejemplo una partícula bajo la gravedad, con el eje $z$ hacia arriba.

{{< svg
  src="peso.typ"
  alt="Ejes x, y, z y una partícula con una flecha hacia abajo, paralela al eje z, que marca su peso mg."
  caption="El peso apunta en contra del eje z y no tiene componentes en x ni en y." >}}

Su lagrangiano es

$$
\mathcal{L} = \frac{1}{2} m v^2 - mgz, \tag{36}
$$

y las ecuaciones de movimiento son

$$
\begin{aligned}
\frac{dp_x}{dt} &= \frac{\partial \mathcal{L}}{\partial x} = 0, \\
\frac{dp_y}{dt} &= \frac{\partial \mathcal{L}}{\partial y} = 0, \\
\frac{dp_z}{dt} &= \frac{\partial \mathcal{L}}{\partial z} = -mg.
\end{aligned} \tag{37}
$$

Se conservan $p_x$ y $p_y$. Podías saberlo sin escribir las ecuaciones: ni $x$
ni $y$ aparecen en el lagrangiano (36).

Una coordenada que no aparece en el lagrangiano se llama **cíclica**. El momento
asociado a una coordenada cíclica es una constante del movimiento. Buscar
coordenadas cíclicas será la forma más rápida de encontrar cantidades
conservadas.
