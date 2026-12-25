---
title: "Álgebra Lineal: examen final 2020-I (Mendoza)"
layout: "exam"
exam: "Examen final (Mendoza)"
semester: "2020-I"
author: "wilfredo-mendoza-quispe"
original: "https://drive.google.com/file/d/160HJ_0MRs3Z-F12mVI9y_R4yDeno8xhb/view"
date: 2026-12-22
draft: false
math: true
---

## Problema 1

Resuelva:

- i) (4 puntos) Sea $V$ un $\mathbb{Q}$-espacio vectorial (donde $\mathbb{Q}$ es
  el cuerpo de los números racionales) y $T:V\to V$ una aplicación tal que
  $T(x+y)=T(x)+T(y)$, $\forall x,y\in V$. Muestre que $T$ es lineal.
- ii) (3 puntos) Sea $E=\{v_1=(1,1),$ $v_2=(1,-1)\}$ y $S=\{w_1=x,$
  $w_2=1+x^2\}$. Determinar una transformación lineal $T:\mathbb{R}^2\to
  P_2(\mathbb{R})$ tal que $T(v_i)=w_i$, $i=1,2$.

{{< details "Solución" >}}

**i)** Falta probar que $T(qx)=qT(x)$ para todo $q\in\mathbb{Q}$.

1. **Cero y opuestos.** De $T(0)=T(0+0)=2T(0)$ sale $T(0)=0$. De
   $0=T(x-x)=T(x)+T(-x)$ sale $T(-x)=-T(x)$.
2. **Enteros.** Por inducción, $T(nx)=nT(x)$ para $n\in\mathbb{N}$. Con el paso
   anterior, vale para todo $n\in\mathbb{Z}$.
3. **Racionales.** Sea $q=m/n$ con $m\in\mathbb{Z}$ y $n\in\mathbb{N}$,
   $n\neq0$. Entonces $nT(qx)=T(nqx)=T(mx)=mT(x)$. Al dividir entre $n$ queda
   $T(qx)=qT(x)$.

Con la aditividad, $T$ es lineal sobre $\mathbb{Q}$.

**ii)** $E$ es una base de $\mathbb{R}^2$, así que $T$ es única. Se escribe
$(a,b)$ en esa base:

$$
(a,b)=\frac{a+b}{2}(1,1)+\frac{a-b}{2}(1,-1)
$$

Entonces:

$$
T(a,b)=\frac{a+b}{2}\,x+\frac{a-b}{2}\,(1+x^2)
$$

{{< /details >}}

## Problema 2

(3 puntos) Sea $T:\mathbb{R}^3\to\mathbb{R}^2$ dada como $T(x,y,z)=(x-y,\,y+z)$.
Calcule el núcleo e imagen de $T$ y clasifíquelo.

{{< details "Solución" >}}

**Núcleo.** De $x-y=0$ e $y+z=0$ resulta $x=y$ y $z=-y$:

$$
\operatorname{Nuc}(T)=\{(y,y,-y) \mid y\in\mathbb{R}\}=\langle(1,1,-1)\rangle
$$

**Imagen.** Por el teorema de la dimensión, $\dim\operatorname{Im}(T)=3-1=2$,
así que $\operatorname{Im}(T)=\mathbb{R}^2$. De forma directa, $T(p,0,q)=(p,q)$.

**Clasificación.** $T$ es un **epimorfismo**, porque es sobreyectiva. No es
monomorfismo, porque su núcleo no es $\{0\}$, y por eso tampoco es isomorfismo.

{{< /details >}}

## Problema 3

(4 puntos) Sea $V$ un $\mathbb{R}$-espacio vectorial con producto interno
$\langle\,,\rangle$. Pruebe que en el $\mathbb{C}$-espacio $\tilde V=V+iV$, la
aplicación

$$
\langle\langle u+iv,\,u'+iv'\rangle\rangle=\langle u,u'\rangle+\langle v,v'\rangle+i\left[\langle u',v\rangle-\langle u,v'\rangle\right]
$$

es un producto interno.

{{< details "Solución" >}}

Sean $\alpha=u+iv$ y $\beta=u'+iv'$. Se comprueba cada propiedad.

**Aditividad en la primera entrada.** Cada término de la definición es aditivo
en $(u,v)$, porque $\langle\,,\rangle$ es bilineal. Por la misma razón se pueden
sacar escalares reales.

**Homogeneidad con $i$.** Se tiene $i\alpha=-v+iu$. Al reemplazar $u\to-v$ y
$v\to u$:

