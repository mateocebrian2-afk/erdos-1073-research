# Erdős 1073 · Tamaño del divisor y extremo primo de signo negativo

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, redactó el texto y ejecutó las comprobaciones. Borrador de investigación sin revisión humana independiente. No se reivindica prioridad.

## 1. Resultados y alcance

Sea \(A(x)\) el número de compuestos menores que \(x\) que dividen algún \(n!+1\) [1]. Todos los logaritmos son naturales. Escribamos
\[
 M_h=\prod_{j=1}^h(2j-1),\quad D_h=M_h^2+(-4)^h,\qquad
 u=\frac{q+1}{2}-h,\quad v=\frac{q+1}{2}+h.
\]
Llamaremos válido a un par \((h,q)\) si \(h\) es entero positivo, \(q>2h+1\) es primo, \(q\mid D_h\), \(q\equiv2h+1\pmod4\) y el extremo \(p\in\{u,v\}\) que satisface \((p-1)!\equiv-1\pmod q\) es primo. Se comprueba abajo que dicho extremo es único antes de exigir su primalidad. En particular \(pq\mid(p-1)!+1\).

Para \(C>0\) definimos
\[
 J_C(X)=\#\{2\le h\le X:\ \exists q\le C h\log h,\ (h,q)\text{ válido}\}.
\]
Se cuenta cada índice una sola vez. Escribamos \(\kappa=8/(3\log 2)=3.84718\ldots\).

**Teorema 1.** Para todo \(C>\kappa\) fijo se cumple
\[
 \boxed{\limsup_{X\to\infty}
 \frac{J_C(X)(\log\log X)^3}{\log X}>0.} \tag{1}
\]
En particular sirve \(C=4\). La prueba también da el resultado si se exige además \(q\le X\). Como \(4h\log h\le h^2\) para h suficientemente grande, (1) se aplica también al corte cuadrático de la nota anterior.

**Teorema 2.** Entre los primos \(P<p\le2P\), una proporción al menos
\[
 \boxed{1-\kappa/C-o(1)} \tag{2}
\]
admite un primo \(q>p\) divisor de \((p-1)!+1\), con \(h=|p-(q+1)/2|\) y \(q\le C h\log h\). Para \(C=10\) la proporción límite inferior supera el 61,5 %. El exponente del logaritmo en el resultado previo del proyecto [2, teorema B] era 8 para el 60 %.

El teorema 2 cuenta primos p. Para pasar a índices h distintos se requiere un control adicional de cuántas veces aparece el mismo h. Es el contenido de las secciones 5 y 6. El argumento conserva las tres condiciones exactas de primalidad, tamaño y signo. Se usan el teorema de los números primos, la estimación de Stirling y los argumentos que se desarrollan aquí.

**Límite del resultado.** La cota de (1) es logarítmica y acumulada. En la sección 6 se localizan los aciertos en \(Y<h\le Y^{1+\eta}\) para cada \(\eta>0\) fijo y ciertos Y arbitrariamente grandes. Puede haber muy pocos aciertos en cada ventana diádica sin violar (1). Para refutar la conjetura mediante esta vía falta una cota de potencia positiva, por ejemplo \(H^{0.002-o(1)}\) en infinitas ventanas para obtener exponente superior al menos \(0.001\) para A. No se ha demostrado esa cota.

## 2. Traducción exacta mediante Wilson

Fijemos un primo q y \(b=(q-1)/2\). Para \(0<h<b\), sea \(k=b-h\). Como \(b!\equiv k!(-1)^h M_h/2^h\) y \((b!)^2\equiv(-1)^{b+1}\) módulo q,
\[
 q\mid D_h\ \Longleftrightarrow\ (k!)^2\equiv(-1)^k\pmod q .
\]
La compatibilidad módulo cuatro significa que k es par. En ese caso Wilson da \(k!(q-1-k)!\equiv-1\pmod q\). Cuando \(q\mid D_h\), los factoriales correspondientes a \(u=k+1\) y \(v=q-k\) tienen por tanto signos opuestos.

Escribamos \(F_p=(p-1)!+1\), para p primo impar. Sus divisores primos son \(\ge p\) y p es uno de ellos. Recíprocamente, dado un primo \(q>p\) divisor de \(F_p\), los dos índices \(p-1\) y \(q-p\) son pares positivos de suma \(q-1\). Sus factoriales son congruentes con \(-1\) y \(1\), respectivamente, módulo q. No pueden ser el mismo índice. De aquí
\[
 h=|p-(q+1)/2|\ge1,\qquad q=2p-1\pm2h. \tag{3}
\]
El menor de los índices es \(b-h\). Se obtiene exactamente un par válido, con \(p=u\) para el signo más en (3) y \(p=v\) para el signo menos. El producto \(pq\) recupera p, q y h por factorización única.

