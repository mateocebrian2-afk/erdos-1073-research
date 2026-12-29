# Erdős 1073 · Tamaño de los divisores del producto de impares

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, redactó el texto y ejecutó las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

## 1. Qué se ha conseguido

Sean
\[
 M_h=\prod_{j=1}^h(2j-1),\qquad D_h=M_h^2+(-4)^h.
\]
Consideramos factores primos **no triviales** \(q>2h+1\) de \(D_h\). Los llamaremos compatibles con la reflexión de Wilson cuando \(q\equiv2h+1\bmod4\). Escribimos
\[
 u=\frac{q+1}{2}-h,\qquad v=\frac{q+1}{2}+h.
\]
La compatibilidad equivale a que u y v sean impares. Para q compatible, si ambos son primos, uno de ellos, digamos p, satisface \(pq\mid(p-1)!+1\). También basta que sea primo el extremo que tiene factorial igual a \(-1\) módulo q. Sea \(A(x)\) el número de compuestos menores que x que dividen algún \(n!+1\) [1]. Usamos logaritmos naturales.

**Teorema A.** Para todo \(C>4\) fijo hay infinitos h con un divisor primo compatible que satisface
\[
 \boxed{2h+1<q<2h+C\,\frac{h}{\log h}.} \tag{1}
\]
Más precisamente, si \(Q_C(X)\) cuenta los primos distintos \(q\le X\) que dividen \(D_h\), son compatibles y cumplen (1) para algún \(h\ge3\), entonces
\[
 \liminf_{X\to\infty}
 \frac{Q_C(X)\log\log X}{\log X}\ge1-\frac4C.
 \tag{2}
\]
Si se admite también la otra paridad, se obtiene la constante \(C>8/3\) para la infinitud. Para cualquier par compatible con h grande hay además una restricción por el lado opuesto,
\[
 q-2h\ge(2-o(1))\frac{\log h}{\log\log h}. \tag{3}
\]

**Teorema B.** Entre los primos \(P<p\le2P\), una proporción al menos \(3/5-o(1)\) admite un primo \(q>p\) y un entero h tales que
\[
 pq\mid(p-1)!+1,\quad q\mid D_h,\quad q\equiv2h+1\pmod4,
 \quad 2h+1<q\ll h(\log h)^8. \tag{4}
\]
El producto es genuino y p es uno de los extremos. La variable que se controla en el recuento es p. La prueba permite que h y q sean de tamaño factorial en p. Para cada \(B>1\) fijo, al sustituir la última cota de (4) por \(2h+1<q\le h^B\), obtenemos al menos \((1-o(1))\log X/(\log\log X)^2\) productos distintos \(pq<X\). Véase la sección 6.

**Teorema C.** Se puede asignar a todos salvo \(o(N)\) índices \(h\le N\) un primo distinto \(q_h>2N+1\) que divide \(D_h\). Para los h impares se pueden asignar dos, uno a cada uno de \(M_h+2^h\) y \(M_h-2^h\), con todos los primos elegidos distintos, tras excluir \(o(N)\) índices. La asignación para h par da primos compatibles. Para h impar no se controla la clase de los primos módulo cuatro.

Los teoremas A y C usan una extensión del método de separación de órdenes de Taylor de convariance [2], desarrollado también por Gómez Estévez [3]. Se aporta la demostración para las dos familias con ambos signos, incluida la separación de términos de tamaños distintos que pueden coincidir en un mismo nivel. Esos trabajos son prepublicaciones. El teorema B sigue una vía diferente y usa una cota de Yu [4].

**Alcance.** Los parámetros en los tres resultados son diferentes. Ni (2) ni (4) prueban una potencia positiva de X de productos válidos de tamaño \(\le X\). Las comprobaciones de la sección 7 alcanzan una proporción positiva de índices con divisores pequeños en ventanas finitas. El problema de Erdős sigue abierto en esta investigación.

## 2. La reflexión en los dos sentidos

Sea q impar primo, \(b=(q-1)/2\) y \(1\le h<b\). Pongamos \(k=b-h\). Por Wilson, \((b!)^2\equiv(-1)^{b+1}\) y
\[
 b!\equiv k!(-1)^h M_h/2^h\pmod q.
\]
Todos los factores son invertibles. Al elevar al cuadrado obtenemos
\[
 \boxed{q\mid D_h\quad\Longleftrightarrow\quad (k!)^2\equiv(-1)^k\pmod q.} \tag{5}
\]
La compatibilidad equivale a k par. En ese caso \(k!\equiv\pm1\) y \((q-1-k)!\equiv\mp1\). Los extremos son \(k+1\) y \(q-k\). Si el extremo del signo negativo es primo, Wilson en ese extremo da (4) en lo relativo a la divisibilidad por el producto.

