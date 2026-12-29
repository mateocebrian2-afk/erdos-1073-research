# Erdős 1073 · Coincidencias factoriales y el residuo 1

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, redactó la nota y ejecutó las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Para cada primo q se puede elegir un generador \(g_q\) que se mantiene fijo en todas las filas. Con una misma elección por escala, para cada entero \(0<|t|\le\exp(Y^a)\), donde \(0<a<1/4\) es fijo, al menos \(c_aY^{7/8}/\log^5Y\) productos de dos primos distintos alcanzan simultáneamente los respectivos objetivos \(g_q^t\) en alguna fila. El resultado vale para Y suficientemente grande. La sección 3 prueba que las hipótesis empleadas permiten que el número en \(t=0\) sea cero. La sección 4 identifica una diferencia de momentos que distingue el residuo 1. Sigue sin haber una cota inferior suficiente para esa diferencia en los factoriales originales.

## 1. El problema y las dos variables

Sea \(A(x)\) el número de compuestos menores que x que dividen algún \(n!+1\) [1]. Sean
\[
 \alpha=\limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x},
 \quad \mathcal D=(Y,3Y/2]\cap\mathbb Z,\quad
 \mathcal I=\{m\in\mathcal D:m\text{ impar compuesto}\}.
\]
Para primos \(3Y/2<q\le 2Y\), ponemos \(z_m=(m-1)!\) y, para \(m\in\mathcal I\),
\[
 x_{mq}=(q-m)!\equiv-z_m^{-1}\pmod q.
\]
En efecto, \(q-m\) es par y Wilson da la identidad. Como m es compuesto, se excluye el factor automático que daría Wilson si m fuese primo. Si \(\mathcal Q\) es una familia de R primos del intervalo y \(g_q\) un generador del grupo multiplicativo correspondiente, ponemos
\[
 Z_g(t)=\sum_{\substack{r<s\\r,s\in\mathcal Q}}
 {\bf1}\{\exists m\in\mathcal I:\ x_{mr}=g_r^t,\ x_{ms}=g_s^t\}.
 \tag{1}
\]
Las igualdades en coordenadas se entienden en cada cuerpo finito. Cada pareja cuenta una sola vez. Un carácter de orden máximo es uno de orden \(q-1\). La elección del generador equivale a elegir el carácter de orden máximo con \(\chi_q(g_q)=\exp(2\pi i/(q-1))\). El objetivo de (1) es entonces la fase de índice t en cada grupo. Los residuos \(g_q^t\) varían con el primo y en general no equivalen a un mismo desplazamiento entero pequeño de 1.

El valor en cero es independiente de los generadores y satisface
\[
 N_{\mathcal Q}(Y)=Z_g(0)\le A(4Y^2). \tag{2}
\]
En efecto, el producto \(rs<4Y^2\) divide \(z_m+1\). El objetivo de las notas anteriores es \(N_{\mathcal Q}(Y)\ge Y^{1/150-o(1)}\) en una sucesión no acotada. Implicaría \(\alpha\ge1/300\). Cualquier exponente fijo positivo en (2) en esas escalas bastaría para refutar el crecimiento subpolinómico.

## 2. Cuánto se repiten las parejas de etiquetas

**Teorema 1.** Sean \(R\ge2\) y un intervalo de L enteros consecutivos contenido en \(\mathcal D\). Para \(m<n\) en el intervalo escribimos
\[
 V(m,n)=\prod_{j=m}^{n-1}j,\qquad
 w(m,n)=\#\{q\in\mathcal Q:q\mid V(m,n)-1\}.
\]
Se tiene uniformemente para Y grande
\[
 \frac1{R^2}\sum_{m<n}w(m,n)^2\ll \frac{L^{13/8}}{\sqrt R}. \tag{3}
\]
Para una selección de filas del intervalo sea \(\nu_{rs}(u,v)\) la multiplicidad del par de etiquetas \((z_m\bmod r,z_m\bmod s)=(u,v)\). Si hay M filas seleccionadas, su energía media satisface
\[
 \frac1{\binom R2}\sum_{r<s}\sum_{u,v}\nu_{rs}(u,v)^2
 \le M+O(L^{13/8}/\sqrt R). \tag{4}
\]
La fórmula sirve también para las etiquetas \(x_{mq}\) en filas de \(\mathcal I\), pues la inversión con signo es biyectiva. La parte fuera de la diagonal suma exactamente \(2\sum_{m<n}\binom{w(m,n)}2\) para los índices seleccionados. Esto da (4) a partir de (3).

### 2.1. Primer momento