## 3. Potencias primas en intervalos cortos

La dificultad es que una sola potencia \(q^e\) puede representar una parte grande de \(\log F_p\). Separamos las longitudes de los intervalos de p y de q. En particular, no se exige que el orden relativo de ambas listas coincida.

Sea P grande, \(\Lambda=\log P\). Los primos p estarán en \((P,2P]\). Se tiene \(\log F_p\le3P\Lambda\). Trabajaremos con \(L\ge\Lambda/2\) y \(L\le\log q<2L\).

**Lema de interpolación con multiplicidades.** Existe una constante absoluta \(\delta>0\) suficientemente pequeña con la siguiente propiedad. Sean \(k\ge10,\ e\ge50\) enteros y \(D_p,D_q\ge1\). No existen k pares con los \(p_i\) distintos en un intervalo de longitud \(D_p\), los \(q_i\) primos distintos en uno de longitud \(D_q\), \(q_i^e\mid F_{p_i}\), si se verifican conjuntamente
\[
 keL\ge100P\Lambda,\qquad
 k\log(2D_q+2)\le\delta L,\qquad D_p\Lambda\le\delta eL. \tag{4}
\]
Aquí se permite \(q_i=p_i\).

**Prueba.** Sean \(p_0=\min p_i\), \(Q=\min q_i\), \(x_i=Q-q_i\), \(F=(p_0-1)!\) y \(b_i=(p_i-1)!/F\). Los \(b_i\) son enteros distintos y \(\log b_i\le D_p\log(2P)\). Se tiene \(q_i^e\mid1+b_i F\).

Pongamos \(m=ke,\ d=\lfloor2m/3\rfloor,\ s=\log(2D_q+2)\). Hay polinomios enteros U y V de grado a lo sumo d, no ambos nulos, que cumplen
\[
 (Z-x_i)^e\mid b_i U(Z)-V(Z)\quad(1\le i\le k),\qquad
 \log B\ll ms+D_p\Lambda, \tag{5}
\]
donde B es el máximo de 2 y los módulos de sus coeficientes. En efecto, igualar a cero los coeficientes de grados inferiores a e al desarrollar en \(Z-x_i\) da m ecuaciones enteras en \(n=2(d+1)\) incógnitas. Sus entradas son de módulo \(\le R=(2P)^{D_p}(1+D_q)^d\), usando el binomio de Newton. Para \(T=\lceil(3nR)^3\rceil\), las imágenes de los vectores enteros de \([0,T]^n\) toman a lo sumo \((3nRT)^m\) valores. Como \(n-m>m/3\), dos vectores tienen la misma imagen. Su diferencia da (5).

El polinomio \(W=U'V-UV'\) no es nulo. En caso contrario, U y V serían proporcionales, incluyendo la posibilidad de uno nulo. Su polinomio común tendría multiplicidad al menos e en al menos \(k-1\) de los \(x_i\), pues los \(b_i\) son distintos. Esto contradice \(d<(k-1)e\).

Sea \(G=U+FV\) y sea \(\ell\) su orden de anulación en Q. Es un polinomio no nulo ya que W no lo es. Si \(\ell\ge1\), se tiene \((Z-Q)^{\ell-1}\mid W=G'V-GV'\). En particular \(Q^{\ell-1}\) divide el coeficiente no nulo de menor grado de W, incluso si \(W(0)=0\), por división entre polinomios enteros con divisor mónico. Como \(\log\|W\|_\infty\ll ms+D_p\Lambda\), de (4) se sigue
\[
 \ell\le1+O(\delta e)\le e/10.
\]
Todas las constantes implícitas en este lema son absolutas. Se elige \(\delta\) después de fijarlas.

El entero no nulo \(g=G^{(\ell)}(Q)/\ell!\) es divisible por \(q_i^{e-\ell}\) para todo i. En efecto,
\[
 G=U(1+b_iF)-F(b_iU-V).
\]
En la segunda parte se aplica (5) y \(Q-x_i=q_i\), desarrollando en \(Z-Q\). Por ser distintos los primos,
\[
 Q^{k(e-\ell)}\le |g|\le 2(d+1) B F (Q+1)^d .
\]
En el extremo superior, \(\log F\le3P\Lambda\le0.03m\log Q\), \(\log B\ll\delta eL\) y \(d\le2m/3\). Tomando \(\delta\) pequeño y P grande el logaritmo del extremo superior es menor que \(0.8m\log Q\), mientras que el inferior es al menos \(0.9m\log Q\). Esto es imposible. El uso del mismo Q mínimo en ambos lados evita perder una constante en el exponente.

### 3.1. Aplicación hasta alturas intermedias