Para k par positivo tenemos \(k\ge2\), así que \(q\le k!+1\). Por tanto \(k\ge(1-o(1))\log q/\log\log q\) por Stirling. Esto da (3) por \(q-2h=2k+1\). El primo \(q=2h+1\) correspondería a \(k=0\) y se excluye siempre.

## 3. Un extremo primo y el tamaño de la separación respecto a \(2p\)

Demostramos el teorema B. Escribimos \(L=\log P,\ W=P/L^8\), y \(F_p=(p-1)!+1\). Todos los factores primos de \(F_p\) son \(\ge p\) y p es uno de ellos. Llamemos excepcional a un primo \(p\in(P,2P]\) si **todos** los divisores primos \(q>p\) de \(F_p\) cumplen
\[
 |q-2p+1|<2W.
\]
Se incluye provisionalmente el caso en que no exista tal divisor.

### 3.1. Una valoración máxima por primo

Por cada q de estas filas con \(q>p\), escogemos una fila excepcional en la que alcance la mayor valoración, deshaciendo empates arbitrariamente. Sea \(k_p\) el número de primos elegidos en la fila p. Como todos pertenecen a \((2P-2W-1,4P+2W]\), el teorema de los números primos da
\[
 \sum_p k_p\le(2+o(1))P/L. \tag{6}
\]
Separamos en cada fila
\[
 F_p=p^a q_1^{e_1}\cdots q_{k_p}^{e_{k_p}}R_p,
\]
donde sólo aparecen de forma explícita los q elegidos para ella. El producto residual \(R_p\) contiene las demás potencias completas.

Para q fijo, ordenemos las valoraciones positivas en orden decreciente. Entre las j primeras filas, con \(j\ge2\), hay dos \(p_1<p_2\) a distancia \(\le 2W/(j-1)\), pues están en un intervalo de longitud \(2W\). Si e es la j-ésima valoración,
\[
 q^e\mid\prod_{i=p_1}^{p_2-1} i-1.
\]
Se deduce de los dos factoriales congruentes con \(-1\) módulo \(q^e\). El entero es positivo, de modo que \(e\log q\ll WL/(j-1)\). El peso para q después de retirar la primera fila es \(O(WL^2)\). Sumando por (6),
\[
 \sum_{p\ \mathrm{excepcional}}\log R_p\ll PWL=P^2/L^7. \tag{7}
\]

### 3.2. La valoración en 2 impide que el resto sea demasiado pequeño

Para \(k=k_p\le4\) afirmamos que
\[
 \log R_p\gg \frac{P}{L^{k+1}(\log L)^2}. \tag{8}
\]
Por un lado, \(\Xi=v_2(F_p-1)=v_2((p-1)!)>P/2\) para P grande. Los exponentes de \(F_p\) son \(\le3P\) por tamaño.

Detallamos la aplicación de Yu [4, pp. 241–242]. Para una cantidad fija \(d\ge2\) de bases racionales positivas impares \(a_i>1\), exponentes enteros positivos \(b_i\) y \(B=\max(3,b_1,\ldots,b_d)\), tomamos alturas crecientes en sentido amplio \(H_i\ge\max(1,\log a_i)\), reordenando los factores si hace falta. En el caso racional con primo 2, la primera desigualdad implica
\[
 v_2\left(\prod_i a_i^{b_i}-1\right)
 \ll_d \left(\prod_i H_i\right)\log(10d H_d)\log B .
\]
Si \(b_d=1\), la valoración en 2 de ese exponente es mínima. La segunda desigualdad de la misma página, con \(\delta=1/10\), permite tomar
\[
 \Phi=C_d\left(\prod_i H_i\right)\log(10dH_{d-1}),\qquad
 \Xi<\max\left(\Phi\log(10\Phi/H_d),\,B/10\right).
\]
Aquí \(C_d\) se escoge suficientemente grande en función del número de bases. El grado del cuerpo es uno. Ningún producto usado vale 1.

