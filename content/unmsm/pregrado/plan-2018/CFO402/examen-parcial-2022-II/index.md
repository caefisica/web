---
title: "Física Experimental I: Examen parcial 2022-II"
layout: "exam"
exam: "Examen parcial"
semester: "2022-II"
original: "https://drive.google.com/file/d/1KcLKJai2MZs5UyGDoIawBTnz086h9E1x/view"
date: 2026-12-22
draft: false
math: true
---

En este examen, considere verdadero que la gravedad es de 9,8 m/s² y que el
carril curvo es circular. Trabaje desde el cuadro 560-593, caso donde la esfera
es liberada a una altura $h=2R$.

En el siguiente gráfico se muestran las configuraciones de la esfera, con
$t_A<t_B<t_C<t_D<t_E$. Considere que en la configuración E la esfera pierde
contacto con el carril.

{{< svg src="rizo.typ" alt="Una esfera parte de A, a una altura h = 2R, baja por un plano inclinado y entra por B en un carril circular de radio R. Pasa por C y D y pierde contacto en E. En B se dibujan la normal N, la fricción f_s y el peso Mg. El ángulo θ se mide desde la horizontal que pasa por el centro, y θ_c es el ángulo de E por encima de esa horizontal." >}}

El estudiante deberá entregar un documento PDF con las imágenes y los
desarrollos de los problemas solicitados. Además deberá adjuntar el archivo de
Tracker y las hojas de cálculo que haya usado. Los desarrollos teóricos pueden
hacerse a mano y pegarse como fotografía en el documento.

**Nota:** el video no está disponible aquí. Las soluciones de los problemas 2, 3
y 4 explican el procedimiento y los valores teóricos con los que se comparan los
datos.

## Problema 1

Hallar teóricamente el ángulo $\theta_c$. Presente su desarrollo teórico.

{{< details "Solución" >}}

Se supone que la esfera es maciza, que rueda sin deslizar y que su radio es
mucho menor que $R$.

La esfera parte del reposo a la altura $2R$. En E está a la altura
$R+R\operatorname{sen}\theta_c$. La energía cinética incluye la rotación, con
$I=\tfrac{2}{5}Mr^2$ y $\omega=v/r$:

$$
Mg(2R)=Mg(R+R\operatorname{sen}\theta_c)+\frac{1}{2}Mv^2+\frac{1}{2}I\omega^2
$$

$$
\frac{7}{10}v^2=gR(1-\operatorname{sen}\theta_c)
$$

En E la normal se anula, y la componente radial del peso es la única fuerza
centrípeta:

$$
Mg\operatorname{sen}\theta_c=\frac{Mv^2}{R}\quad\Rightarrow\quad v^2=gR\operatorname{sen}\theta_c
$$

Al reemplazar:

$$
\frac{7}{10}\operatorname{sen}\theta_c=1-\operatorname{sen}\theta_c\quad\Rightarrow\quad\operatorname{sen}\theta_c=\frac{10}{17}
$$

$$
\theta_c=36{,}03°
$$

Si la esfera deslizara sin rodar y sin fricción, resultaría
$\operatorname{sen}\theta_c=2/3$ y $\theta_c=41{,}81°$.

{{< /details >}}

## Problema 2

Determine experimentalmente el ángulo $\theta_c$ para luego hallar su error
porcentual.

$$
\xi\%=\frac{\theta_c^{\text{exp}}-\theta_c^{\text{teo}}}{\theta_c^{\text{teo}}}\times100\,\%
$$

Adjunte una imagen indicando el fotograma correspondiente a la pérdida de
contacto.

{{< details "Solución" >}}

1. En Tracker se fija la escala con una longitud conocida y se coloca el origen
   de coordenadas en el centro del carril circular.
2. Se marca el centro de la esfera en cada fotograma, del 560 al 593.
3. Se calcula la distancia al centro, $\rho=\sqrt{x^2+y^2}$. Mientras hay
   contacto, $\rho$ es constante. El último fotograma antes de que $\rho$
   empiece a disminuir es el de la pérdida de contacto.
4. Con las coordenadas de ese fotograma se obtiene

$$
\theta_c^{\text{exp}}=\arctan\frac{y_E}{x_E}
$$

5. El error porcentual se calcula con $\theta_c^{\text{teo}}=36{,}03°$.

El ángulo cambia de un fotograma al siguiente, y esa diferencia es la
incertidumbre mínima de la medición.

{{< /details >}}

## Problema 3

Conociendo el valor de la gravedad, determine el valor del radio del loop
circular. Para ello use los datos obtenidos con Tracker y detalle qué ecuaciones
usa para llegar a su conclusión.

{{< details "Solución" >}}

Sea $y$ la altura de la esfera medida desde el punto más bajo del carril. La
conservación de la energía con rodadura da

$$
\frac{7}{10}v^2=g(2R-y)\quad\Rightarrow\quad v^2=\frac{20}{7}gR-\frac{10}{7}g\,y
$$

La gráfica de $v^2$ contra $y$ es una recta. Tracker entrega $v_x$ y $v_y$ en
cada fotograma, con lo que $v^2=v_x^2+v_y^2$. Se ajusta la recta $v^2=a-by$ y
del intercepto se obtiene

$$
R=\frac{7a}{20g}
$$

La pendiente sirve de control: con $g=9{,}8$ m/s² debe ser cercana a
$b=10g/7=14$ m/s². Un valor distinto indica un error de escala o que la esfera
desliza.

También se puede usar solo el punto E, donde la normal es nula:

$$
R=\frac{v_E^2}{g\operatorname{sen}\theta_c}
$$

El primer método es más preciso porque usa todos los fotogramas.

{{< /details >}}

## Problema 4

Entre las configuraciones B y E, muestre en una gráfica el valor de la fuerza
normal dividida entre la masa ($N/M$) respecto al ángulo $\theta$. Para ello use
los datos de Tracker y la física básica.

{{< details "Solución" >}}

Se toma $\theta$ positivo por encima de la horizontal y negativo por debajo. La
segunda ley de Newton en la dirección radial, hacia el centro, es

$$
N+Mg\operatorname{sen}\theta=\frac{Mv^2}{R}\quad\Rightarrow\quad\frac{N}{M}=\frac{v^2}{R}-g\operatorname{sen}\theta
$$

En cada fotograma se calculan $v^2$ y $\theta$ con los datos de Tracker, y con
ellos $N/M$.

Los puntos se comparan con la curva teórica. Con
$y=R(1+\operatorname{sen}\theta)$, la energía da
$v^2=\tfrac{10}{7}gR(1-\operatorname{sen}\theta)$, y entonces

$$
\frac{N}{M}=\frac{g}{7}(10-17\operatorname{sen}\theta)
$$

{{< svg src="normal.typ" alt="Curva teórica de N/M contra θ. Llega a su máximo de 37,8 m/s² en el punto más bajo, θ = −90°, baja a 14 m/s² en θ = 0° y se anula en θ = 36,03°." >}}

La normal es máxima en el punto más bajo, $N/M=27g/7=37{,}8$ m/s². En D, con
$\theta=0$, vale $10g/7=14$ m/s². En E se anula. El punto B está antes del punto
más bajo, con $\theta<-90°$. Su ángulo depende de la inclinación del plano y se
lee en el video. La curva dibujada empieza en $-124°$ como ejemplo.

{{< /details >}}