Para \(\Lambda/2\le L\le P^{1/10}\) fijamos
\[
 D=L^4,\qquad E=\left\lceil K P\Lambda\frac{\log L}{L^2}\right\rceil,\qquad
 k=\max\{10,\lceil100P\Lambda/(EL)\rceil\}. \tag{6}
\]
K es una constante absoluta suficientemente grande. Se tiene \(E\ge50\) para P grande y \(k\ll L/\log L\). Se cumple \(k\log(2D_q+2)\le\delta L\) para \(D_q\le 2D\), al elegir K grande. Para \(D_p\le2D\), la última condición de (4) resulta de \(L^5\le\sqrt P\). Cuando \(L=\Lambda\), también vale para \(D_p=O(P/\Lambda)\), pues \(EL\gg P\log\Lambda\). En cada uno de estos rectángulos hay menos de k pares de valoración al menos E si las dos coordenadas son distintas entre sí en sus respectivas listas.

## 4. Cuánto aportan los primos demasiado cercanos a \(2p\)

Usaremos el peso \(w(p,q)=v_q(F_p)\log q\) y su versión dividida por p. Por Stirling y el teorema de los números primos,
\[
 \sum_{P<p\le2P}\frac{\log F_p}{p}=(1+o(1))P. \tag{7}
\]
Fijemos \(\kappa<c<C\). Descartaremos el factor p y la banda de primos \(q>p\) definida por
\[
 |p-(q+1)/2|\le q/(c\log q). \tag{8}
\]
En (8) se tiene uniformemente \(q=(2+o(1))p\), por lo que todos los q pertenecen a un intervalo de extremos \((2+o(1))P,(4+o(1))P\), con a lo sumo \((2+o(1))P/\Lambda\) primos.

### 4.1. El factor p y una valoración máxima por cada q

Para el factor p usamos (6) con \(L=\Lambda\), \(q=p\). Particionando en intervalos de longitud \(\Lambda^4\), sólo \(O((1+P/\Lambda^4)\Lambda/\log\Lambda)\) primos p pueden tener \(v_p(F_p)\ge E\). Cada uno cuesta \(O(\Lambda)\) en (7). Los demás cuestan \(O(\log\Lambda)\) cada uno. En total el factor p aporta \(o(P)\).

Para cada q que aparece en (8) con valoración positiva elegimos entre esas filas una p de valoración máxima. Si la valoración es menor que E, la suma de las contribuciones elegidas \(w(p,q)/p\) es \(O(P\log\Lambda/\Lambda)=o(P)\). Para las otras elecciones agrupamos los q en intervalos de longitud \(\Lambda^4\). En cada intervalo los p correspondientes están en uno de longitud \(O(P/\Lambda)\). Hay menos de k valores diferentes de p para las elecciones de valoración \(\ge E\). En otro caso, tomando un q por p tendríamos k pares con ambas coordenadas distintas, prohibidos por (6). Aun si se repite p, la suma de todas sus contribuciones está acotada por \(\log F_p/p=O(\Lambda)\). Así las elecciones de valoración grande cuestan también \(o(P)\).

### 4.2. Las restantes valoraciones de un mismo primo

Fijado q, las filas de (8) están en un intervalo de longitud \(W=2q/(c\log q)\). Si \(p_i<p_j\) aparecen con valoraciones positivas y e es la menor de ambas, entonces
\[
 q^e\mid\prod_{a=p_i}^{p_j-1}a-1.
\]
El entero de la derecha es positivo, y la divisibilidad resulta de dividir las dos congruencias factoriales módulo \(q^e\). Con \(z_i=w(p_i,q)/\log(2P)\) se obtiene
\[
 \min(z_i,z_j)\le |p_i-p_j|. \tag{9}
\]
Hay \(r=O(W^{2/3})\) filas. En efecto, entre las filas consecutivas hay \(O(W/G)\) huecos mayores que \(G=W^{1/3}\). Cada hueco entero \(1\le g\le G\) exige que la fila de partida sea raíz de \(\prod_{j=0}^{g-1}(Z+j)-1\) módulo q. Tiene a lo sumo g raíces, todas las partidas están entre 1 y \(q-1\), y \(\sum_{g\le G}g=O(G^2)\).

**Desigualdad de separación.** Para r puntos de un intervalo de longitud W con pesos positivos que cumplen (9), se tiene
\[
 \sum_i z_i-\max_i z_i\le W\left(1+\frac{\log(r+1)}{2\log 2}\right). \tag{10}
\]
Probamos primero una versión con ambos extremos del intervalo controlados, es decir, cada peso es a lo sumo su distancia a cada extremo. Para m puntos interiores la suma de todos los pesos es entonces a lo sumo \(a W\log(m+1)\), con \(a=1/(2\log2)\). El caso vacío es inmediato. Se divide en el punto de mayor peso, a distancia \(tW\) del extremo izquierdo. Los dos subintervalos heredan el control por (9). Si hay l puntos a la izquierda y j a la derecha, \(l+j=m-1\), y
\[
 t\log(l+1)+(1-t)\log(j+1)
 \le\log(m+1)+t\log t+(1-t)\log(1-t).
\]
Esto se sigue de la concavidad del logaritmo. El coste del punto central es \(\le W\min(t,1-t)\), absorbido porque
\(-t\log t-(1-t)\log(1-t)\ge2\log2\min(t,1-t)\) por concavidad en cada mitad. Se cierra la inducción.