Si \(R_p=1\) y \(k\ge1\), la primera desigualdad con todas las alturas \(O(L)\) contradice \(\Xi>P/2\). Si \(R_p=1,k=0\), la identidad elemental para \(v_2(p^a-1)\) da \(O(\log P)\). En efecto, para a impar basta \(v_2(p-1)\) y para a par se obtiene \(v_2(p-1)+v_2(p+1)+v_2(a)-1\) por cuadrados sucesivos.

Así \(R_p>1\). Lo ponemos como última base con exponente 1, tomando \(H_1=\cdots=H_{d-1}=2L\), \(H_d=\max(2L,\log R_p)\) y \(d=k+2\). Dado que \(B/10\le3P/10\), tiene que regir el primer término del máximo. Usamos \(\Phi/H_d\ll L^{k+1}\log L\) para obtener
\[
 P\ll H_d L^{k+1}(\log L)^2.
\]
El límite inferior resultante para \(H_d\) supera \(2L\), lo que prueba (8).

### 3.3. Recuento de filas

Por (7) y (8), las excepcionales con \(k_p\le4\) son \(O(P(\log L)^2/L^2)=o(P/L)\). Las restantes consumen al menos cinco elecciones cada una. Por (6) su número es a lo sumo \((2/5+o(1))P/L\). Quedan al menos \((3/5-o(1))P/L\) primos con algún divisor \(q>p\) para el que
\(h=|(q-1)/2-(p-1)|\ge W\).

Los índices \(p-1\) y \(q-p\) son pares positivos, y el menor es \(b-h\). Por Wilson sus factoriales son \(-1\) y 1 módulo q, respectivamente. Esto da (5), \(q>2h+1\) y la compatibilidad. Además \(q\le2h+4P\). De \(h\ge P/L^8\) se deduce \(\log h\ge L-8\log L\), luego \(q\ll h(\log h)^8\). El factor menor p distingue todos los productos. Así se demuestra el teorema B.

La misma cuenta, con \(W=P/L^{K+4}\) para K entero fijo positivo y con \(k_p\le K\) en (8), da una proporción al menos \(1-2/(K+1)-o(1)\) y \(q\ll_K h(\log h)^{K+4}\). Se puede hacer la proporción tan próxima a uno como se desee a costa de aumentar el exponente logarítmico.

## 4. Asignación simultánea de divisores distintos

Usamos por separado las dos filas del cuadro siguiente. El entero n recorre \(3\le n\le N\).

| Familia | \(x_n\) | Dos enteros cuando corresponden ambos signos | Un entero en la otra paridad |
|---|---|---|---|
| Factoriales | \(1/n!\) | \(n!+1,\ n!-1\) para n par | \((n!)^2+1\) para n impar |
| Productos de impares | \(2^n/M_n\) | \(M_n+2^n,\ M_n-2^n\) para n impar | \(M_n^2+4^n\) para n par |

**Lema de asignación.** En cada familia, tomados todos los enteros de sus dos columnas de la derecha como posiciones separadas, se puede asignar a todos salvo \(o(N)\) de ellos un divisor primo \(>2N+1\), sin repetir primos en la familia. En particular se cubren \((3/2-o(1))N\) posiciones.

El argumento siguiente adapta el procedimiento de [2,3]. La dificultad al mirar los signos simultáneamente es que los términos de primer orden pueden cancelarse dentro de una fila. Para evitarlo se separan dos familias de términos, con índices base n y \(2n\).

### 4.1. Separación de dos escalas de magnitud

Escribimos \(L=\log N\), \(f(n)=-\log x_n\). En cada familia se cumple uniformemente para \(\varepsilon N\le n\le N\)
\[
 f(n)=nL+O(N),\qquad f(n+1)-f(n)=\log(n+\gamma),
\]
donde \(\gamma=1\) o \(1/2\), respectivamente. La primera estimación se sigue de Stirling y \(M_n=(2n)!/(2^nn!)\). Se puede tomar constante absoluta en el primer error, pues \(n\log(N/n)=O(N)\).

Fijemos \(0<\varepsilon,\rho<1/10\). Eliminamos los índices menores que \(\varepsilon N\), y después todo m para el cual algún n de \([\varepsilon N,N]\) cumple
\[
 |f(n)-2f(m)|\le\rho L. \tag{9}
\]
Hay \(O(\rho N+N/L)\) de estos m para N grande en función de \(\varepsilon\). En efecto, escribiendo \(n=2m+s\) resulta \(|s|\ll N/L\). Para cada s fijo, el incremento de \(f(2m+s)-2f(m)\) al aumentar m en uno es
\[
 \log\frac{(2m+s+\gamma)(2m+s+1+\gamma)}{(m+\gamma)^2}
 =\log4+o_\varepsilon(1).
\]
En el intervalo admisible el incremento es mayor que 1 para N grande. Por s hay \(O(1+\rho L)\) posibilidades. Entre los índices que quedan, las magnitudes logarítmicas \(f(n),2f(m)\) están separadas por \(\rho L\) incluso si \(n=2m\). Dentro de cada tipo la separación es inmediata por los incrementos de f.

