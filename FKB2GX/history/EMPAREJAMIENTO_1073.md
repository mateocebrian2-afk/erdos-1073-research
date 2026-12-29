# Erdős 1073 · Una familia infinita de semiprimos coprimos dos a dos

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, el texto y las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad ni una solución completa.

## 1. Resultado

Sean \(p,q\) primos con \(2<p<q\). Llamaremos admisible a la pareja si
\[
 q\mid F_p,\qquad F_p=(p-1)!+1=pW_p.
\]
Como \(p\mid F_p\) por Wilson, se cumple \(pq\mid F_p\). Para \(d=q-p\), que es par, la reflexión
\[
 -1\equiv(q-1)!\equiv(p-1)!(-1)^d d!\pmod q
\]
prueba que la condición es equivalente a \(q\mid d!-1\). En particular, el extremo \(q-d\) es primo en **todas** las parejas utilizadas aquí.

Mantenemos el recuento de la nota anterior
\[
 B(X)=\#\{q:\ \exists d\text{ par},\ 2\le d\le X,\ q\mid d!-1,\ 
                 q-d\text{ primo impar}\},
\]
donde \(q\) recorre primos distintos. Allí se obtuvo, bajo la hipótesis \(\alpha<1/2\), una cota de orden al menos \(\log X\,\log\log\log X/(\log\log X)^3\). Aquí obtenemos una cota mayor en casi todas las escalas de una medida explícita, sin hipótesis sobre \(\alpha\) y con \(q\le X\).

Sean \(A(x)\) los compuestos menores que \(x\) que dividen algún \(n!+1\) [1] y
\[
 \alpha=\limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x}.
\]
Definimos \(M(X)\) como el máximo número de parejas admisibles con \(pq\le X\) en las que ningún primo se repite, ni siquiera cambiando de posición. Es una cantidad finita y \(M(X)\le A(X+1)\).

**Teorema 1.** Existe una sola familia infinita \(\mathcal F\) de parejas admisibles en la que todos los primos usados son distintos. Escribamos
\[
 J(X)=\#\{(p,q)\in\mathcal F:q\le X\},\quad
 E(t)=\exp(\exp t),\quad f(t)=e^t/t^2,\quad L_*(X)=\frac{\log X}{(\log\log X)^2}.
\]
Para todo \(T\) suficientemente grande, el conjunto de \(t\in[T,2T]\) en que falla
\[
 \boxed{\min\{J(E(t)),M(E(t))\}\ \ge\ (1-t^{-1/10})f(t)}
 \tag{1}
\]
tiene longitud \(O(T^{3/5}\log T)\). En particular,
\[
 \limsup_{X\to\infty}\frac{B(X)}{L_*(X)}\ge1,\qquad
 \limsup_{X\to\infty}\frac{A(X+1)}{L_*(X)}\ge1.
\]
Aquí \(B(X)\ge J(X)\) porque \(d<q\le X\). La medida usada en (1) es \(dt=dX/(X\log X)\). No se afirma que la proporción ordinaria de enteros excepcionales tienda a cero. La familia de \(J\) es fija para todos los cortes. La familia que maximiza \(M(X)\) puede cambiar con \(X\).

**Teorema 2.** Para la misma familia infinita de primos disjuntos, se tiene para todo \(X\) suficientemente grande
\[
 \boxed{\displaystyle
 \sum_{\substack{(p,q)\in\mathcal F\\q\le X}}
             \frac{\log\log q}{\log q}
 \ \ge\ \log\log\log X-O(1).}
 \tag{2}
\]
Los productos \(pq\) son semiprimos coprimos dos a dos. La divergencia de (2) no implica la de la serie con peso \(q^{-1/500}\). Esta última sí bastaría para deducir \(\alpha\ge0{,}001\).

El argumento usa tres hechos. El primo \(p\) no puede absorber una fracción importante del peso total de los \(F_p\). Si un mismo primo \(q\) divide varias filas, la suma de sus contribuciones después de quitar la mayor admite una cota fuerte. Finalmente, una escasez de parejas a cierta altura obliga a que se encuentren muchas a una altura menor. La última implicación permite medir la frecuencia del déficit.