Si sólo se controla el extremo izquierdo, el límite para la suma es \(W+aW\log(m+1)\). Al dividir en el máximo, el punto cuesta \(\le tW\), el intervalo izquierdo tiene dos extremos controlados y el derecho sólo uno. El término adicional de este último es \((1-t)W\). La prueba para el extremo derecho es idéntica por reflexión. Sin extremos controlados, retiramos el máximo y aplicamos la última versión a ambos lados. Se obtiene (10). Los puntos en los extremos se admiten por continuidad, ampliando el intervalo antes de pasar al límite.

Por la cota para r y (10), una vez retirada la elección máxima, el peso sin dividir por p para q fijo es a lo sumo
\[
 \left(\frac{1}{3\log 2}+o(1)\right)W\Lambda^2 .
\]
En esta banda \(1/p=(2+o(1))/q\). Por tanto, en la suma normalizada (7) la contribución por q es a lo sumo \((4/(3c\log2)+o(1))\Lambda\). Sumando por q y añadiendo lo ya controlado en 4.1 se pierde a lo sumo
\[
 (\kappa/c+o(1))P.
\]
Fuera de la banda queda al menos \((1-\kappa/c-o(1))P\) en (7). Como cada p aporta a lo sumo \((1+o(1))\Lambda\), obtenemos la proporción correspondiente de primos p. Para esos pares \(h>q/(c\log q)\) implica \(\log h\ge\log q-O(\log\log q)\), luego \(q\le C h\log h\) para P grande. Haciendo tender c a C desde abajo se prueba (2). Manteniendo c fijo, también hemos demostrado
\[
 \sum_{\substack{P<p\le2P,\ q>p,\ q\mid F_p\\
                  h=|p-(q+1)/2|,\ q\le C h\log h}}
 w(p,q)\gg_C P^2 . \tag{11}
\]

## 5. Control de repeticiones de un mismo índice h

Fijamos h y una de las dos relaciones \(q=2p-1\pm2h\). Para \(L\le\log q<2L\), \(\Lambda/2\le L\le 3P\Lambda\), sea \(S(h,L)\) la suma de \(w(p,q)\) con \(P<p\le2P,\ q>p\) en dicha relación. Ambos primos se determinan mutuamente una vez fijados h y el signo. Las cotas siguientes son uniformes en h.

### 5.1. Alturas intermedias

Para \(L\le P^{1/10}\) aplicamos (6) en intervalos de p de longitud \(L^4\). Las valoraciones inferiores a E aportan a lo sumo \(2LE\,O(P/\Lambda)\), por el teorema de los números primos. Las otras afectan a \(O((1+P/L^4)L/\log L)\) filas que cuestan \(\le3P\Lambda\) cada una. Así
\[
 S(h,L)\ll P^2\left(\frac{\log L}{L}+\frac{\Lambda}{L^3}\right). \tag{12}
\]

### 5.2. Alturas grandes con pocas potencias de q

Para \(L>P^{1/10}\), la relación es necesariamente \(q=2p-1+2h\). Afirmamos que el número de filas con valoración positiva está acotado por
\[
 O\left((P\Lambda/L)^2\right). \tag{13}
\]
Dividimos el rango de p en intervalos de longitud \(D=\lfloor L/(100\Lambda)\rfloor\). En uno de ellos, ordenamos los aciertos \(p_1<\cdots<p_r\) con \(q_i=2p_i-1+2h\). Basta considerar \(r\ge2\). Ponemos \(F=(p_1-1)!\), \(b_i=(p_i-1)!/F\),
\[
 M=b_r\,4^D(D!)^2,\qquad
 C_i=\frac M{b_i\prod_{j\ne i}(q_j-q_i)}.
\]
Los \(C_i\) son enteros. Cada \(b_i\) divide a \(b_r\), y a cada lado de \(p_i\) las distancias sin el factor 2 son enteros distintos a lo sumo D. Además \(\log M\le D(\log(2P)+\log4+2\log D)\le L/10\) para P grande. Por fracciones parciales,
\[
 \sum_i C_i\frac{F_{p_i}}{q_i}
   =\frac{MF}{\prod_i q_i}+\sum_i\frac{C_i}{q_i}. \tag{14}
\]
El lado izquierdo es entero. La última suma alterna empezando con signo positivo. Para \(g=p_{i+1}-p_i\ge2\), el cociente de módulos de términos consecutivos es a lo sumo
\[
 P^{-g}\prod_{a=1}^{r-i-1}(1+g/a)
 =P^{-g}\binom{r-i-1+g}{g}\le1/g!\le1/2.
\]
Aquí los factores procedentes de los nodos a la izquierda sólo disminuyen, y \(r-i-1+g\le p_r-p_i\le D\le P\). De este modo la última suma es positiva y \(\le M/q_1<1/2\). El primer término de la derecha debe ser al menos \(1/2\). Resulta \(rL\le\log(2MF)\ll P\Lambda\). Hay \(O(P\Lambda/L)\) intervalos, lo que prueba (13).