### 4.2. Aislar un único orden de Taylor

Detallamos la selección de niveles de [2,3] para precisar la uniformidad necesaria. Fijamos un entero positivo K y elegimos un primo impar Q tan grande que \(Q\rho>K+3\) y \(Q>10/\varepsilon\). Ponemos \(J=\lceil4Q/\varepsilon\rceil<Q^2\) y \(w=N/\sqrt L\). Se consideran bases enteras \(t\in[\varepsilon N,2N]\), tanto \(t=n\) como \(t=2n\). Un nivel de una colección de bases es un número \(jt\) con \(j\ge1\) entero.

Hay un conjunto U de bases que descarta \(O(\varepsilon N)+o(N)\) de las disponibles y funciona para cualquier subconjunto no vacío S de U. Para tal S existen \(0\le a<b\le2N\) con \(S\cap(a,b)\ne\varnothing\), sin niveles a distancia \(\le Qw\) de Qa ni de Qb, y todos los niveles intermedios tienen \(j=Q\).

Para comprobarlo, elegimos \(\tau>0\) y \(\lambda>0\) tales que
\[
 2\lambda<\{\tau\log(Q/j)\}<\varepsilon/2
 \qquad(1\le j\le J,\ j\ne Q).
\]
En efecto, para cada primo \(\ell\le J\) prescribimos la fase
\(-\sigma\log\ell+(\varepsilon/4){\bf1}_{\ell=Q}\)
con \(\sigma=\varepsilon/(20\log(2J))\). Por factorización única, los logaritmos de los primos son linealmente independientes sobre los racionales. El teorema de aproximación de Kronecker para un parámetro real permite aproximar simultáneamente esas fases módulo uno por \(\tau\log\ell\). Si \(Q\nmid j\), la diferencia prescrita es \(\varepsilon/4-\sigma\log(Q/j)\). Si \(j=Qd\ne Q\), es \(\sigma\log d\), pues \(J<Q^2\). Todas están estrictamente entre cero y \(\varepsilon/2\), con margen fijo al ser finitas.

Para una constante c positiva suficientemente pequeña, si \(|jt-Qm|\le cN\) para bases t,m, entonces \(j\le J\) y \(|\tau\log(jt/(Qm))|<\lambda\). Elegimos una traslación \(\xi\) para que \(\phi(t)=\{\tau\log(t/N)+\xi\}\) sea mayor que \(1-\varepsilon\) en a lo sumo \(2\varepsilon N+O(1)\) bases, por promedio sobre \(\xi\). Quitamos esas bases. Dividimos \([0,2N]\) en un número fijo de intervalos de longitud menor que \(cN/(3Q)\) y quitamos las bases a distancia a lo sumo w de sus extremos. Este segundo descarte cuesta \(O_{\varepsilon,\rho,K}(w)=o(N)\).

Tomamos m en S de fase máxima. Si \(t\in S\) y \(|jt-Qm|\le cN\) con \(j\ne Q\), la diferencia de fases módulo uno está en \((0,\varepsilon)\). No se cruza el extremo 1 por la elección de U. Esto contradice la maximalidad. Sirve como \((a,b)\) el intervalo de la partición que contiene m. Incluso tras ampliar \([Qa,Qb]\) por \(Qw\) a cada lado, queda dentro de la distancia \(cN\) de Qm. Y para \(j=Q\) los extremos quedan libres por la separación respecto a la partición.

Retiramos toda fila n para la que n o \(2n\) no pertenezca a U. Cada base eliminada afecta como máximo a dos filas. En conjunto hemos perdido \(O((\varepsilon+\rho)N)+o(N)\) posiciones. Los parámetros se fijan antes de hacer crecer N.

### 4.3. Independencia para exponentes acotados