## 2. El peso de la potencia de Wilson

En lo que sigue \(N\) es un entero grande y \(L=\log N\). Usamos \(v_r\) para la valoración en un primo \(r\). Probaremos
\[
 \sum_{2<p\le N}v_p(F_p)\log p\ll N^2/\sqrt L. \tag{3}
\]
Incluimos la especialización del argumento de interpolación de la nota `CONJUNTA_1073.md`, de modo que no sea necesario tomar como hipótesis una estimación de las potencias de Wilson.

Trabajemos en \(Y<p\le2Y\), \(\lambda=\log Y\). Sean
\[
 e=\lceil Y/\sqrt\lambda\rceil,\quad k=\lceil 200\sqrt\lambda\rceil,\quad
 D=\lceil\lambda^4\rceil,\quad m=ke,\quad b=\lfloor2m/3\rfloor.
\]
**Afirmación.** En ningún intervalo de longitud \(D\) hay \(k\) primos de este bloque con \(p^e\mid F_p\), para \(Y\) grande.

Si los hubiera, llámense \(p_i\), sea \(Q=\min p_i\) y pongamos
\[
 x_i=Q-p_i,\quad F=(Q-1)!,\qquad a_i=(p_i-1)!/F .
\]
Los \(a_i\) son enteros distintos y \(\log a_i\le D\log(2Y)\). Buscamos polinomios enteros \(U,V\), de grados a lo sumo \(b\), no ambos nulos, tales que
\[
 (Z-x_i)^e\mid a_i U(Z)-V(Z)\quad (1\le i\le k).
\]
Son \(m\) ecuaciones lineales homogéneas, al anular los primeros \(e\) coeficientes del desarrollo en cada \(x_i\), con \(n=2(b+1)>4m/3\) incógnitas. Sus entradas tienen módulo \(\le R=(2Y)^D(1+D)^b\). Para \(H=\lceil(3nR)^3\rceil\) las imágenes de los vectores enteros de \([0,H]^n\) toman a lo sumo \((3nRH)^m\) valores, menos de \((H+1)^n\). Una diferencia no nula da una solución con coeficientes de módulo \(\le H\). En particular
\[
 \log H=O(m\log(2D)+D\lambda+\log m)=o(e\lambda).
\]

El polinomio \(W=U'V-UV'\) no es nulo. De lo contrario, en característica cero \(U,V\) serían proporcionales, admitiendo también que uno fuera cero. Un polinomio no nulo común tendría al menos \(k-1\) raíces distintas de multiplicidad \(e\), imposible porque \(b<(k-1)e\).

Pongamos \(G=U+FV\) y sea \(\ell\) su orden de anulación en \(Q\). Como \(W=G'V-GV'\), si \(\ell\ge1\) se cumple \((Z-Q)^{\ell-1}\mid W\). El primer coeficiente no nulo de \(W\) en potencias de \(Z\) es entonces divisible por \(Q^{\ell-1}\). Su logaritmo en valor absoluto es \(O(\log H+\log m)=o(e\lambda)\), de donde \(\ell=o(e)\).

El entero no nulo \(g=G^{(\ell)}(Q)/\ell!\) es divisible por cada \(p_i^{e-\ell}\). En efecto,
\[
 G=U(1+a_iF)-F(a_iU-V),\qquad Q-x_i=p_i.
\]
En la primera parte \(p_i^e\mid1+a_iF\). En la segunda, al desarrollar en \(Z-Q\), el coeficiente de grado \(\ell\) contiene \(p_i^{e-\ell}\). Por coprimalidad y por la cota de los coeficientes,
\[
 Q^{k(e-\ell)}\le |g|\le 2(b+1)HF(Q+1)^b .
\]
El logaritmo del extremo izquierdo es \((1-o(1))m\lambda\). El del derecho es a lo sumo \((2/3+1/50+o(1))m\lambda\) porque \(\log F\le2Y\log(2Y)\) y \(m\ge200Y\). Se obtiene la contradicción.