### 5.3. Alturas grandes con potencias elevadas

Si \(e\ge50\), \(eL\le3P\Lambda\) y \(e\ge K_1 P\Lambda^2/L^2\) para una constante absoluta grande \(K_1\), el número de filas de valoración al menos e es
\[
 O\left((P\Lambda/(eL))^2\right). \tag{15}
\]
En efecto, tomamos \(k=\max(10,\lceil100P\Lambda/(eL)\rceil)\) e intervalos de p de longitud \(D=\lfloor\delta eL/(2\Lambda)\rfloor\). Como \(L>P^{1/10}\), D tiende uniformemente a infinito y \(D\le P\). Para \(D_p=D,\ D_q=2D\) se cumple
\(k\log(2D_q+2)\ll P\Lambda^2/(eL)\le O(L/K_1)\). Elegimos \(K_1\) para que valga (4). Hay \(O(P\Lambda/(eL))\) intervalos y en cada uno menos de k aciertos de tal valoración, demostrando (15).

Para sumar el peso, sea \(e_0=\max(50,\lceil K_1 P\Lambda^2/L^2\rceil)\). Si \(e_0=50\), (13) controla las valoraciones menores por \(O(P^2\Lambda^2/L)\). Si \(e_0>50\), basta multiplicar \(2Le_0\) por el número trivial de filas \(O(P)\). Para las valoraciones en \([e,2e)\) con \(e=2^j e_0\) usamos (15) y la cota \(4eL\) por fila. Sumando la progresión geométrica llegamos a
\[
 S(h,L)\ll P^2\Lambda^2/L\qquad (L>P^{1/10}). \tag{16}
\]

## 6. De los pesos a los índices y a la cota buscada

Sea \(J_C^*(X)\) la cuenta de \(J_C(X)\) con la restricción adicional \(q\le X\). Supongamos por contradicción que
\[
 J_C^*(X)=o\left(\frac{\log X}{(\log\log X)^3}\right).
\]
Agrupamos los primos de (11) por \(L\le\log q<2L\), para L potencias de dos entre \(\Lambda/2\) y \(3P\Lambda\). En cada grupo hay a lo sumo \(J_C^*(\exp(2L))\) índices distintos, pues \(h<q\). Para P grande esto es a lo sumo
\[
 \varepsilon(P)L/(\log L)^3,\qquad \varepsilon(P)\to0,
\]
uniformemente en todos los grupos. Para \(L\le P^{1/10}\), (12) y los dos signos de (3) dan, al dividir el peso por \(P^2\), la cota superior
\[
 O\left(\varepsilon(P)
 \sum_{L\text{ diádico},\,L\ge\Lambda/2}
 \left(\frac{1}{(\log L)^2}+\frac{\Lambda}{L^2(\log L)^3}\right)\right)=o(1).
\]
En los grupos restantes \(\log L\ge\Lambda/10\). Por (16) la cota superior normalizada es \(O(\varepsilon(P)\Lambda^2/(\log L)^3)=O(\varepsilon(P)/\Lambda)\) por grupo. Hay \(O(\Lambda)\) grupos, y se llega a una contradicción con (11). Se demuestra así (1) incluso para \(J_C^*\). El argumento da además, para cada P suficientemente grande, alguna potencia de dos \(L\in[\Lambda/2,3P\Lambda]\) para la cual \(\gg_C L/(\log L)^3\) índices distintos tienen un acierto con \(e^L\le q<e^{2L}\). Se obtiene repitiendo la suma con el máximo normalizado de los recuentos de cada grupo en lugar de \(\varepsilon(P)\).