Normalizamos los enteros del cuadro dividiendo por el término dominante. Los racionales resultantes son \(1+x_n,1-x_n\) en las filas dobles y \(1+x_n^2\) en las simples. Supongamos que en las posiciones conservadas hay una relación multiplicativa con exponentes enteros de valor absoluto \(\le N^K\). Tomamos dos veces el logaritmo. Si los exponentes de una fila doble son A y B, se obtiene
\[
 (A-B)\log\frac{1+x_n}{1-x_n}+(A+B)\log(1-x_n^2).
\]
Una fila simple aporta \(2A\log(1+x_n^2)\). En el primer logaritmo sólo aparecen los órdenes j impares, con términos \(2x_n^j/j\) de nivel \(jn\). En los otros dos aparecen todos los órdenes, con términos \(-x_n^{2j}/j\) o \((-1)^{j+1}x_n^{2j}/j\), de nivel \(j(2n)\).

Sea S el conjunto de bases de los logaritmos con coeficiente no nulo. Si la relación es no trivial, S no es vacío. Incluso cuando dos expresiones tienen la misma base, se conservan ambos términos en la serie. Tomamos los cortes \(u=Qa,Qb\) de la sección anterior. La suma truncada F de todos los términos de nivel \(\le u\) es racional. Un denominador común es
\[
 D=\lfloor u\rfloor!\ \operatorname{mcm}(1,\ldots,J)\
       \operatorname{mcm}(1,\ldots,2N)^{2J}.
\]
En efecto, para \(jn\le u\) tenemos \((n!)^j\mid (jn)!\), y para \(2jn\le u\) se usa \((n!)^{2j}\mid(2jn)!\). En la segunda familia,
\(M_n/n!=2^{-n}\binom{2n}{n}\).
La valoración en cada primo \(\ell\) del binomio es a lo sumo \(\lfloor\log(2n)/\log\ell\rfloor\) por la fórmula de Legendre. Por ello \(M_n\mid n!\operatorname{mcm}(1,\ldots,2N)\). Los órdenes retenidos no superan J.

Se tiene \(\log D\le uL+O_{\varepsilon,\rho,K}(N)\) por la cota de Chebyshev para el logaritmo del mínimo común múltiplo. Cada primera potencia omitida tiene nivel mayor que \(u+Qw\) y orden a lo sumo \(J+1\). Por la estimación de f, su módulo es a lo sumo
\(\exp(-(u+Qw)L+O_{\varepsilon,\rho,K}(N))\).
Las colas se acotan por una progresión geométrica, con factor total a lo sumo dos por logaritmo. La relación completa vale cero, así que
\[
 |DF|\ll N^{K+1}\exp\big(-QwL+O_{\varepsilon,\rho,K}(N)\big)<1
\]
para N grande. Luego \(F=0\) en ambos cortes.

Al restar las dos truncaciones y multiplicar por Q queda una suma no vacía de términos \(x_n^Q\) o \(x_n^{2Q}\) con coeficientes enteros no nulos de tamaño \(O(N^K)\). Q impar garantiza la presencia de los términos de la primera serie. Por (9) y la separación dentro de cada tipo, el mayor en valor absoluto antes de aplicar coeficientes supera a cualquier otro por un factor \(\ge N^{Q\rho}\). Es único, y la suma de los demás incluso con coeficientes no alcanza su módulo. Esta contradicción prueba la independencia requerida.

### 4.4. De la independencia a la asignación

Para cualquier subconjunto de s posiciones conservadas, sean d los primos distintos \(>2N+1\) que dividen al menos uno de sus enteros. Al elegir exponentes entre cero y \(N^K\) se forman al menos \(N^{Ks}\) productos racionales distintos por la sección anterior. Cada producto queda determinado por sus valoraciones. En primos \(\le2N+1\) hay \(O(N/\log N)\) coordenadas y \(N^{O_K(1)}\) opciones por coordenada, pues cada racional de partida tiene numerador y denominador de logaritmo \(O(N\log N)\). El número de posibilidades es \(\exp(O_K(N))\).