$$
\begin{aligned}\langle\langle i\alpha,\beta\rangle\rangle&=-\langle v,u'\rangle+\langle u,v'\rangle+i\left[\langle u',u\rangle+\langle v,v'\rangle\right]\\&=i\left(\langle u,u'\rangle+\langle v,v'\rangle+i\left[\langle u',v\rangle-\langle u,v'\rangle\right]\right)=i\langle\langle\alpha,\beta\rangle\rangle\end{aligned}
$$

Con la aditividad y los escalares reales, vale $\langle\langle
c\alpha,\beta\rangle\rangle=c\langle\langle\alpha,\beta\rangle\rangle$ para todo
$c\in\mathbb{C}$.

**Simetría hermítica.** Al intercambiar los vectores:

$$
\langle\langle\beta,\alpha\rangle\rangle=\langle u',u\rangle+\langle v',v\rangle+i\left[\langle u,v'\rangle-\langle u',v\rangle\right]=\overline{\langle\langle\alpha,\beta\rangle\rangle}
$$

**Positividad.** Con $\beta=\alpha$ la parte imaginaria se anula, porque
$\langle u,v\rangle-\langle u,v\rangle=0$:

$$
\langle\langle\alpha,\alpha\rangle\rangle=\langle u,u\rangle+\langle v,v\rangle\ge0
$$

La suma es cero solo si $u=0$ y $v=0$, es decir, $\alpha=0$. Se cumplen todas
las propiedades y la aplicación es un producto interno.

{{< /details >}}

## Problema 4

Resuelva:

i) (3 puntos) Sea

$$
B=\{(1,0,1)=v_1,\,(1,1,1)=v_2,\,(0,-1,1)=v_2\}
$$

Determinar la base dual correspondiente a $B$.

ii) (3 puntos) Sea

$$
V=\{f:\mathbb{R}\to\mathbb{R} \mid f\text{ es derivable}\}
$$

Defínase $\varphi:V\times V\to\mathbb{R}$ como $\varphi(f,g)=(f\circ g')(t)$
para $t\in\mathbb{R}$. Muestre que $\varphi$ es bilineal. ¿Es acaso

$$
\operatorname{Nuc}(\varphi)=\left\{(f,g)\in V^2:\int f\circ g'=\text{constante}\right\}?
$$

Justifique su respuesta.

**Nota:** en la parte i) el tercer vector figura como $v_2$ y debe ser $v_3$. En
la parte ii) el símbolo $\circ$ debe leerse como producto,
$(f\,g')(t)=f(t)\,g'(t)$. Con la composición, $\varphi$ no sería lineal en $g$.

{{< details "Solución" >}}

**i)** Se buscan funcionales $f_i(x,y,z)=a_ix+b_iy+c_iz$ con
$f_i(v_j)=\delta_{ij}$. Para $f_1$ el sistema es:

$$
a+c=1,\qquad a+b+c=0,\qquad-b+c=0
$$

De las dos primeras, $b=-1$. Luego $c=-1$ y $a=2$. Con $f_2$ y $f_3$ se procede
igual. La base dual es:

$$
\begin{aligned}f_1(x,y,z)&=2x-y-z\\f_2(x,y,z)&=-x+y+z\\f_3(x,y,z)&=-x+z\end{aligned}
$$

**ii)** Se fija $t$ y se usa $\varphi(f,g)=f(t)\,g'(t)$. Para $k\in\mathbb{R}$:

$$
\begin{aligned}\varphi(kf_1+f_2,g)&=\left[kf_1(t)+f_2(t)\right]g'(t)=k\varphi(f_1,g)+\varphi(f_2,g)\\\varphi(f,kg_1+g_2)&=f(t)\left[kg_1'(t)+g_2'(t)\right]=k\varphi(f,g_1)+\varphi(f,g_2)\end{aligned}
$$

La segunda línea usa que la derivada es lineal. Entonces $\varphi$ es bilineal.

**La igualdad no se cumple.** Que $\int f\,g'$ sea constante significa que
$f(s)\,g'(s)=0$ para todo $s$. En cambio, $\varphi(f,g)=0$ solo exige que
$f(t)\,g'(t)=0$ en el punto fijo $t$. El conjunto dado está contenido en
$\operatorname{Nuc}(\varphi)$, pero no es igual.

Un contraejemplo es $f(s)=s-t$ y $g(s)=s$. Se tiene $\varphi(f,g)=0$, pero $\int
f\,g'\,ds=\frac{(s-t)^2}{2}+C$ no es constante. La igualdad sí valdría si
$\varphi(f,g)$ fuera la función $f\,g'$ completa y no su valor en un punto.

{{< /details >}}