**Localización de los índices.** Para todo \(\eta>0\) fijo hay valores arbitrariamente grandes de Y con
\[
 \#\{Y<h\le Y^{1+\eta}:\ \exists q\le\min(Y^{1+\eta},C h\log h),\ (h,q)\text{ válido}\}
 \gg_{C,\eta}\frac{\log Y}{(\log\log Y)^3}.
\]
En efecto, dividimos el intervalo \([L,2L)\) del grupo obtenido en un número fijo m de partes iguales con \(1/m<\eta\). Asignamos un solo q a cada h y tomamos la parte \([s,s+L/m)\) de \(\log q\) con más índices. Para \(Y=e^s/(3CL)\) se tiene \(h\ge q/(C\log h)>Y\) y \(h<q<e^{s+L/m}\le Y^{1+\eta}\) para L grande. Finalmente \(\log Y\asymp L\). El cociente \(Y^\eta\) entre extremos puede crecer, por lo que este argumento no garantiza la misma cantidad en \((Y,2Y]\).

### 6.1. Dicotomía para un corte lineal

Sea \(J_{\mathrm{lin}}^*(X)\) el número de h con algún par válido que cumple \(q\le\min(X,3h)\). Al menos una de las dos afirmaciones siguientes es cierta.
\[
 \limsup_{x\to\infty}\frac{A(x)\log x}{\sqrt{x}}>0,
 \qquad
 \limsup_{X\to\infty}\frac{J_{\mathrm{lin}}^*(X)(\log\log X)^3}{\log X}>0. \tag{17}
\]
En efecto, si la primera falla, hay \(o(P/\Lambda)\) primos \(p\in(P,2P]\) que aportan algún \(q>p\) con \(q>3h\). Por (3), \(q\le2p-1+2h<2p+2q/3\), luego \(q<6p\) y cada p de ese tipo da un producto distinto menor que \(24P^2\). Descartar todas esas filas cuesta \(o(P^2)\) en (11). Se repite la prueba con las restantes y se obtiene la segunda afirmación.

Más aún, si el exponente superior de A fuera cero, para cualquier \(\theta>0\) fijo se podría exigir \(0<q-2h\le h^\theta\) en la segunda conclusión, con \(p=u\). Para verlo tomamos \(b>\max(1,1/\theta)\). Los p que aportan algún \(p<q\le p^b\) dan productos menores que \((2P)^{b+1}+1\), luego son \(P^{o(1)}\) a lo sumo. Fuera de esas filas \(q>p^b\), \(h=(q+1)/2-p\sim q/2\) y \(q-2h=2p-1\le h^\theta\) para P grande. Esta cercanía a \(2h\) todavía admite muy pocos índices h.

### 6.2. Un objetivo cuantitativo suficiente

Sea \(T_C(H)=J_C(2H)-J_C(H)\). Por (3) elegir un par por índice h nunca repite un producto. Se tiene
\[
 A\big(4C^2H^2\log^2(2H)\big)\ge T_C(H),
\]
ya que \(pq<q^2\). Con la condición \(q\le3h\) se obtiene \(A(36H^2)\ge T_{\mathrm{lin}}(H)\), contando sólo los índices de \((H,2H]\) con ese corte. En ambos casos basta una sucesión no acotada con \(T(H)\ge H^{0.002-o(1)}\) para alcanzar
\[
 \limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x}\ge0.001.
\]
Con sólo \(q\le h^2\) y esta misma deducción se exigía \(H^{0.004-o(1)}\).

También hay un criterio suficiente mediante una serie de indicadores. Si \(a_h\) vale 1 cuando h contribuye a \(J_C\) y 0 en otro caso, la divergencia de \(\sum_{h\ge2} a_h h^{-0.002}\) es suficiente para alcanzar ese exponente. En efecto, una cota \(T_C(2^j)\le 2^{j(0.002-\epsilon)}\) para todo j grande daría convergencia. La divergencia en la frontera es una condición suficiente y podría fallar en caso de igualdad del exponente. La estimación (1) sí prueba, por sumación parcial elemental, la divergencia de
\[
 \sum_{h\ge 3} a_h\,\frac{(\log\log h)^3}{\log h}.
\]
En detalle, si esta última serie convergiera, su cola a partir de cualquier \(h_0\) grande tendría suma arbitrariamente pequeña. El peso es decreciente para h suficientemente grande, por lo que la cola hasta X dominaría \((J_C(X)-J_C(h_0))(\log\log X)^3/\log X\), contradiciendo (1). Esto muestra de forma explícita la diferencia entre el peso que se ha alcanzado y el que se busca.

## 7. Separar la frecuencia de divisibilidad del efecto del signo

Estudiamos aquí el corte más estrecho \(q\le3h\) en \(H<h\le2H\). Para cada q primo y h de esa región con \(2h+1<q\), retenemos cada uno de los extremos \(p\in\{u,v\}\) que sea primo impar. Basta considerar \(u\ge3\), pues si \(u=2\), v también es par y no se obtiene ningún extremo primo impar. En todas las incidencias retenidas se cumple la compatibilidad. Denotemos por \(N_-(H)\) y \(N_+(H)\) el número de incidencias con \((p-1)!\equiv-1\) y \(1\) módulo q, respectivamente.