Los primos mayores no aparecen en los denominadores. La suma de sus valoraciones es \(O(N^{K+2})\) por el tamaño de los numeradores. Para \(1\le d\le 2N\) el logaritmo del número de vectores posibles es a lo sumo
\[
 \log\binom{\lceil C N^{K+2}\rceil+d}{d}
 \le (K+1)d\log N+O_K(N),
\]
ya que \(d\log(N/d)=O(N)\) en ese rango. Para \(d=0\) sólo hay un vector y si \(d>2N\) no hay déficit. Así, cuando \(s>d\),
\[
 s-d\le s/(K+1)+O_K(N/\log N).
\]
Por la versión con déficit del teorema de Hall se pueden asignar primos distintos a todas las posiciones salvo el máximo de esos déficits. Basta añadir al grafo ese número de primos ficticios adyacentes a todas las posiciones y aplicar Hall. Contando también los descartes, el déficit relativo tiene límite superior \(O(\varepsilon+\rho+1/(K+1))\). Las constantes de los términos principales son absolutas. Tomamos \(\varepsilon,\rho\) arbitrariamente pequeños y K arbitrariamente grande. Queda demostrado el lema. La segunda familia da el teorema C, pues para h impar \(D_h=(M_h-2^h)(M_h+2^h)\), y para h par todo primo divisor impar es 1 módulo 4.

## 5. Divisores cercanos a la frontera inferior

Aplicamos el lema de asignación a la primera familia, conservando sólo sus índices pares. Hay \(N-O(1)\) posiciones si contamos ambos signos. Para cualquier \(0<c<1\), el teorema de los números primos da a lo sumo \((c+o(1))N\) primos hasta \(cN\log N\). Por tanto quedan al menos \((1-c-o(1))N\) primos distintos q asignados a alguna de las dos expresiones \(n!\pm1\), n par, con
\[
 cN\log N<q\le N!+1.
\]
Pongamos \(h=(q-1)/2-n\). Para N grande, h es positivo y por (5) se obtiene un divisor compatible de \(D_h\). Además
\[
 h\ge (cN\log N-1)/2-N,\qquad
 \frac{(q-2h)\log h}{h}=\frac{(2n+1)\log h}{h}\le4/c+o(1),
\]
por monotonía de \(\log t/t\) para t grande. Dado \(C>4\), escogemos \(4/C<c<1\). Con \(N=\lfloor\log X/\log\log X\rfloor\) se cumple \(N!+1<X\) para X suficientemente grande. Esto da (2) dejando que c descienda a \(4/C\).

El recuento se refiere a primos distintos. También hay \(\gg_C\log\log X\) índices h distintos en la construcción. En efecto, para h fijo los q están en un intervalo de longitud \(2N+1\) por \(q=2h+2n+1\). Brun–Titchmarsh [5] da \(O(N/\log N)\) primos en cada intervalo de esa longitud. En particular, los h no se quedan acotados.

Si se admiten las dos paridades, se toma la familia factorial completa, con \((3/2-o(1))N\) posiciones cubiertas. Para los índices impares el primo asignado divide \((n!)^2+1\), de manera que (5) sigue dando \(q\mid D_h\). Con \(4/C<c<3/2\) quedan \((3/2-c-o(1))N\) primos por encima de \(cN\log N\). Esto da la infinitud para \(C>8/3\), sin asegurar la paridad de Wilson. La cota superior para q es en este caso \((N!)^2+1\).

## 6. Comparación de las dos escalas y un criterio de refutación

Para h par en \((H,2H]\), el teorema C con \(N=\lfloor2H\rfloor\) da \((1/2-o(1))H\) divisores distintos 1 módulo 4, uno por fila cubierta. Para cada \(0<c<1\), al menos \(((1-c)/2-o(1))H\) de las filas pares admiten uno mayor que \(cH\log H\). En efecto, hasta ese límite sólo hay \((c/2+o(1))H\) primos 1 módulo 4 por el teorema de los números primos en progresiones. Esto mejora el recuento anterior de orden \(H/\log H\) sin imponer un máximo para q. No impide que esas mismas filas tengan, además, divisores pequeños.

### 6.1. Productos válidos por debajo de un límite dado

Para \(B>1\) fijo, sea \(G_B(X)\) el número de productos distintos \(pq<X\), con primos \(p<q\), \(pq\mid(p-1)!+1\) y \(h=|p-(q+1)/2|\), tales que \(q\mid D_h\), \(q\equiv 2h+1\pmod4\) y \(2h+1<q\le h^B\). Se tiene
\[
 \liminf_{X\to\infty}\frac{G_B(X)(\log\log X)^2}{\log X}\ge 1. \tag{10}
\]
En efecto, fijemos K grande. En cada intervalo \((P,2P]\) la variante de la sección 3.3 da la proporción \(1-2/(K+1)-o(1)\) como cota inferior. El índice h tiende uniformemente a infinito en esa construcción, de modo que \(q\ll_K h(\log h)^{K+4}\) implica \(q\le h^B\) para P suficientemente grande. Escribamos \(Y=\lfloor\log X/\log\log X\rfloor\). Si \(p\le Y\), entonces \(pq\le (p-1)!+1<X\) para X grande. Sumamos en los J intervalos \((Y/2^j,Y/2^{j-1}]\), \(1\le j\le J\), con J fijo. Cada p aporta un producto diferente. Por el teorema de los números primos, el límite inferior de (10) es al menos \((1-2^{-J})(1-2/(K+1))\). Hacemos crecer J y K después de tomar el límite inferior. La conclusión cuenta productos y admite repeticiones del índice h.