Para cada q dividimos el intervalo en bloques de longitud a lo sumo \(\lceil\sqrt L\rceil\). En el conjunto de bloques, los pares dentro del mismo bloque con \(z_m=z_n\bmod q\) y distancia h son a lo sumo h. En efecto, sus inicios distintos son raíces de
\[
 F_h(X)-1,\qquad F_h(X)=\prod_{i=0}^{h-1}(X+i).
\]
La suma de los cuadrados de las multiplicidades por bloque y etiqueta es \(O(L)\), diagonal incluida. Cauchy al reunir los bloques da \(O(L^{3/2})\) por primo. Por tanto
\[
 \sum_{m<n}w(m,n)\ll R L^{3/2},\qquad w(m,n)\ll\min(R,L). \tag{5}
\]
La segunda cota usa \(1<V(m,n)\le (2Y)^L\) y que cada primo contado supera Y.

### 2.2. Repeticiones de un mismo valor entero

Para cada V fijo hay a lo sumo dos puntos \((m,n)\) con \(V(m,n)=V\) en cualquier tramo de abscisas de longitud \(U=\lfloor Y^{1/3}\rfloor\). Supongamos que hay tres. Sus coordenadas se pueden escribir
\[
 (m,n),\quad (m+a,n+b),\quad (m+a+c,n+b+d)
\]
con \(a,c>0,\ a+c\le U\). La igualdad de los productos y \(m<n\) implican \(0<b<a\) y \(0<d<c\), por monotonía de los productos de enteros positivos. Sean \(A_1,A_2\) las medias de \(\log j\) en los tramos consecutivos de longitudes a y c desde m. Definimos \(B_1,B_2\) análogamente desde n con longitudes b y d. Entonces
\[
 b/a=A_1/B_1,\qquad d/c=A_2/B_2.
\]
Al promediar \(\log y-\log x\) sobre todas las parejas de enteros de dos tramos consecutivos, la media de \(y-x\) es la semisuma de las longitudes. Por el teorema del valor medio,
\[
 \frac{a+c}{2(m+U)}\le A_2-A_1\le\frac{a+c}{2m},
 \qquad 0<B_2-B_1\le\frac{b+d}{2n}.
\]
La primera cota inferior supera a la última superior, ya que \(a+c\ge b+d+2\), \(n>m\) y \((b+d)U\le U^2<2m\). Como \(A_1<B_1\), resulta
\[
 U^{-2}\le\frac1{ac}\le\frac dc-\frac ba
 \le\frac{A_2-A_1}{B_2}\ll\frac{U}{Y\log Y}.
\]
Esto es imposible para Y grande. En un cuadrado de lado T cada V aparece, por tanto, \(O(1+T/Y^{1/3})\) veces.

### 2.3. Recuento por niveles de w

Sea \(N_0=\sqrt R\,L^{1/8}\). Los puntos con \(w\le N_0\) aportan a (3) a lo sumo \(O(N_0L^{3/2}/R)\) por (5). En los niveles \(N<w\le2N\) con \(N=2^jN_0,\ j\ge0\), usamos cuadrados de lado
\[
 T=cN^2/R
\]
para una constante positiva c suficientemente pequeña. Si \(T<1\), cada cuadrado contiene a lo sumo un punto y las cotas siguientes siguen siendo válidas. Cuando el nivel no está vacío, \(N\le R\) y \(N\ll L\), luego \(T\ll L\). Se necesitan \(O((L/T)^2)\) cuadrados.

Dentro de cada cuadrado elegimos un representante por valor entero V. Dos representantes distintos comparten \(O(T)\) primos contados por w. En efecto, el cociente de sus productos V se escribe \(A/B\) con A y B productos de a lo sumo \(2T\) factores de tamaño \(\le 2Y\), cancelando los factoriales por los dos extremos. Cada primo compartido divide \(A-B\ne0\) y no divide B.

Si hay k representantes y \(d_q\) cuenta los asociados a q, Cauchy da
\[
 k^2N^2/R\le\sum_q d_q^2\le2kN+O(Tk^2).
\]
La elección de c permite absorber el último sumando. Así \(k\ll R/N\). Incorporando la multiplicidad de la sección 2.2, la contribución del nivel a (3) es
\[
 \ll (L/T)^2\frac RN(1+T/Y^{1/3})\frac{N^2}{R^2}
 \ll \frac{L^2R}{N^3}+\frac{L^2}{NY^{1/3}} .
\]
Cada serie geométrica se acota por un múltiplo constante de su primer término. En \(N=N_0\) el primero es \(L^{13/8}/\sqrt R\) y el segundo es como máximo esa cantidad porque \(L^{1/4}\le Y^{1/3}\). Esto prueba (3).