La suma \(B=N_-+N_+\) cuenta extremos primos sobre los divisores compatibles de \(D_h\). Si los dos extremos son primos, la pareja aporta 2 a B y 1 a cada signo. Por (3) cada incidencia negativa da un producto distinto incluso cuando se repite h. La diferencia \(S=N_--N_+\) mide el sesgo del signo. Así
\[
 A(36H^2)\ge N_-(H)=\frac{B(H)+S(H)}2. \tag{18}
\]
Esto permite trabajar directamente con productos, evitando toda pérdida por multiplicidad de h.

Para fijar la escala de comparación usamos el término del carácter principal en la expansión de \({\bf1}_{(p-1)!\equiv-1\bmod q}\). La ortogonalidad de caracteres da exactamente ese término como
\[
 E(H)=\sum_{(h,q,p)\ \mathrm{retenidos}}\frac{1}{q-1}
 \sim 2\log(3/2)\frac{H}{(\log H)^2}. \tag{19}
\]
En la suma no se exige divisibilidad por \(D_h\). Para probar la equivalencia, en las variables continuas \(t=h/H,\ y=q/H,\ x=p/H\), la región límite es \(1<t\le2,\ 2t<y\le3t,\ x=y/2\pm t\). Para cada signo, los primos p y q se cuentan independientemente en el plano \((x,y)\), pues una vez elegidos recuperamos el entero \(h=|p-(q+1)/2|\). Las dos ramas están separadas. En rectángulos con \(x\ge\varepsilon>0\) se aplica el teorema de los números primos dos veces y se aproxima el dominio por rectángulos. La frontera tiene área cero, los desplazamientos por \(1/(2H)\) son despreciables y el peso escalado converge uniformemente a \(1/y\). Para \(x<\varepsilon\) la contribución es \(O(\pi(\varepsilon H)\pi(6H)/H)\), que se hace despreciable al tomar primero el límite en H y luego \(\varepsilon\) hacia cero. El cambio de x a t tiene jacobiano absoluto 1. La integral resultante es \(2\int_1^2\int_{2t}^{3t}dy\,dt/y=2\log(3/2)\).

Cuando B es positivo,
\[
 \frac{N_-}{E}=\frac{B}{2E}\left(1+\frac{S}{B}\right). \tag{20}
\]
El primer factor cuantifica la aparición conjunta de divisores con algún extremo primo, contando ambos extremos cuando procede. El segundo mide cuánto se conserva al imponer el signo negativo. Esta identidad no afirma que los factores sean independientes. Si ambos fueran al menos \(H^{-0.499}\) en una misma sucesión no acotada, se alcanzaría el exponente 0,001 por (18) y (19). El cálculo de E por sí solo no da ninguna de esas dos desigualdades.

## 8. Comprobaciones finitas de la distribución conjunta

Se recorrieron los primos impares \(q\le3\cdot 2^{22}=12\,582\,912\). Con \(d=u-1\) la condición \(q\le3h\) equivale a \(6d+3\le q\). Se recorrieron todos los d pares positivos del rango y se almacenaron los que dan \(d!\equiv\pm1\bmod q\). El signo negativo selecciona \(p=d+1\), el positivo selecciona \(p=q-d\). La prueba de primalidad de este último extremo es necesaria cuando el primero tiene signo positivo.

La enumeración produjo 137 451 parejas compatibles, de las que 20 045 dan productos válidos distintos en 20 012 índices h. Las listas de la sección 7 de [2] y la sección 7 de [3] reunían 34 363 productos distintos. Se han cotejado los productos por su valor entero. Hay 7 834 coincidencias y 12 211 incorporaciones a esas listas, que dejan una unión de 46 574 productos distintos. La comparación sólo se refiere a esas dos listas.

Para el corte completo \(h\le2^{22}\) hay 16 635 productos en 16 607 índices. Las parejas con \(h>2^{22}\) encontradas en el barrido también son válidas, pero el máximo de q podría excluir otras en esos índices. No se utilizan en las cotas por ventanas.

### 8.1. Descomposición por signos

Los números de esta tabla corresponden a \(H<h\le2H\), \(q\le3h\). Las columnas de signos cuentan productos o incidencias, que pueden repetir h. La última columna sólo cuenta los h con algún producto válido.

| H | \(E(H)\), aprox. | \(N_-(H)\) | \(N_+(H)\) | Ambos extremos primos | h distintos válidos |
|---:|---:|---:|---:|---:|---:|
| 262 144 | 1 270,05 | 1 299 | 1 312 | 235 | 1 298 |
| 524 288 | 2 286,83 | 2 266 | 2 237 | 363 | 2 263 |
| 1 048 576 | 4 139,29 | 4 062 | 4 210 | 701 | 4 056 |
| 2 097 152 | 7 527,60 | 7 426 | 7 389 | 1 174 | 7 415 |