### 6.2. Qué bastaría para obtener una potencia positiva

Sea \(T_B(H)\) el número de **índices distintos** \(H<h\le2H\) con algún primo compatible \(2h+1<q\le h^B\) para el que ambos extremos son primos, con B fijo mayor que uno. Cada índice aporta un producto válido. El producto determina su factor mayor q y el menor p, y a partir de ellos se recupera \(h=|p-(q+1)/2|\). Por tanto
\[
 A((2H)^{2B})\ge T_B(H).
\]
Si \(T_B(H)\ge H^{\eta-o(1)}\) con \(\eta>0\) a lo largo de escalas no acotadas, el exponente superior de A es al menos \(\eta/(2B)\). Para \(q\le 3h\) la misma conclusión da \(\eta/2\) al tomar \(A(36H^2)\). Todas estas implicaciones se mantienen al exigir únicamente que sea primo el extremo p con \((p-1)!\equiv-1\pmod q\). En particular, con \(B=2\) bastarían \(H^{0.004-o(1)}\) índices de este tipo en ventanas no acotadas para alcanzar el exponente 0,001.

Una alternativa a las dos primalidades está en el teorema B. Para cada p, si \(q>p\) es el divisor encontrado, ya se conoce el signo correcto. Para obtener una refutación por esta vía bastaría controlar **h en función de p** en una subfamilia de potencia positiva, por ejemplo \(h\le p^b\) para algún b fijo. En ese caso \(q\le 2h+2p\), lo que proporciona un límite polinómico para el producto. La desigualdad del teorema B va en otra dirección y permite \(h\) de orden exponencial en \(p\log p\).

## 7. Comprobaciones finitas

Se exploraron \(1\le h\le 16\,384\) y primos \(2h+1<q\le2^{28}\). La recurrencia
\[
 U_0=1,\qquad U_h=U_{h-1}\left(h+\frac{q-1}{2}\right)\pmod q
\]
da \(U_h=M_h/2^h\) en el cuerpo finito. Para h impar se comprueba \(U_h=\pm1\). Para h par se comprueba \(U_h^2=-1\), que sólo puede darse si q es 1 módulo 4. En tal caso se calcula una raíz de \(-1\) elevando candidatos a \((q-1)/4\) hasta obtener una raíz distinta de \(\pm1\).

La salida contiene 17 893 parejas \((h,q)\), 16 356 primos distintos y 10 452 índices distintos. Se verificaron la primalidad, la divisibilidad por evaluación de los enteros completos y la multiplicidad exacta de cada factor enumerado. Todas las valoraciones observadas son uno. También se verificaron los pares directamente por cálculo modular de \(M_h^2+(-4)^h\) y se comprobó por segunda enumeración la región \(h\le1024,\ q\le2^{20}\). No se supone primo el cofactor que queda después de extraer los divisores encontrados.

De las 17 893 parejas, 11 964 cumplen la compatibilidad. De ellas 406 tienen los dos extremos primos, correspondientes a 397 índices h distintos. En 363 de las 406 se cumple \(q\le h^2\). El programa de productos calculó los dos factoriales módulo q y volvió a comprobar módulo p el correspondiente al extremo elegido. Así certificó 406 productos distintos. De ellos, 336 ya estaban en directos.tsv de la nota [6].

**Comprobación del signo.** Hay 3 595 parejas compatibles con al menos un extremo primo. Se calculó \((u-1)!\) módulo q para todas ellas. El signo negativo corresponde a u si el resultado es \(-1\), y a v en caso contrario. Si ese extremo p es primo se verificó directamente \((p-1)!\equiv-1\) tanto módulo p como módulo q. Se obtienen 1 950 productos distintos, incluidos los 406 anteriores, en 1 833 índices h. Se cuentan 986 con \(p=u\) y 964 con \(p=v\). En 1 711 productos se cumple \(q\le h^2\). Al cotejar los 1 950 productos con los 33 922 de directos.tsv, hay 1 509 coincidencias y 441 incorporaciones con \(q>2^{22}\). La unión de estas dos listas cuenta 34 363 productos distintos, todos menores que \(2^{56}\).