**Consecuencias sin cambio de etiquetas.** Si \(R\asymp Y/\log Y\), con todas las filas de \(\mathcal I\) la energía media es \(O(Y^{9/8}\sqrt{\log Y})\). Para \(J_{rs}\) pares distintos de etiquetas, Cauchy da \(\sum J_{rs}\ge(\binom R2 M)^2/\sum_{r<s,u,v}\nu_{rs}(u,v)^2\). Por consiguiente,
\[
 \sum_{r<s}\frac{J_{rs}}{rs}\gg\frac{Y^{7/8}}{(\log Y)^{5/2}}. \tag{6}
\]
Es la media de objetivos aditivos \(1+u\) sobre un periodo completo por el teorema chino del resto. En bloques con \(M\asymp L\) y \(L=o(R^{4/5})\), (4) da energía media \(M+o(M)\) y media de etiquetas distintas \(M-o(M)\). La pérdida al deduplicar queda acotada por la energía fuera de la diagonal.

## 3. Una ventana de objetivos multiplicativos

**Teorema 2.** Tomemos todos los primos de \((3Y/2,2Y]\). Para cada \(0<a<1/4\) fijo, con probabilidad \(1-o(1)\) al elegir generadores \(g_q\) independientes y uniformes, se cumple simultáneamente
\[
 Z_g(t)\gg_a Y^{7/8}/\log^5Y
 \qquad(0<|t|\le\exp(Y^a),\ t\in\mathbb Z). \tag{7}
\]
Vale incluso contando solamente filas \(m\equiv3\bmod 6\). La probabilidad se refiere a la elección de las coordenadas. Los factoriales están fijados. La elección puede depender de Y.

### 3.1. Primos y órdenes que se usan en la prueba

Fijamos \(a<b<1/4\). Usamos la subfamilia de primos \(q\equiv3\bmod4\) para los que \(v_q=(q-1)/2\) no tiene factor primo menor que \(Y^b\). Su tamaño es \(R\asymp_b Y/\log^2Y\). En efecto, para d impar libre de cuadrados, \(d\mid v_q\) selecciona junto a \(q\equiv3\bmod4\) una clase reducida módulo \(4d\). El término principal es
\[
 X/\varphi(d),\qquad X=\tfrac12\big(\operatorname{li}(2Y)-\operatorname{li}(3Y/2)\big).
\]
Con \(2b<\theta<1/2\), Bombieri–Vinogradov [2] da suma de errores absolutos \(O_A(Y/\log^A Y)\) hasta \(d\le Y^\theta\). La criba lineal [3] de nivel \(Y^\theta\) y límite \(Y^b\) tiene parámetro \(\theta/b>2\), con función inferior positiva. Su dimensión es uno por Mertens, pues en los primos impares el cociente entre \(1-1/(\ell-1)\) y \(1-1/\ell\) es \(1+O(\ell^{-2})\). El producto de cribado es de orden \(1/\log Y\), lo que prueba la estimación bilateral.

Fijado un t de (7), se descartan para estimar la cota inferior los q con \(\gcd(v_q,t)>1\). Hay \(O_b(Y^a/\log Y)\) primos \(\ell\ge Y^b\) que dividen a t y cada uno afecta a \(O(Y^{1-b})\) columnas por contar múltiplos de \(\ell\) en \(q-1\). La pérdida es \(o(R)\), uniformemente. Para cada q restante
\[
 d_q=\frac{q-1}{\gcd(t,q-1)}\in\{v_q,2v_q\},\qquad
 \varphi(d_q)=(1+o(1))v_q.
\]
En efecto, \(v_q\) es impar con \(O_b(1)\) factores primos, todos grandes. Al elegir un generador uniforme, \(g_q^t\) es uniforme entre los \(\varphi(d_q)\) elementos de orden \(d_q\). Se deduce de la sobreyección de las unidades módulo \(q-1\) sobre las unidades módulo \(d_q\).

### 3.2. Filas disponibles en cada columna