Por tanto, a lo sumo \(O((1+Y/D)k)\) primos del bloque tienen valoración \(\ge e\). Cada uno aporta \(O(Y\lambda)\) de peso. Para el resto usamos \(e\log(2Y)\) por fila y \(\pi(2Y)\ll Y/\lambda\) [2]. El peso total es \(O(Y^2/\sqrt{\lambda})\). Sumamos en bloques diádicos hasta \(N\), usando si se desea la cota trivial para \(p\le\sqrt N\), y obtenemos (3).

## 3. Cuánto puede repetirse un primo

Fijemos \(q\) y cualquier subconjunto de las filas \(p\le N\) en que \(p<q\) y \(q\mid F_p\). Ordenamos, de mayor a menor, los pesos
\[
 w_j=v_q(F_p)\log q,\qquad 1\le j\le m.
\]
El peso máximo satisface \(w_1\le NL\), pues \(F_p\le p!\). Para \(m\ge1\) probaremos
\[
 \boxed{\sum_{j=2}^{m}w_j\ll N\big(L^{3/4}+\log^2(2m)\big),\qquad
 m\le1+\frac{NL}{\log q}.} \tag{4}
\]
La estimación es uniforme aunque las filas se elijan después de conocer las factorizaciones.

Si \(p<r\) comparten el divisor \(q^a\), al restar las dos identidades factoriales se obtiene
\[
 q^a\mid\prod_{n=p}^{r-1}n-1,\qquad a\log q\le (r-p)L. \tag{5}
\]
Sumando las separaciones con \(a=1\) se obtiene la cota para \(m\).

### 3.1. Las dos mayores valoraciones