En el último bloque, 6 252 de los 7 426 productos provienen de parejas en las que sólo es primo el extremo negativo. Si se exigieran las dos primalidades se perderían todos ellos.

**Para cada H real entre \(2^{18}\) y \(2^{21}\)** se verificó simultáneamente
\[
 \frac{B}{2E}\ge0.9756,\qquad
 \frac{2N_-}{B}\ge0.9760,\qquad
 \frac{N_-}{E}\ge0.9592,\qquad
 T_{\mathrm{lin}}(H)\ge0.6684\frac{H}{(\log H)^2}. \tag{21}
\]
La tercera cota se calcula directamente, pues los mínimos de los dos primeros factores pueden darse en ventanas diferentes. Entre las parejas con exactamente un extremo primo, el porcentaje en el que éste recibe el signo negativo queda **entre el 48,56 % y el 51,29 %** en cada una de esas ventanas. Para calcularlo se resta del numerador \(N_-\) el número de parejas con dos extremos primos y de B el doble de ese número.

En el intervalo ampliado \(1024\le H\le2^{21}\), cada ventana contiene por lo menos \(0.00353H\) índices distintos con un producto válido. En particular \(A(36H^2)\ge0.00353H\) en ese intervalo finito.

### 8.2. Cómo se certificaron las ventanas

Para \(t=\lfloor2H\rfloor\) los índices son exactamente \(\lfloor t/2\rfloor<h\le t\). Para una cuenta m de índices se aplica \(m/H\ge2m/(t+1)\), junto con \(\log H\ge0.693 j\) en la banda \(2^j\le H<2^{j+1}\). Un programa recorre todos los t y otro sólo los puntos de cambio de la cuenta y de la banda. Las cotas redondeadas hacia abajo coinciden.

En el cálculo de E se usa una tabla de \(\pi(x)\). Para cada q ponemos \(m=(q+1)/2\). Si los h permitidos forman el intervalo entero \([a,b]\), al intersectar con \(\lceil q/3\rceil\le h\le(q-5)/2\), el número buscado de extremos primos es
\[
 \pi(m-a)-\pi(m-b-1)+\pi(m+b)-\pi(m+a-1).
\]
Los extremos primos son automáticamente impares porque \(m-b\ge3\). En cada grupo de celdas \(t_0\le t\le t_1\) se amplía la ventana a \(\lfloor t_0/2\rfloor<h\le t_1\) antes de intersectarla. Al dividir el número de extremos por \(q-1\) y redondear hacia arriba a múltiplos de \(10^{-12}\) se obtiene una cota superior para E en todo el grupo. La división se hace con enteros. Cada numerador observado se calcula en su celda exacta.

La enumeración inicial utiliza reducción modular mediante recíprocos enteros. Para q impar, \(\lfloor(2^{64}-1)/q\rfloor=\lfloor2^{64}/q\rfloor\), y al reducir un entero \(x<2^{64}\) se obtiene un representante entre 0 y \(2q-1\). El programa de contraste de divisibilidad usa el operador de resto entero ordinario. Recalcula \((u-1)!\bmod q\) en todas las parejas y, cuando el extremo primo de signo negativo es v, también \((v-1)!\bmod q\). Se comprueba la primalidad por división de prueba y se usa Wilson módulo p. Se puede reproducir la enumeración íntegra o verificar sólo los registros y las tablas con las instrucciones del paquete.

## 9. Qué queda abierto

El control de valoraciones impide que la suma de las factorizaciones se concentre en unos pocos índices h. No impide que los q útiles estén cerca de \(\exp(p\log p)\). Esa es la razón de que (1) siga teniendo escala logarítmica. Por ejemplo, una lista abstracta con un acierto por cada primo p y tamaño del orden de \((p-1)!\) ya tendría orden \(\log X/(\log\log X)^2\) bajo X, compatible con la cota de (1). Este ejemplo sólo compara ritmos de crecimiento.

En la banda lineal, el siguiente paso suficiente es impedir que, para todas las ventanas grandes, uno de los dos factores de (20) sea menor que \(H^{-0.499}\). El cálculo de (21) permite medir ambas pérdidas separadamente. No se ha extendido (21) a escalas arbitrariamente grandes.

## Referencias

1. [Erdős Problem a Day, informe del #1073](https://erdosproblemaday.com/report/1073), enunciado y antecedentes.
2. Nota anterior del proyecto, TAMANOS_1073.md, secciones 2, 3, 6 y 7. La demostración actual de (1) y (2) es autónoma.
3. Nota anterior del proyecto, REFLEXION_1073.md, secciones 1 y 7, y lista directos.tsv.