Sea \(\mathcal J=\{m\in\mathcal D:m\equiv3\bmod6\}\subset\mathcal I\) para Y grande. Para cualquier carácter no principal \(\chi\bmod q\),
\[
 \left|\sum_{m\in\mathcal J}\chi(x_{mq})\right|\ll Y^{7/8}. \tag{8}
\]
En la variable \(u=q-m\) promediamos los desplazamientos \(u+6h\) con \(1\le h\le K=\lfloor Y^{1/4}\rfloor\), a coste \(O(K)\) en los extremos. Se cumple \(u+6K<q\). Extraemos \(\chi(u!)\) y por Cauchy extendemos la suma de cuadrados del promedio de \(\chi(\prod_{j=1}^{6h}(u+j))\) al campo completo. Los caracteres se extienden por cero. La diagonal da a lo sumo \(Kq\) antes de dividir por \(K^2\). En cada término cruzado se cancela el prefijo común fuera de \(O(K)\) raíces. Queda un producto de \(6|h-h'|\) factores lineales distintos, o el carácter conjugado aplicado al mismo producto. Weil [4] da \(O(K\sqrt q)\). El resultado es
\(O(K+Y^{1/2}(q/K+K\sqrt q)^{1/2})\), que prueba (8).

Por inversión de Möbius, el indicador del orden d es \(\sum_{e\mid d}\mu(d/e){\bf1}_{x^e=1}\). Cada indicador de subgrupo es un promedio de caracteres, con coeficiente principal \(e/(q-1)\). Por (8) el número de filas de orden \(d_q\) es
\[
 |\mathcal J|\varphi(d_q)/(q-1)+O(\tau(d_q)Y^{7/8})\gg_b Y .
\]
Aquí \(\tau(d_q)=O_b(1)\). Quitamos para esta estimación las etiquetas que aparezcan más de \(C\sqrt Y\) veces en su columna. La sección 2.1 muestra que se pierden \(O(Y/C)\) filas por columna. Fijamos C suficientemente grande para conservar \(\gg_b Y\) filas en cada una.

### 3.3. Productos distintos y concentración simultánea

Para cada pareja r,s formamos el conjunto de aristas \(E_{rs}^*\) de los pares de etiquetas de las filas conservadas en **ambas** columnas. Contamos una sola vez cada arista. Si \(u_m\) es el número de columnas que conservan m, Cauchy da
\[
 \sum_m \binom{u_m}{2}\gg_b YR^2.
\]
Es el recuento de aristas con multiplicidad. La suma de cuadrados de esas multiplicidades es por (4) a lo sumo \(O_b(R^2Y^{9/8}\log Y)\). Aplicando Cauchy a todas las parejas a la vez,
\[
 \sum_{r<s}|E^*_{rs}|\gg_b R^2Y^{7/8}/\log Y.
\]
Sea \(I_{rs}={\bf1}_{(g_r^t,g_s^t)\in E_{rs}^*}\). Por independencia entre columnas, \(X=\sum I_{rs}\le Z_g(t)\) tiene media
\[
 \mu=\sum_{r<s}\frac{|E^*_{rs}|}{\varphi(d_r)\varphi(d_s)}
 \gg_b Y^{7/8}/\log^5Y. \tag{9}
\]
Condicionando el objetivo en cualquiera de los dos extremos, la probabilidad de una arista es a lo sumo \(p=C_b/\sqrt Y\) por el recorte de multiplicidades.

Para manejar la dependencia, elegimos antes del sorteo una bipartición de columnas cuya suma cruzada \(X_0\) tenga media \(\mu_0\ge\mu/2\). Existe por la media de particiones equiprobables. Revelamos primero los objetivos izquierdos. Escribimos \(B=C'_b\sqrt Y\ge Rp\). La media condicional \(H=\mathbb E(X_0\mid\text{izquierda})\) es suma de variables independientes en \([0,B]\), una por extremo izquierdo. Por la cota multiplicativa de Chernoff, \(\Pr(H<\mu_0/2)\le\exp(-c\mu_0/B)\).

Para cada s derecho y cada posible objetivo v, el número \(D_s(v)\) de vecinos izquierdos alcanzados es suma de indicadores independientes de media total \(\le B\). Así, salvo probabilidad \(O(Y^2\exp(-cB))\), todos son \(\le 3B\) por una unión sobre s y v. Para esas realizaciones izquierdas, \(X_0=\sum_s D_s(g_s^t)\) es condicionalmente suma de variables independientes en \([0,3B]\) de media total H. Otra aplicación de Chernoff da
\[
 \Pr(X<\mu/8)\ll \exp(-c\mu/B)+Y^2\exp(-cB).
\]
Las dos cotas de Chernoff usadas se obtienen escalando a \([0,1]\) y aplicando Markov a la exponencial, con \(e^{\lambda x}\le1+x(e^\lambda-1)\) en ese intervalo.

Como \(\mu/B\gg_b Y^{3/8}/\log^5Y\), la unión sobre todos los t de (7) tiene probabilidad de fallo \(o(1)\). Los descartes y las biparticiones pueden depender de t. La misma realización de los generadores sirve para todos los t de la ventana. Esto completa la prueba.

### 3.4. Por qué el cero queda fuera

En cero se tiene \(d_q=1\) en todas las columnas. El término principal de la sección 3.2 es entonces de orden constante por columna y (8) permite un error mucho mayor. Además el objetivo ha dejado de ser aleatorio.

Hay una obstrucción exacta. Para constantes \(c_q\ne0\) arbitrarias, reemplacemos \(x_{mq}\) por \(c_qx_{mq}\). Se conservan
\[
 \frac{x_{mq}}{x_{nq}}=V(m,n)\pmod q\quad(m<n,\ m,n\in\mathcal I),
\]
las multiplicidades salvo renombrar las etiquetas, y el módulo de cada suma de caracteres ordinarios, tanto individual como conjunta. El argumento de (7) funciona íntegro con cualquier elección fija de estas constantes.

Como \(|\mathcal I|<q-1\), en cada columna hay alguna etiqueta ausente. Si se toma como \(c_q\) su inversa, el nuevo recuento en cero es nulo. Si se toma la inversa de la etiqueta de una misma fila \(m_0\) en todas las columnas, vale \(\binom{|\mathcal Q|}{2}\). Incluso se pueden usar los mismos generadores para que (7) valga en ambos controles y en los datos originales, por unión de tres sucesos de probabilidad de fallo \(o(1)\). Los controles alteran el valor inicial impuesto por Wilson. No son contraejemplos al problema de Erdős. Prueban que la recurrencia de cocientes y la abundancia fuera del cero son insuficientes para la inferencia buscada.

## 4. Un momento que detecta el residuo exacto

En esta sección no se usan las restricciones de la criba. Se trabaja con dos primos suficientemente grandes y con el grafo simple
\[
 E=E_{rs}=\{(x_{mr},x_{ms}):m\in\mathcal I\},\quad
 J=|E|,\quad b={\bf1}_{(1,1)\in E}.
\]
Hay dos copias de la etiqueta 1, una por cada lado. Sea P el número de aristas \((x,y)\) con \(x,y\ne1\) para las que \((1,y),(x,1)\in E\). Sea C el número de rectángulos completos, contando una vez cada elección de dos vértices distintos a cada lado.

### 4.1. Construcción a partir de caracteres de orden máximo

Para \(Q=q-1\) y cada primo \(\ell\mid Q\) elíjase \(b_\ell\) de orden \(\ell\). Sobre todos los caracteres del grupo multiplicativo definimos
\[
 w_q(\chi)=Q^{-1}\prod_{\ell\mid Q,\ \ell\ {\rm primo}}
             (1-\operatorname{Re}\chi(b_\ell)).
\]
Es no negativa y su soporte consiste exactamente en los caracteres de orden Q. En el grupo cíclico la restricción a cada subgrupo de orden primo debe ser no trivial para que el núcleo sea trivial. Al expandir y aplicar ortogonalidad, el núcleo \(K_q(u)=\sum_\chi w_q(\chi)\chi(u)\) se anula fuera de
\[
 B_q=\left\{\prod_\ell b_\ell^{e_\ell}:e_\ell\in\{-1,0,1\}\right\},
 \qquad |B_q|\le3^{\omega(Q)}=q^{o(1)}.
\]
Aquí \(\omega(Q)!\le Q\). Por los órdenes coprimos, el único producto que da 1 usa todos los exponentes nulos, también cuando aparece \(\ell=2\). Por ello \(K_q(1)=1\) y w es una ley de probabilidad.

Tomamos \(P_0(X)=X\) y cuatro polinomios
\[
 P_i(X)=1+a_i(X-1)+b_i'(X-1)^2\quad (1\le i\le4)
\]
de grado dos sin raíces en el cuerpo. Con cinco caracteres independientes de ley \(w_q\) sea
\[
 f_q(x)=\prod_{i=0}^4\chi_i(P_i(x)).
\]
Es un producto de evaluaciones de caracteres de orden máximo. La función resultante en x no tiene por qué ser multiplicativa.

**Lema.** Para q suficientemente grande se pueden elegir los cuatro polinomios antes de conocer las etiquetas de modo que, para todas las listas de elementos no nulos con longitud total a lo sumo cuatro,
\[
 \mathbb E\prod_j f_q(x_j)\prod_k\overline{f_q(y_k)}
 ={\bf1}\{\text{las listas coinciden como multiconjuntos tras borrar los unos}\}.
 \tag{10}
\]

**Prueba.** Después de borrar los unos y cancelar entradas iguales, queda o bien la identidad o bien dos listas disjuntas de longitud total entre uno y cuatro. Para que la esperanza sea no nula todos los cocientes de productos de valores de \(P_i\) deben estar en \(B_q\). Con \(P_0=X\) quedan \(O(q^3|B_q|)\) listas reducidas posibles, ya que el cociente y todas las posiciones menos una determinan la última.

Para cada lista reducida no vacía, exigir que el cociente para \(P_i\) sea un c dado de \(B_q\) impone un polinomio no nulo de grado total a lo sumo cuatro en los dos coeficientes. En efecto, los factores lineales \(1+a(x-1)+b'(x-1)^2\) en esas variables para etiquetas \(x\ne1\) distintas son no asociados. Se aplica factorización única, incluso con repeticiones. Hay como máximo \(4q\) ceros por la cota elemental para polinomios en dos variables, frente a \(\asymp q^2\) elecciones con discriminante no cuadrado. Para cuatro elecciones independientes, la probabilidad de que sobreviva alguna lista no vacía es
\(O(q^3|B_q|(|B_q|/q)^4)=O(|B_q|^5/q)=o(1)\).
Con listas vacías la esperanza es 1, pues \(f_q(1)=1\). Esto demuestra (10).

### 4.2. Identidad exacta

Con sorteos independientes en ambos lados pongamos \(T=\sum_{(x,y)\in E} f_r(x)f_s(y)\). Entonces
\[
\begin{aligned}
 \mathbb ET=\mathbb E T^2&=b,\qquad \mathbb E|T|^2=J,\\
 \mathbb E|T|^4&=2J^2-J+8C\le4J^2,\\
 \mathbb E[(\operatorname{Re}T)^4]-\mathbb E[(\operatorname{Im}T)^4]
 &=\mathbb E[T^3\overline T]=(3J-2+6P)b. \tag{11}
\end{aligned}
\]
En los momentos con el mismo número de factores y conjugados, (10) equivale a la coincidencia de las listas completas en cada lado, contando los unos. Para el cuarto absoluto se pueden permutar las dos aristas, dando \(2J^2-J\), o intercambiar sus extremos de un solo lado si hay un rectángulo. Son ocho posibilidades adicionales por rectángulo. Los pares ordenados de aristas opuestas dan \(4C\le J(J-1)\).

Para el momento restante escribimos \(T=b+W\), retirando la posible arista central. Por (10) se tiene \(\mathbb EW^j=0\) para \(1\le j\le4\), \(\mathbb E|W|^2=J-b\), \(\mathbb EW^2\overline W=2P\) y \(\mathbb EW^3\overline W=0\). En el tercer momento, las dos aristas directas tienen que ser \((1,y),(x,1)\) en uno de los dos órdenes y la conjugada \((x,y)\). En el cuarto mixto tres aristas no centrales aportan al menos tres extremos distintos de 1 contados con multiplicidad. La arista conjugada aporta a lo sumo dos. La expansión da (11), usando \(\operatorname{Re}(T^3\overline T)=(\operatorname{Re}T)^4-(\operatorname{Im}T)^4\).

Para \(J_{rs}\ge1\) escribimos \(\Delta_{rs}\) para la diferencia de cuartos momentos en (11). Como \(0\le P\le J\), se deduce
\[
 N_{\mathcal Q}(Y)\le
 \sum_{r<s}\frac{\Delta_{rs}}{J_{rs}}
 \le9N_{\mathcal Q}(Y). \tag{12}
\]
Esto elimina pérdidas por repetición. Es una identidad de detección, sin ganancia automática en el recuento. Los controles de la sección 3.4 conservan los dos momentos absolutos de (11), pues preservan J y C. Una cota inferior para la suma de (12) tendría que distinguir los factoriales con su normalización auténtica. Ni (7) ni la positividad de cada sumando proporcionan esa cota.

## 5. Momentos de los caracteres ordinarios sin los polinomios auxiliares

**Teorema 3.** Si \(R\asymp Y/\log Y\), elegimos uniformemente una pareja \(r<s\) de la familia y después caracteres independientes uniformes entre todos los de r y s, incluidos los principales. Para \(S=\sum_{m\in\mathcal I}\chi(x_{mr})\psi(x_{ms})\),
\[
 \mathbb E|S|^2\ll Y^{9/8}\sqrt{\log Y},\qquad
 \mathbb E|S|^4\ll Y^{43/16}\log Y. \tag{13}
\]
Si los caracteres se eligen uniformemente entre los de orden máximo, se mantienen los exponentes con un factor adicional \(Y^{o(1)}\). Basta dominar cada media de términos no negativos por la media completa multiplicada por \((r-1)(s-1)/(\varphi(r-1)\varphi(s-1))\le2^{\omega(r-1)+\omega(s-1)}\).

**Demostración.** En los momentos absolutos podemos cambiar \(x_{mq}\) por \(z_m\bmod q\) por inversión y conjugación. Por ortogonalidad se cuentan soluciones con contribuciones no negativas, de modo que podemos ampliar los índices a toda \(\mathcal D\). Denotamos por \(S_0\) la suma ampliada. La primera cota sigue de (4).

Sea \(H=\lfloor Y^{7/16}\rfloor\) y partamos \(\mathcal D\) en bloques de H enteros, salvo posiblemente el último. Cauchy entre bloques y expansión dentro de cada bloque dan
\[
 |S_0|^2\ll(Y/H)(Y+2|V|),\qquad
 V=\sum_{\substack{h>0,\ m,m+h\\ \text{en el mismo bloque}}}
      \chi(F_h(m))\psi(F_h(m)).
\]
Multiplicando por \(|S_0|^2\), tomando medias y usando Cauchy en el término mixto, se absorbe la mitad del cuarto momento y queda
\[
 \mathbb E|S_0|^4\ll (Y^2/H)\mathbb E|S_0|^2+
                   (Y/H)^2\mathbb E|V|^2. \tag{14}
\]
El último segundo momento cuenta \(F_h(m)\equiv F_k(n)\) a la vez módulo r y s, promediando sobre los primos. Distinguimos las igualdades enteras.

**Igualdades enteras.** Si \(h=k\), hay \(O(YH)\) soluciones en total por monotonía. Para \(h>k\) fijos hay \(O(Y^{2/3})\). Para verlo, sea \(f_j(u)=j^{-1}\sum_{i=0}^{j-1}\log(u+i)\). La gráfica que se estudia es \(k f_k(n)=h f_h(m)\) en el cuadrado \([Y,3Y/2]^2\). Por monotonía su dominio es un intervalo. Si no está vacío, \(h/k\le\log(2Y)/\log Y\). De
\[
 f_j'(u)=1/u+O(H/Y^2),\qquad f_j''(u)=-1/u^2+O(H/Y^3)
\]
se obtiene \(n'\asymp1\) y
\[
 \frac{n''}{(n')^2}
 =\frac kh f_k'(n)\frac{f_h''(m)}{f_h'(m)^2}
   -\frac{f_k''(n)}{f_k'(n)}
 =\frac{1-k/h}{n}+O(H/Y^2).
\]
El término principal es \(\gg 1/(YH)\), por lo que \(0<n''\ll1/Y\) dado que \(H^2=o(Y)\). En un tramo de abscisas de longitud \(\delta Y^{1/3}\), tres puntos enteros tendrían por convexidad área triangular positiva y, por Taylor, \(O(\delta^3)\). Con \(\delta>0\) suficientemente pequeño sería menor que \(1/2\), imposible para puntos enteros. Particionando y usando simetría para \(h<k\), el total de igualdades es \(O(YH+H^2Y^{2/3})\).

**Congruencias con diferencia entera no nula.** Fijado r, para cada \(1\le h,k\le H\), el número de puntos de la curva \(F_h(X)=F_k(Z)\) sobre \(\mathbb F_r\) es
\[
 \ll \gcd(h,k)Y+H^{4/3}Y^{2/3}. \tag{15}
\]
En efecto, con pesos \((k,h)\) la parte superior es \(X^h-Z^k\). Sobre la clausura algebraica se descompone en \(\gcd(h,k)\) binomios irreducibles distintos. Una vez dividido por el máximo común divisor, los dos exponentes son coprimos. En el anillo de Laurent un cambio monomial unimodular convierte cada binomio, salvo una unidad, en una variable menos una constante. Ninguna de las dos variables divide el binomio original. Como las partes superiores se multiplican, el número de componentes geométricas de la curva es a lo sumo \(\gcd(h,k)\), y la suma de sus grados ordinarios es a lo sumo H.

Para una componente absolutamente irreducible definida sobre \(\mathbb F_r\) de grado \(d\le r^{1/4}\), la cota de Weil para curvas da \(O(r)\) puntos [5]. Basta aplicarla a la normalización de género \(\le(d-1)(d-2)/2\) y añadir los \(O(d^2)\) puntos singulares por Bézout [6] con una derivada no nula. Para \(r^{1/4}<d<r\) usamos el teorema (i) de Voloch [7], que da \(4d^{4/3}r^{2/3}\) al ser r primo. Las componentes no definidas sobre el campo base sólo aportan puntos racionales en las intersecciones con sus conjugadas distintas por Frobenius, en total \(O(H^2)\) por Bézout. Sumando y usando \(\sum d^{4/3}\le H^{4/3}\) resulta (15).

Como los índices recorren intervalos más cortos que r, la cota de puntos sirve para los enteros buscados. Si la diferencia es no nula, por tamaño tiene \(O(H)\) divisores primos mayores que Y. Así, fijado r y una solución módulo r, sólo una fracción \(O(H/R)\) de los otros primos puede servir como s. Se pueden usar parejas ordenadas de primos por simetría. De \(\sum_{h,k\le H}\gcd(h,k)\le\sum_{d\le H}d\lfloor H/d\rfloor^2\ll H^2\log(2H)\) se concluye
\[
 \mathbb E|V|^2\ll YH+H^2Y^{2/3}
   +\frac HR\big(H^2Y\log(2H)+H^{10/3}Y^{2/3}\big).
\]
Al sustituir en (14) los exponentes máximos son \(2+9/8-7/16=43/16\) y \(5/3+(7/3)(7/16)=43/16\). El término de las igualdades enteras con longitudes distintas aporta \(Y^{8/3}\). Esto prueba (13). Las sumas absolutas de esta sección son invariantes por la operación de la sección 3.4.

## 6. Comprobaciones finitas y alcance

En \(Y=1141\) hay 207 filas de \(\mathcal I\). Para los primos 1787, 1789 y 2281 se comprobaron (10) en los conjuntos de etiquetas usados y (11) por conteo exacto de monomios. Para cada pareja \(J=207,\ C=P=0,\ \mathbb E|T|^4=85\,491\). El único producto auténtico del trío corresponde a \(m=1581\), con \(1787\cdot2281\mid1580!+1\).

| Divisores de las tres columnas, en orden | Parejas con centro | Diferencias \(\Delta\) para las parejas 12, 13, 23 |
|---|---:|---|
| 1, 1, 1 | 1 | 0, 619, 0 |
| 2, 1, 1 | 0 | 0, 0, 0 |
| 1, 1199, 1 | 3 | 619, 619, 619 |

Los controles dividen cada etiqueta por el divisor indicado en su propio cuerpo. El programa en C++ enumera los vectores de exponentes enteros de norma \(\ell^1\le2\) sobre las etiquetas distintas de 1. Para cada par de vectores distintos comprueba que al menos una evaluación de su cociente no pertenece a \(B_q\). Esto basta para (10), pues todo vector no nulo de norma a lo sumo cuatro es diferencia de dos de los enumerados. El fichero de salida da los coeficientes y las parejas que quedan por separar tras cada factor. Las semillas se seleccionaron por ensayo. En estas columnas bastaron cinco factores. También se ensayó el grupo completo para \(q=97,193,257\), usando respectivamente ocho, seis y cinco factores en las ejecuciones registradas. El programa Python verifica los parámetros, la recurrencia y las identidades de momentos por conteo formal, e incluye grafos con caminos y rectángulos.

En \(Y=3626\) se contrastó (4) por dos recuentos en 696 filas. Con los 209 primos del intervalo hay 21 736 parejas, 119 colisiones de dos filas distintas sin ordenar y una suma de energías de 15 128 494. Se verificó también la familia de la nota previa definida por \(L_q=P^+(q-1)\) y \(Y^{0.04}\le(q-1)/L_q\le Y^{0.505}<L_q\). En ese caso hay 115 primos y 44 colisiones. Dentro de ella, el trío 5483, 5861, 6719 da uno, cero y tres aciertos al dividir por las ternas \((1,1,1),(1,2,1),(1933,1,1)\). La pareja auténtica de ese trío divide \(5438!+1\).

La comprobación de (1) con el menor generador por columna y \(1\le |t|\le250\) encontró 348 valores sin aciertos entre los 500 para la familia de 209 primos. La escala finita y la elección determinista no están cubiertas por una garantía efectiva de (7). No se extrapolaron estos datos.

**Punto pendiente.** El teorema 2 usa objetivos de orden grande, mientras que el centro tiene orden uno. Para avanzar por esta vía haría falta una estimación con el valor inicial de Wilson que diera, en escalas no acotadas, una cota inferior de potencia para (12). No se ha refutado la conjetura.

## Referencias

1. [Erdős Problem a Day, informe del problema 1073](https://erdosproblemaday.com/report/1073).
2. [Encyclopedia of Mathematics, Bombieri prime number theorem](https://encyclopediaofmath.org/wiki/Bombieri_prime_number_theorem).
3. J. Friedlander y H. Iwaniec, *Opera de Cribro*, teorema 11.12. Véase también el [enunciado de la criba lineal, teorema 2 de T. Tao](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/).
4. R. Lidl y H. Niederreiter, *Finite Fields*, teorema 5.41. Véase la [formulación del teorema 5 sobre caracteres multiplicativos](https://page.mi.fu-berlin.de/szabo/PDF/SubgraphsPNG.pdf#page=35).
5. Y. Aubry y M. Perret, [Coverings of singular curves over finite fields](https://www.i2m.univ-amu.fr/perso/yves.aubry/ManuscriptaMathematica1995.pdf), introducción y cota de Weil.
6. J. S. Milne, [Elliptic Curves](https://jmilne.org/math/Books/ectext6.pdf#page=21), teorema 1.18 de Bézout.
7. J. F. Voloch, [On the number of values taken by a polynomial over a finite field](https://www.math.canterbury.ac.nz/~f.voloch/Pdfs/AA1989values.pdf#page=2), *Acta Arithmetica* 52 (1989), p. 198, teorema (i).