| Cota para q | Índices con algún divisor | Índices con divisor compatible | Primos compatibles distintos | Parejas con ambos extremos primos | Parejas con p primo y signo correcto |
|---|---:|---:|---:|---:|---:|
| \(3h\) | 483 | 327 | 311 | 19 | 83 |
| \(4h\) | 789 | 519 | 495 | 38 | 133 |
| \(8h\) | 1 450 | 990 | 984 | 59 | 239 |
| \(h^{3/2}\) | 3 215 | 2 359 | 2 654 | 100 | 495 |
| \(h^2\) | 4 759 | 3 745 | 4 917 | 138 | 756 |

La tabla anterior se refiere al último bloque \(8192<h\le16\,384\). El límite inferior es siempre \(q>2h+1\). Por ejemplo, aunque al menos 4 759 de esos índices admiten un divisor hasta \(h^2\), el peso observado de los divisores enumerados hasta ese corte, medido por la suma de \(v_q(D_h)\log q\) dividida por la suma de \(\log D_h\) en el bloque, es aproximadamente \(0.0000571\). Un pequeño peso logarítmico puede corresponder a numerosos índices.

**Ventanas reales.** Para todo \(1024\le H\le8192\), se obtienen las siguientes cotas inferiores para el número de índices distintos en \((H,2H]\).

| Cota para q | Con divisor compatible | Con ambos extremos primos | Con p primo y signo correcto |
|---|---:|---:|---:|
| \(3h\) | \(0.0333H\) | \(0.0022H\) | \(0.0061H\) |
| \(4h\) | \(0.0621H\) | \(0.0042H\) | \(0.0138H\) |
| \(8h\) | \(0.1195H\) | \(0.0062H\) | \(0.0275H\) |
| \(h^{3/2}\) | \(0.2720H\) | \(0.0110H\) | \(0.0580H\) |
| \(h^2\) | \(0.4509H\) | \(0.0163H\) | \(0.0876H\) |

La última columna incluye los casos de la anterior. En cada fila se cuenta una sola vez cada h que pasa el filtro. Para \(t=\lfloor2H\rfloor\) el intervalo de enteros queda determinado por \(\lfloor t/2\rfloor<h\le t\). Si hay m aciertos en la celda, \(m/H\ge2m/(t+1)\). Se recorrieron todas las celdas y se redondeó hacia abajo. La cota para \(3h\) implica en particular \(A(36H^2)\ge0.0061H\) en ese intervalo finito. Para \(q\le h^2\) resulta \(A(16H^4)\ge0.0876H\) en el mismo intervalo. La extensión de cualquier cota de potencia positiva a escalas arbitrariamente grandes permanece abierta.

## Referencias

1. [Erdős Problem a Day, informe del #1073](https://erdosproblemaday.com/report/1073). Definición y antecedentes.
2. convariance, [Distinct prime divisors of polynomially shifted factorials](https://hexagonmath.org/pdf/2612.01395v1), prepublicación. Secciones sobre fases, órdenes de Taylor, valoraciones y asignación.
3. Víctor Gómez Estévez, [Least prime factors of n!+1 and largest prime factors of n!+f(n) for non-polynomial f](https://hexagonmath.org/pdf/2612.03542), prepublicación. Lemas 5 a 11 y discusión de potencias de factoriales.
4. Kunrui Yu, [Linear forms in p-adic logarithms. III](https://www.numdam.org/article/CM_1994__91_3_241_0.pdf#page=3), *Compositio Mathematica* 91 (1994), 241–276, en especial las dos desigualdades de la página 242.
5. H. L. Montgomery y R. C. Vaughan, forma de Brun–Titchmarsh para intervalos, [TME–EMT, capítulo sobre cribas](https://archimede.pages.math.cnrs.fr/tme-emt-wiki/_downloads/7c45357d156132d1bf94ff51ee6d5c75/tme-emt-wiki.pdf#page=67).
6. Nota anterior del proyecto, REFLEXION_1073.md, secciones 4 y 5. Aquí se vuelve a derivar la identidad necesaria para leer el texto de forma autónoma.