Para cualesquiera dos filas \(p<r\le N\) se cumple
\[
 \log\gcd(F_p,F_r)\ll N\sqrt L. \tag{6}
\]
En efecto, sean \(n=p-1,\ n'=r-1\) y \(H=\lceil\sqrt L\rceil\). Al ordenar las \((H+1)^2\) sumas \(in+jn'\) con \(0\le i,j\le H\), dos consecutivas distan \(O(N/H)\), incluso si coinciden. Al restar obtenemos \(a,b\) no ambos nulos con \(|a|,|b|\le H\) y \(|an+bn'|\ll N/H\).

Escribimos \((n!)^a(n'!)^b=U/V\) en términos coprimos. Esta fracción no es uno, pues el primo \(p\) divide al segundo factorial y no al primero, y \(n!>1\). Si \(G=\gcd(F_p,F_r)\), tenemos \(G\mid U-(-1)^{a+b}V\ne0\). Por la fórmula de Legendre, para cada primo \(\ell\le N\),
\[
 \big|a v_\ell(n!)+b v_\ell(n'!)\big|
 \ll \frac{N}{H(\ell-1)}+\frac{H L}{\log\ell}.
\]
La suma con peso \(\log\ell\) es \(\log(UV)\). Por (3.5) y (3.6) de [2] y sumación parcial, \(\pi(N)\ll N/L\) y \(\sum_{\ell\le N}\log\ell/(\ell-1)\ll L\). Se deduce \(\log G\ll NL/H+HN\), como se quería. En particular \(w_2\ll N\sqrt L\) cuando existe.

### 3.2. Comparar dos intervalos de longitud parecida

Para \(j\ge4\), reordenamos por su índice las \(j\) filas de mayor peso. De sus \(j-1\) huecos, al menos la mitad tienen longitud \(\le2N/(j-1)\). Entre esas longitudes hay dos, \(d\le D\), que difieren en \(O(N/j^2)\), por el principio del palomar. Sean \(U,V\) los productos de enteros en los dos intervalos de (5). Son distintos, pues el primo que inicia el intervalo posterior divide su propio producto y es mayor que todos los factores del anterior.

Para \(a=w_j/\log q\) se cumple \(q^a\mid U-V\). Ambos productos son divisibles por \(d!\), por la integridad de los coeficientes binomiales. Además \(d<q\) porque todas las filas son menores que \(q\). Por tanto
\[
 \begin{aligned}
 w_j&\le DL-\log(d!)\\
 &\le d\log(eN/d)+(D-d)L\\
 &\ll \frac{N\log j}{j}+\frac{NL}{j^2}.
 \end{aligned}
\]
En la última línea se usa la monotonía de \(x\log(eN/x)\) para \(0<x\le N\). Sumamos usando (6) hasta \(j\le L^{1/4}\) y esta última estimación a partir de ahí. Resultan \(O(NL^{3/4})\) del primer tramo, \(O(N\log^2(2m))\) del término armónico con logaritmo y \(O(NL^{3/4})\) de la suma de \(j^{-2}\). Esto prueba (4).

## 4. Una familia global sin reutilizar primos

Procesamos los primos \(q\) por orden creciente. Una colección aceptada de primos de la derecha ha de poder asignarse a primos \(p\) distintos de la izquierda mediante parejas admisibles. En cuanto un primo se acepta en la derecha, queda excluido para siempre de la izquierda. Cuando llega \(q\), lo aceptamos si hay una asignación para los primos aceptados y para él, permitiendo reasignar filas anteriores. La exclusión de \(q\) como posible primo izquierdo es compatible con todas las asignaciones del momento porque toda arista cumple \(p<q\).

Sea \(R(X)\) el conjunto aceptado hasta \(X\). El grafo \(G_X\) tiene a la derecha todos los primos \(q\le X\) y a la izquierda los primos impares \(p\le X\) que no están en \(R(X)\). Se conservan las aristas admisibles. Dos propiedades son importantes.

1. \(J(X)=|R(X)|\) es el máximo tamaño de un emparejamiento **en \(G_X\)**. Si hubiera uno mayor, al compararlo con la asignación de todos los aceptados se encontraría un camino aumentante de un primo rechazado a una fila libre. Reasignando a lo largo de ese camino se cubrirían todos los aceptados y ese primo. Al restringir a los aceptados antes de su rechazo se contradice la decisión tomada entonces. Las filas disponibles hoy también estaban disponibles en aquel momento.
2. Podemos fijar una misma asignación para todas las alturas. Para cada prefijo finito de los aceptados hay una asignación que evita todos los primos aceptados, incluidos los futuros, porque estos últimos superan a los extremos izquierdos posibles del prefijo. El árbol de asignaciones coherentes tiene ramificación finita y nodos a cualquier profundidad. Se elige sucesivamente un hijo que deje prolongaciones de profundidad no acotada. Esto da una rama infinita si hay infinitos aceptados, hecho que también se deduce abajo. Si fueran finitos, basta una asignación del último prefijo.

En la familia resultante los productos son coprimos dos a dos. No se afirma que \(J(X)\) sea el máximo de un emparejamiento sin restricciones en el grafo no bipartito. Solo usamos la propiedad 1 en el grafo con las exclusiones descritas. En particular,
\[
 M(Y^2)\ge J(Y), \qquad B(Y)\ge J(Y).
 \tag{7}
\]
Las mismas conclusiones asintóticas permiten prefijar cualquier familia finita de parejas disjuntas. Se retiran sus primos de ambos lados antes de empezar. En el argumento siguiente, retirar un número fijo de filas cuesta \(O(NL)\) y las columnas retiradas, de primos fijos, solo afectan a un número fijo de filas. Después se reincorpora la familia inicial.

## 5. Si faltan parejas a una altura, aparecen a otra menor

Escribimos \(H(X)=\min(J(X),M(X))\). Para \(t\) grande ponemos
\[
 X=E(t),\quad N=\lfloor e^t/t\rfloor,\quad L=\log N\sim t,\quad
 F=f(t)=e^t/t^2,\quad \delta=t^{-1/10}.
\]
Tenemos \(N/L\sim F\), \(N^N\le X\) y \(\pi(N)-1\ge(1-o(\delta))F\), usando [2]. Para todo \(p\le N\), cada arista correspondiente satisface \(pq\le F_p\le N^N\le X\).

Supongamos que \(t\) es malo, es decir, \(H(X)<(1-\delta)F\). Vamos a probar que existe una longitud \(u\) tal que
\[
 \boxed{\quad c\,t^{2/5}\le u<t,\qquad
 J(E(t-u))\gg F t^{-4} .\quad}
 \tag{8}
\]
Las constantes son absolutas y suficientemente pequeñas cuando procede.

Si \(J(N)\ge\delta F/8\), basta \(u=t/2\), porque \(N<E(t/2)\). En otro caso, descartamos las filas \(p\le N\) que ya están aceptadas a la derecha. Son precisamente \(J(N)\) entre los primos impares de ese rango.

Tomemos ahora el grafo de las filas restantes y los primos derechos \(q>N\) que las dividen. Es un subgrafo de \(G_X\). Todo emparejamiento de este subgrafo usa primos disjuntos, por la separación en \(N\), y sus productos son \(\le X\). Su tamaño máximo es por tanto \(\le H(X)\). Por el teorema bipartito de König [3], existe una cubierta de vértices con \(k\) filas y \(r\) columnas, \(k+r\le H(X)\).

Eliminamos las \(k\) filas de la cubierta. Las únicas columnas \(q>N\) que pueden quedar pertenecen a esas \(r\) columnas. Para cada una con aristas restantes, retiramos una fila de peso máximo entre las que quedaron después de borrar las \(k\) filas. Las elecciones se hacen antes de retirar conjuntamente esas filas, de modo que se retiran a lo sumo \(r\). Permanecen al menos \(\delta F/2\) filas para \(t\) grande. Por [2], el número de primos \(\le\delta N/16\) es menor que \(\delta F/4\). Luego al menos \(\delta F/4\) filas restantes cumplen \(p>\delta N/16\).

Cada una de estas últimas aporta \(\log F_p\gg\delta NL\) por Stirling. De esa suma hay que descontar los factores automáticos \(p\) con todas sus potencias. Por (3) su coste total es \(O(N^2/\sqrt L)=o(\delta^2N^2)\). En consecuencia, la suma de los pesos de todas las aristas restantes con \(p<q\), incluyendo ahora las columnas \(q\le N\), satisface
\[
 \sum_{\text{aristas restantes}}v_q(F_p)\log q\ge c_0\delta^2 N^2
 \tag{9}
\]
con una constante absoluta \(c_0>0\).

Para cada primo derecho que interviene, ponemos \(v=t-\log\log q\). Se tiene \(0\le v<t\). Por (4), \(m\le1+e^v\), ya que \(NL\le e^t\). Una columna \(q>N\) aporta a lo sumo
\[
 C N\big(L^{3/4}+(v+1)^2\big) \tag{10}
\]
porque se le quitó su fila máxima. Para \(q\le N\), aun sin esa retirada, la suma por columna es \(O(NL^2)\), al añadir \(NL\) y usar \(m\le N\).

Elegimos \(u=a\,t^{2/5}\) con \(a>0\) fijo suficientemente pequeño. Si \(v<u\), entonces \(q>N\) para \(t\) grande. Hay a lo sumo \(r\le F\) columnas de este tipo. Por (10) cuestan en total
\[
 O\big(FN(L^{3/4}+(u+1)^2)\big)
 \le \big(O(t^{-1/4})+O(a^2t^{-1/5})\big)N^2 .
\]
Como \(\delta^2=t^{-1/5}\), escogiendo primero \(a\) y luego \(t\) grande queda al menos la mitad del peso de (9) en \(v\ge u\), es decir, en \(q\le E(t-u)\).

En el grafo formado por estas aristas, cada fila cuesta a lo sumo \(NL\) y cada columna \(O(NL^2)\). Elegir una arista y borrar sus dos extremos descarta como máximo \(O(NL^2)\) de peso. Repitiendo se obtiene un emparejamiento bipartito de tamaño
\[
 \gg \delta^2 N/L^2\gg F t^{-6/5}.
\]
Este grafo está contenido en \(G_{E(t-u)}\), porque sus primos izquierdos no han sido aceptados en la derecha hasta \(X\) y además \(p<q\le E(t-u)\). Por la propiedad 1, \(J(E(t-u))\) domina la última cota. Esto prueba (8), incluso con \(t^{-6/5}\) en lugar de \(t^{-4}\).

## 6. Frecuencia de las excepciones y serie divergente

En el primer caso de (8) tomamos \(u=t/2\), en el segundo \(u=a t^{2/5}\). En ambos se tiene \(u\le t/2\) para \(t\) grande. Por (7), \(H(E(t-v))\ge J(E(t-u))\) si \(v\le u-\log 2\). En ese caso \(E(t-v)\ge E(t-u)^2\). Además
\[
 f(t-v)\le 4e^{-v}F\qquad (0\le v\le t/2).
\]
Por (8), si \(t\) es malo, todos los puntos \(t-v\) con
\[
 6\log t\le v\le c_1t^{2/5}
\]
son buenos, para \(c_1>0\) suficientemente pequeño y \(t\) suficientemente grande. Es crucial que el número de parejas ya logrado en una escala sirva en las posteriores por monotonía.

Partimos \([T,2T]\) en \(O(T^{3/5})\) intervalos de longitud \(\le c_1 T^{2/5}\). Dentro de cada intervalo, dos puntos malos distan menos de \(6\log(2T)\) aplicando el argumento al mayor. La suma de las longitudes ocupadas por los malos es \(O(T^{3/5}\log T)\). Esto termina la prueba del teorema 1. También se obtiene
\[
 \int_4^\infty\left(1-\frac{H(E(t))}{f(t)}\right)_+\,\frac{dt}{t}<\infty,
 \qquad z_+=\max(z,0).
 \tag{11}
\]
En los puntos buenos basta integrar \(t^{-1-1/10}\). En los puntos malos, cada intervalo diádico \([T,2T]\) cuesta \(O(T^{-2/5}\log T)\), sumable en \(T=2^j\).

Sea \(T=\log\log X\). El peso \(\log\log q/\log q\) vale \(te^{-t}\) para \(q=E(t)\). Por sumación parcial y omitiendo el término superior no negativo,
\[
 \begin{aligned}
 \sum_{\substack{(p,q)\in\mathcal F\\q\le X}}\frac{\log\log q}{\log q}
 &\ge\int_4^T J(E(t))(t-1)e^{-t}\,dt-O(1)\\
 &\ge\int_4^T \left(\frac1t-\frac1{t^2}\right)dt-O(1)
 =\log T-O(1).
 \end{aligned}
\]
La segunda desigualdad se debe a (11) y \(J\ge H\). Esto demuestra el teorema 2.

### 6.1. Si los déficits tuvieran tamaño fijo

Para cualquier \(0<\delta_0<1\) fijo, podemos repetir la sección 5 con \(\delta=\delta_0\) en lugar de \(t^{-1/10}\). Basta poner \(u=a_{\delta_0}\sqrt t\) en el segundo caso. El coste de las columnas con \(v<u\) es \(O((t^{-1/4}+a_{\delta_0}^2)N^2)\), menor que la mitad de (9) al elegir bien la constante. El emparejamiento anterior da entonces \(J(E(t-u))\gg_{\delta_0} F/t\). En el primer caso la misma cota sigue valiendo tomando \(u=t/2\). Se deducen dos hechos.

- Para todo \(X\) grande, \(H(X)\gg \log X/(\log\log X)^3\), usando \(\delta_0=1/2\), la monotonía y (7).
- Si \(\liminf H(X)/L_*(X)<1\), en una sucesión de valores \(Z=E(t-u)\to\infty\) se cumple
\[
 J(Z)\ge \log Z\,\exp\big(c_2\sqrt{\log\log Z}\big)
\]
para alguna constante \(c_2>0\). En efecto, el cociente entre \(F/t\) y \(\log Z\) es \(e^u/t^3\), y \(u\gg_{\delta_0}\sqrt t\).

Esta alternativa es más fuerte que una ganancia de cualquier potencia fija de \(\log\log Z\) sobre \(\log Z\), pero sigue siendo de exponente cero en \(Z\).

## 7. El paso que falta para refutar la conjetura

La divergencia de (2) es compatible con crecimiento subpolinómico. Para ver por qué, una sucesión abstracta de tamaños \(q_n\) con \(\log q_n\sim n\log^2n\) daría términos de orden \(1/(n\log n)\) en (2), y sin embargo \(\sum_n q_n^{-s}\) convergería para todo \(s>0\). Es una comparación de ritmos, no una construcción de parejas factoriales.

En cambio, para el objetivo \(0{,}001\) sería suficiente
\[
 \sum_{(p,q)\in\mathcal F} q^{-1/500}=\infty. \tag{12}
\]
La condición sigue siendo suficiente sumando sobre todos los \(q\) válidos, una sola vez por primo y sin imponer la disjunción de los \(p\). Si \(\alpha<1/1000\), escogemos \(\alpha<s<1/1000\). El número de primos válidos \(q\le Y\) es a lo sumo \(A(Y^2+1)\ll_s Y^{2s}\), porque podemos elegir un testigo \(p\) por \(q\) y los productos distintos son menores que \(Y^2\). Al sumar en bloques diádicos se obtiene convergencia, contradiciendo (12).

### 7.1. Un criterio que permite divisores sin techo

Denotemos por \(C(X)\) el número de primos válidos \(q\le X\), con cualquier testigo \(p\). Sea \(\mathcal B(X)\) el conjunto de primos de la definición de \(B(X)\). Para \(s>0\) ponemos
\[
 T_s(X)=\sum_{q\in\mathcal B(X)}\min\{1,(X/q)^s\},\qquad
 e(G)=\limsup_{X\to\infty}\frac{\log(1+G(X))}{\log X}.
\]
Entonces \(J(X)\le C(X)\le T_s(X)\le B(X)\) y
\[
 \boxed{e(T_s)\ge s\quad\Longleftrightarrow\quad e(C)\ge s.}
 \tag{13}
\]
Una dirección es inmediata. Si \(e(C)<s\), fijamos \(e(C)<r<s\). En la franja \(2^jX<q\le2^{j+1}X\) hay a lo sumo \(O((2^{j+1}X)^r)\) primos válidos, cada uno de peso a lo sumo \(2^{-js}\). La suma sobre \(j\ge0\) es \(O(X^r)\), que demuestra la otra dirección.

Por tanto, el objetivo \(e(T_{1/500})\ge1/500\) daría directamente \(\alpha\ge1/1000\), sin bifurcar el argumento según el comportamiento de \(U_4\). La ventaja frente a \(B(X)\) es que sigue admitiendo cualquier tamaño de divisor, pero penaliza los que superan a \(X\). El resultado de la sección 1 todavía está por debajo de ese crecimiento.

## 8. Comprobación finita de parejas y asignaciones

Se recorrieron los primos impares \(q<2^{24}=16\,777\,216\) buscando parejas admisibles. Para cada \(q\) basta calcular factoriales pares \(k!\) con \(2\le k\le(q-1)/2\). Si el residuo es \(-1\) se prueba \(p=k+1\), y si es \(1\) se prueba \(p=q-k\). Los dos índices complementarios \(p-1\) y \(q-p\) son pares y suman \(q-1\). El buscador usa la mitad más corta. Para los resultados certificados solo se exige la validez de las parejas comunicadas.

| Corte en \(q\) | Parejas verificadas | Primos \(q\) distintos | Parejas de la familia disjunta |
|---:|---:|---:|---:|
| 4 096 | 87 | 81 | 59 |
| 65 536 | 773 | 734 | 594 |
| 262 144 | 2 207 | 2 105 | 1 724 |
| 1 048 576 | 7 028 | 6 729 | 5 730 |
| 4 194 304 | 22 545 | 21 716 | 18 783 |
| 8 388 608 | 40 830 | 39 405 | 34 345 |
| 16 777 216 | 74 669 | 72 148 | 63 304 |

Las 63 304 parejas usan **126 608 primos distintos**. Se observan 62 684 diferencias distintas, por lo que algunas se repiten. El mayor producto de la asignación es \(280\,061\,521\,715\,579\). El algoritmo sigue la regla de la sección 4 sobre las aristas verificadas. En cada potencia de dos se comprueba que la cardinalidad lograda coincide con el tamaño de una cubierta en el correspondiente grafo bipartito restringido. No se afirma que se haya maximizado el número de parejas en el grafo no bipartito.

Sea \(J_0(X)\) la cantidad de parejas del fichero `asignacion.tsv` con \(q\le X\). Para cada \(X\) real del intervalo indicado se han certificado las cotas
\[
 \begin{array}{ll}
 J_0(X)\ge0{,}858357\,X/\log^2X & (4096\le X\le2^{24}),\\
 J_0(X)\ge X/\log^2 X & (2^{16}\le X\le2^{24}),\\
 J_0(X)\ge1{,}038825\,X/\log^2X & (2^{20}\le X\le2^{24}).
 \end{array}
\]
Se usa que \((\log X)^2/X\) es decreciente para \(X>e^2\). Basta probar cada desigualdad justo antes de las altas y en el extremo superior. Si \(j=\lfloor\log_2 X\rfloor\) y \(u=(X-2^j)/(X+2^j)\), usamos
\[
 \log X\ge j\frac{693147180}{10^9}+2\sum_{a=1,3,5,7,9}\frac{u^a}{a}.
\]
Esto se deduce de la serie de \(\log((1+u)/(1-u))\), que tiene términos positivos. La misma serie con \(u=1/3\), hasta grado 21, verifica el redondeo inferior de \(\log2\). Se hizo un cálculo por enteros escalados y otro por fracciones exactas.

### 8.1. Qué se comprobó

El fichero `verifica.cpp` confirma por divisiones la primalidad de ambos extremos de cada pareja y vuelve a calcular \((q-p)!\bmod q\) con enteros, independientemente de la búsqueda vectorizada. Para el recíproco \(b=\lfloor2^{64}/q\rfloor\) y un entero \(x<2^{64}\), \(\lfloor xb/2^{64}\rfloor\) coincide con \(\lfloor x/q\rfloor\) o queda una unidad por debajo. El representante resultante está en \([0,2q)\), por lo que en cada paso \(x<2q^2<2^{49}\). Para \(q\) impar también \(b=\lfloor(2^{64}-1)/q\rfloor\). Se comprobó por un método adicional la totalidad de la lista para \(q<65\,536\), usando directamente \((p-1)!\bmod q\). El fichero `contraste.py` contrasta asimismo las cotas por ventanas y la ausencia de repeticiones.

En `Nexo1073.lean`, Lean verifica tres lemas generales. `coprimos` prueba la coprimalidad de los productos de dos parejas disjuntas, `cota` lleva el recuento al de Erdős y `si_crece` comprueba la refutación condicionada a que en escalas enteras arbitrariamente grandes haya familias con cardinalidad al menos \(X^{1/500}\). Esta condición es suficiente. La versión con exponentes superiores de (13) se argumenta por escrito. Las pruebas asintóticas de esta nota y el barrido numérico no se han formalizado en Lean. El registro `lean.log` lista los axiomas estándar de los lemas compilados.

## 9. Balance

La separación de las potencias de Wilson y el control de las columnas repetidas producen una cota incondicional en escalas arbitrariamente grandes. Además, podemos exigir productos coprimos dos a dos. La estimación deja abierta la posibilidad de que los primos útiles suelan tener tamaño cercano al de un factorial. Para el siguiente paso conviene intentar una cota inferior sobre \(T_s(X)\) que sea una potencia de \(X\), aun diminuta, o demostrar la divergencia de (12) para el conjunto completo de primos válidos. El certificado finito no resuelve ese paso.

## Fuentes y notas del proyecto

1. [Erdős Problem a Day, informe del #1073](https://www.erdosproblemaday.com/report/1073). Definición y antecedentes.
2. J. B. Rosser y L. Schoenfeld, [Approximate formulas for some functions of prime numbers](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf#page=6), 1962, corolario 1, fórmulas (3.5) y (3.6).
3. [Princeton, ORF 523, lección 6](https://www.princeton.edu/~aaa/Public/Teaching/ORF523/ORF523_Lec6.pdf#page=2). Teorema de König sobre emparejamientos y cubiertas de vértices en grafos bipartitos.
4. Contexto sobre asignaciones para todos los índices, Convariance, [Distinct prime divisors of polynomially shifted factorials](https://hexagonmath.org/pdf/2612.01395v1), prepublicación de diciembre de 2026. Un error \(o(N)\) en todos los índices puede contener todas las filas \(p-1\). La prueba de esta nota trata directamente los índices primos.
5. Notas anteriores del proyecto `IDENTIDAD_EXACTA_1073.md`, `CONJUNTA_1073.md`, `ESCAPE_1073.md` y `UMBRAL_1073.md`. Se han incluido los argumentos necesarios para las estimaciones usadas aquí.

