# Erdős 1073 · Divisores simples del cociente de Wilson en todas las escalas

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las demostraciones, el texto y las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad ni una solución del problema.

## 1. Qué se demuestra

Sea \(A(x)\) el número de enteros compuestos menores que \(x\) que dividen algún \(n!+1\) [1]. Para los primos impares \(p\) escribimos
\[
 F_p=(p-1)!+1=pW_p,\qquad
 \alpha=\limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x}.
\]
Wilson da la divisibilidad por \(p\). Un primo \(q>p\) es **simple** en esta fila si \(q\mid F_p\) y \(q^2\nmid F_p\), lo que se abrevia \(q\parallel F_p\). Entonces \(pq\mid F_p\). Todos los logaritmos son naturales. Escribimos \(\pi(N)\) para el número de primos hasta \(N\).

**Teorema 1.** Usando la desigualdad \(abc\) de [2–3], existe una sola familia infinita \(\mathcal F\) de parejas de primos con
\[
 2<p<q,\qquad q>p^{3/2},\qquad q\parallel F_p,
\]
en la que ningún primo aparece dos veces, ni siquiera en papeles diferentes. Para todo \(N\) suficientemente grande,
\[
 \boxed{J(N):=\#\{(p,q)\in\mathcal F:p\le N\}
 \ \ge\ (1-e^{-2}-o(1))\,\pi(N).} \tag{1}
\]
La constante es \(0{,}8646647167\ldots\). Además, si se permite que el emparejamiento dependa de \(N\), se pueden cubrir todos salvo \(o(\pi(N))\) de los primos del intervalo \((e^{-2}N,N]\). En esta última afirmación ambas posiciones pueden mantenerse disjuntas porque \(q>N\) en dicho intervalo para \(N\) grande.

Definamos ahora el recuento por **producto** de la misma familia y la escala de comparación
\[
 K(X)=\#\{(p,q)\in\mathcal F:pq\le X\},\qquad
 L_*(X)=\frac{\log X}{(\log\log X)^2}.
\]
Entonces
\[
 \liminf_{X\to\infty}K(X)/L_*(X)\ge1-e^{-2},\qquad
 \limsup_{X\to\infty}K(X)/L_*(X)\ge1. \tag{2}
\]
Los productos son coprimos dos a dos y \(K(X)\le A(X+1)\). La nota previa `EMPAREJAMIENTO_1073.md` obtenía para todo \(X\) una cota de orden \(\log X/(\log\log X)^3\) y alcanzaba el orden de \(L_*\) fuera de un conjunto excepcional de escalas. Aquí se obtiene el orden de \(L_*\) para toda altura grande, con un filtro más estricto sobre los divisores y una dependencia externa adicional.

**Teorema 2.** Fijemos \(0<a<1/2\) y \(\delta>e^{-1/a}\). Si para un entero \(N\) suficientemente grande se tiene \(J(N)\le(1-\delta)\pi(N)\), existen constantes positivas que solo dependen de \(a,\delta\) tales que
\[
 \boxed{K\big(N\exp(N^{1-a})\big)\gg_{a,\delta} N/\log N,
 \qquad \log(1+A(N!+1))\gg_{a,\delta} N^a\log N.} \tag{3}
\]
Se producen muchos divisores simples en las mismas filas. La segunda estimación usa sus subproductos, mientras que la primera conserva la familia fija.

**Teorema 3.** Si \(\alpha<1/1000\), para algún \(b>1999\) se puede efectuar toda la construcción anterior con el requisito \(q>p^b\). Para una proporción relativa que tiende a uno de las filas, los primos simples por encima de ese corte aportan en conjunto \((1-o(1))p\log p\) al logaritmo de \(F_p\). Esta es una consecuencia necesaria de fracasar en el objetivo de exponente \(0{,}001\).

El sentido de las desigualdades importa. Obtener muchos divisores grandes no impide que existan también divisores pequeños. El paso abierto es demostrar suficientes apariciones por debajo de un techo polinómico. Las secciones 7 y 8 cuantifican ese paso y lo examinan en datos finitos.

## 2. Extraer los primos que aparecen una sola vez en una fila

La única entrada de \(abc\) en toda la prueba es la siguiente desigualdad. Para cada \(\varepsilon>0\) existe \(C_\varepsilon\) tal que, si \(u+v=w\) son enteros positivos coprimos dos a dos,
\[
 w\le C_\varepsilon\operatorname{rad}(uvw)^{1+\varepsilon},
 \qquad \operatorname{rad}(m)=\prod_{r\mid m,\ r\text{ primo}}r.
\]
El enunciado empleado coincide con `abc.variants.lt_constant_mul` en la sección ClassicalABC de la verificación de A. V. Sutherland [2] y con el código de [3]. Se utiliza como resultado externo. No se ha intentado reconstruir esa formalización en el entorno local.

Aplicando la desigualdad a \(1+(p-1)!=F_p\), por el teorema de los números primos [4] y Stirling,
\[
 \log\operatorname{rad} F_p\ge
 \frac{\log F_p-\log C_\varepsilon}{1+\varepsilon}
     -\sum_{r<p,\ r\text{ primo}}\log r,
 \qquad \log F_p\sim p\log p.
\]
La suma sustraída es \(O(p)\). Haciendo tender primero \(p\) a infinito y luego \(\varepsilon\) a cero, resulta \(\log(F_p/\operatorname{rad} F_p)=o(p\log p)\). Como \(e\le2(e-1)\) para \(e\ge2\),
\[
 \sum_{r:\ v_r(F_p)\ge2}v_r(F_p)\log r
 \le 2\log(F_p/\operatorname{rad} F_p)=o(p\log p).
\]
Ningún primo menor que \(p\) divide a \(F_p\), y la incidencia simple de \(p\), si se da, cuesta solo \(\log p\). Por tanto, para **cada** primo \(p\) al crecer,
\[
 \boxed{\sum_{q>p,\ q\parallel F_p}\log q=(1-o(1))p\log p.} \tag{4}
\]
En particular, para todo \(p\) suficientemente grande \(W_p\) no puede ser una potencia perfecta de exponente al menos dos. No se excluye que sea primo.

## 3. Coste de las columnas pequeñas

Una columna es un primo \(q\) junto con las filas que lo utilizan. Sea \(L=\log N\). Fijemos un conjunto finito \(T\) de columnas y un subconjunto cualquiera de las incidencias \(p\le N,\ p<q,\ q\mid F_p\) con \(q\in T\). Denotamos por \(m_q\) el número de apariciones elegidas. Para \(H\) entero con \(\log H\asymp L\) y \(2\le H\le N\), vale
\[
 \boxed{\sum_{q\in T}m_q\log q
 \ll (1+N/H)\sum_{q\in T}\log q+ NH^2/L.} \tag{5}
\]
En cada columna, ordenamos los índices. La primera aparición y las precedidas por un hueco mayor que \(H\) cuestan como máximo el primer término. Para un hueco entre \(p<r\) de longitud \(g=r-p\), las dos congruencias factoriales dan
\[
 q\mid U-1,\qquad U=\prod_{i=p}^{r-1}i,\qquad \log q\le gL. \tag{6}
\]
En efecto, \(U F_p-F_r=U-1\). Para cada pareja \(p,r\), el producto de todos los primos diferentes que dan ese hueco divide a \(U-1>0\). El coste agregado por pareja es a lo sumo \(HL\). Hay \(O(N/L)\) opciones para \(p\) y \(O(H/\log H)\) para \(r\) por Brun–Titchmarsh [5], lo que prueba (5).

Usaremos dos consecuencias, tomando \(H=\lfloor\sqrt N L^{1/3}\rfloor\).

1. Si \(T\) es el conjunto de todos los primos hasta \(N^{3/2}\), la suma de sus logaritmos es \(O(N^{3/2})\) y (5) es \(O(N^2/L^{1/3})\). Por tanto, se puede retirar ese tramo perdiendo \(o(N^2)\) en total.
2. Si \(|T|\le\pi(N)\) y \(\log q\le\sqrt N\) para cada \(q\in T\), la suma de logaritmos es \(O(N^{3/2}/L)\). Se pierde también \(o(N^2)\). Es esencial limitar aquí el número de columnas. No hemos acotado así la contribución de todos los primos hasta \(\exp(\sqrt N)\).

En particular, para \(0<c<1\) fijo y \(cN<p\le N\), al dividir por \(pL\) se pierde \(o(N/L)\) en ambos casos. En el primero, junto con (4), esto prueba que casi todas las filas en el intervalo tienen \((1-o(1))p\log p\) de peso en divisores simples por encima de \(p^{3/2}\). Más precisamente, para cada tolerancia positiva fija, la proporción que excede esa tolerancia en el error relativo tiende a cero.

## 4. Peso de una columna grande

En lo que sigue \(0<a\le1/2\) es fijo. Para cualquier selección de apariciones de un mismo \(q\) en \(cN<p\le N\), escribimos \(y=\log q\) y \(w_{pq}=y/(pL)\). Probaremos que si hay al menos dos apariciones y \(y>N^{1-a}\), entonces
\[
 \boxed{\sum_p w_{pq}\le a\log(1/c)+o(1).} \tag{7}
\]
El error es uniforme para \(a,c\) fijos. Una sola aparición cuesta a lo sumo 1, pues \(F_p\le p!\le N^p\).

### 4.1. Una aparición repetida pesa poco por separado

Si \(p<r\le N\) comparten el primo \(q\), entonces
\[
 \log q\ll N\sqrt L. \tag{8}
\]
Incluimos el argumento de la nota anterior. Sean \(n=p-1, m=r-1\) y \(B=\lceil\sqrt L\rceil\). Entre las \((B+1)^2\) sumas \(in+jm\) con \(0\le i,j\le B\) hay dos, con coeficientes diferentes, que distan \(O(N/B)\). Por diferencia se obtienen enteros \(u,v\) no ambos cero, de módulo a lo sumo \(B\), con \(|un+vm|\ll N/B\). La fracción reducida \((n!)^u(m!)^v=R/S\) difiere de uno porque \(p\) divide a \(m!\) y no a \(n!\), y \(n!>1\). Además \(q\mid R-(-1)^{u+v}S\ne0\) ya que \(q>r\).

La fórmula de Legendre da
\[
 \log(RS)=\sum_{\ell\le N,\ \ell\text{ primo}}
 |u\,v_\ell(n!)+v\,v_\ell(m!)|\log\ell
 \ll (N/B)\sum_{\ell\le N,\ \ell\text{ primo}}\frac{\log\ell}{\ell-1}
       +BL\pi(N)\ll NL/B+BN.
\]
Aquí \(v_\ell(k!)=k/(\ell-1)+O(L/\log\ell)\) y la última suma sobre primos se estima por sumación parcial. Se obtiene (8). En la ventana, cada aparición de una columna repetida cuesta entonces \(O_c(1/\sqrt L)\).

### 4.2. Comparar dos huecos cortos

Ordenemos los índices de la columna. Por (6) todos sus huecos son de longitud \(g\ge y/L\). Si dos tienen longitudes \(d\le D\) y productos \(U,V\), entonces \(U\ne V\). El primo que inicia el intervalo posterior divide su producto y supera todos los factores del anterior. Ambos productos son divisibles por \(d!\), por la integridad de los coeficientes binomiales. Como \(d<q\) y \(U\equiv V\equiv1\pmod q\),
\[
 qd!\mid |U-V|,\qquad
 y\le DL-\log(d!)\le d(L-\log d+1)+(D-d)L. \tag{9}
\]
Fijemos \(0<\varepsilon<1/4\). Hay a lo sumo \(O_{a,\varepsilon}(1)\) huecos con \(g< y/((a+\varepsilon)L)\). En efecto, dos de ellos con \(D-d\le\eta y/L\) darían por (9) y \(\log d\ge(1-a)L-\log L\)
\[
 y\le \left(\frac{a+(\log L+1)/L}{a+\varepsilon}+\eta\right)y<y
\]
para \(\eta=\varepsilon/(3(a+\varepsilon))\) y \(N\) grande. El intervalo de longitudes posibles se cubre con un número acotado de segmentos de anchura \(\eta y/L\).

La primera aparición y los extremos derechos de esos huecos cortos cuestan \(o(1)\) en conjunto por (8). Para los demás huecos \(p_{i-1}<p_i\),
\[
 \frac{y}{p_iL}\le(a+\varepsilon)\frac{p_i-p_{i-1}}{p_i}
 \le (a+\varepsilon)\log\frac{p_i}{p_{i-1}}.
\]
La suma telescópica completa es a lo sumo \((a+\varepsilon)\log(1/c)\). Haciendo tender \(\varepsilon\) a cero resulta (7).

Incluso sin cota inferior sobre \(y\), la primera aparición y (6) para las demás dan la cota uniforme
\[
 \sum_p w_{pq}\le 1+\log(1/c). \tag{10}
\]

## 5. Emparejamiento simultáneo

Consideramos el grafo bipartito con los primos \(p>2\) a la izquierda y los primos \(q\) a la derecha, uniendo \(p\) a \(q\) si \(q>p^{3/2}\) y \(q\parallel F_p\). Cada fila tiene finitos vecinos. Para \(p\le N\), sea \(D(N)\) el máximo tamaño de un emparejamiento en este grafo, permitiendo provisionalmente que un primo aparezca una vez en cada lado.

### 5.1. La constante uniforme

Tomemos \(a=1/2\) y \(c=e^{-1/a}=e^{-2}\). En las filas \(cN<p\le N\) asignamos a cada arista el peso \(\log q/(pL)\). Por (4) y la primera consecuencia de (5), la suma total es
\[
 (1-c+o(1))N/L. \tag{11}
\]
En efecto, \(\log p/L=1+o(1)\) uniformemente en la ventana y el número de filas es \((1-c+o(1))N/L\). Cada fila cuesta como máximo uno.

Por el teorema bipartito de König [6], una cubierta mínima por vértices tiene el tamaño de un emparejamiento máximo. Denotemos las filas de la cubierta por \(R\) y sus columnas por \(T\). Hay a lo sumo \(\pi(N)\) columnas porque todas las filas forman una cubierta. Se pagan primero las filas de \(R\). En el resto, cada arista pertenece a alguna columna de \(T\).

Las columnas de \(T\) con \(\log q\le\sqrt N\) cuestan \(o(N/L)\) en total por la segunda consecuencia de (5). Las otras cuestan a lo sumo \(1+o(1)\) cada una por (7), pues \(a\log(1/c)=1\), o por la cota trivial de la aparición única. Así
\[
 (1-c+o(1))N/L\le |R|+|T|+o(N/L).
\]
Esto da el resultado local en la ventana y \(D(N)\ge(1-e^{-2}-o(1))\pi(N)\).

### 5.2. Una sola elección para cada primo del lado izquierdo

Procesamos los primos **izquierdos** en orden creciente. Aceptamos \(p\) si se pueden asignar vecinos distintos a todos los aceptados y a \(p\), permitiendo cambiar las elecciones anteriores. El conjunto de filas aceptadas hasta \(N\) es maximal por inclusión entre los que admiten asignación, pues una fila rechazada no se podría añadir después sin que se hubiera podido añadir en su turno.

Ese conjunto también tiene cardinal máximo. En efecto, al comparar una asignación con un emparejamiento mayor, la diferencia simétrica ofrecería un camino alternante con una arista más del emparejamiento mayor. Al invertir las aristas del camino se cubriría una fila adicional sin perder las ya cubiertas. Esto contradice la maximalidad. Por tanto hay exactamente \(D(N)\) aceptados hasta cada \(N\).

El árbol de asignaciones de los primeros \(j\) aceptados tiene ramificación finita y nodos a cualquier profundidad. Eligiendo sucesivamente un hijo que admita extensiones arbitrariamente largas se obtiene una asignación global. Para evitar que un primo aparezca en ambos lados retiramos las parejas cuyo primo izquierdo aparezca en la derecha de la asignación global. Entre los primos izquierdos \(\le N\) retiramos a lo sumo \(\pi(N^{2/3})\), porque cada derecho \(q\le N\) procede de un izquierdo distinto \(p<q^{2/3}\). Así \(0\le D(N)-J(N)\le\pi(N^{2/3})\). Esta pérdida es \(o(\pi(N))\), lo que demuestra (1).

Para \(X\) grande sea \(N\) el mayor entero con \(N!\le X\). Entonces \(\log X\sim N\log N\), \(L_*(X)\sim N/L\) y todo \(p\le N\) da \(pq\le F_p\le p!\le X\). Resulta la cota para el límite inferior de (2). El uso de la misma familia en todos los cortes es importante para la siguiente sección.

## 6. Qué produce una pérdida fija de cobertura

Fijemos \(0<a<1/2\), \(c=e^{-1/a}\) y \(\delta>c\). Supongamos \(J(N)\le(1-\delta)\pi(N)\). Usamos ahora una cubierta mínima \((R,T)\) de **todo el grafo con filas hasta N**, de tamaño \(D(N)\le (1-\delta+o(1))N/L\). Solo contabilizamos el peso de las filas \(cN<p\le N\).

El peso total sigue siendo (11). Se pagan las filas de \(R\) y las columnas de \(T\) con \(\log q>N^{1-a}\), cada una por un coste \(\le1+o(1)\) por (7) y la elección de \(c\). Las columnas de \(T\) con \(\log q\le\sqrt N\) vuelven a costar \(o(N/L)\). Por diferencia, queda al menos \((\delta-c+o(1))N/L\) en las columnas intermedias de la cubierta
\[
 T_0=\{q\in T:\sqrt N<\log q\le N^{1-a}\}.
\]
Se deducen dos hechos simultáneos.

- Por (10) se tiene \(|T_0|\gg_{a,\delta}N/L\). En un emparejamiento máximo, **cada** vértice de una cubierta mínima debe ser usado. Cada arista del emparejamiento necesita al menos un vértice de la cubierta, las aristas son disjuntas y las cardinalidades coinciden. En particular, la asignación global anterior a la retirada usa todas esas columnas en su restricción a \(p\le N\). La retirada elimina a lo sumo \(o(N/L)\) parejas. Las restantes dan \(pq\le N\exp(N^{1-a})\), la primera parte de (3).
- Como el peso por fila no supera uno, hay \(\gg_{a,\delta}N/L\) filas con peso en \(T_0\) acotado inferiormente por una constante positiva. Cada arista pesa a lo sumo \(N^{1-a}/(cNL)\). En cada una de esas filas hay, por tanto, \(\gg_{a,\delta}N^aL\) primos distintos. Si se tienen \(k\) de ellos, los \(2^k-1\) productos de \(p\) por subproductos no vacíos dividen a \(F_p\). No se repiten ni dentro de una fila ni al cambiar de fila, pues el menor factor primo es \(p\). Esto da la segunda parte de (3).

Si \(\lambda=\liminf K(X)/L_*(X)<1\), escribamos \(d=1-\lambda\). Por (1), \(0<d\le e^{-2}\). Para todo \(0<a<1/\log(1/d)\), elegimos \(e^{-1/a}<\delta<d\). Hay alturas arbitrariamente grandes con \(J(N)\le(1-\delta)\pi(N)\), usando \(N!\le X<(N+1)!\) y \(J(N)\le K(X)\). Aplicando (3) y haciendo crecer \(a\) hasta el extremo se obtiene
\[
 \boxed{\limsup_{X\to\infty}
 \frac{\log\log(3+A(X))}{\log\log X}\ge\frac1{\log(1/d)},\qquad
 \limsup_{Z\to\infty}\frac{\log(1+K(Z))}{\log\log Z}
 \ge\frac{\log(1/d)}{\log(1/d)-1}.} \tag{12}
\]
Para la primera cota se toman \(X=N!+1\) y para la segunda \(Z=N\exp(N^{1-a})\). En particular, si \(\lambda<1\) entonces \(\limsup K(X)/L_*(X)=\infty\). Si \(\lambda\ge1\) es inmediato que el límite superior es al menos uno. Esto completa (2).

Por ejemplo, un déficit \(d=0{,}1\) obligaría al primer exponente de (12) a ser al menos \(1/\log 10=0{,}43429\ldots\). Este es un exponente en **doble logaritmo**. Para \(0<\gamma<1\), una función como \(\exp((\log X)^\gamma)\) cumpliría ese tipo de cota con exponente \(\gamma\), pero seguiría siendo \(X^{o(1)}\).

## 7. El tamaño que falta controlar

### 7.1. Qué impondría el fracaso del exponente 0,001

Supongamos \(\alpha<1/1000\). Elijamos \(\alpha<s<1/1000\), y luego \(b>1999\) tal que \((1+b)s<2\). Cada aparición \(p<q\le p^b\) con \(p\le N\), incluso sin la exigencia de multiplicidad uno, da un producto distinto \(pq\le N^{1+b}\). El orden de los factores recupera la pareja. De ahí
\[
 \sum_{p\le N}\ \sum_{p<q\le p^b,\ q\mid F_p}\log q
 \le bL\,A(N^{1+b}+1)\ll_{b,s} L N^{(1+b)s}=o(N^2). \tag{13}
\]
Las dos sumas recorren primos. Podemos por tanto exigir \(q>p^b\) en el grafo. En (11) se usa ahora (13) para descartar el tramo inicial, y las demás estimaciones se conservan al restringir las aristas. La depuración pierde como máximo \(\pi(N^{1/b})\) filas. Resultan el teorema 3 y las conclusiones de (1) a (3) para la nueva familia. Para pasar de la media a la afirmación sobre casi todas las filas se procede como al final de la sección 3, aplicando la estimación en \((cN,N]\) y dejando después que \(c\) tienda a cero.

En particular, si la conjetura completa fuese cierta, este argumento valdría para cada potencia fija \(b>1\). La familia puede depender de \(b\). Para \(b\) fijo el cálculo también muestra que si el exponente superior de la suma de (13) es igual a 2 en \(N\), entonces \(\alpha\ge2/(1+b)\).

### 7.2. Dos criterios de tamaño más accesibles que exigir una fracción del peso total

En el grafo original, \(q>p^{3/2}\) implica \(pq<q^{5/3}\). Por tanto, si \(\mathcal Q\) es el conjunto de primos derechos de la familia, o de todo el grafo contando una sola vez cada primo, basta
\[
 \boxed{\sum_{q\in\mathcal Q}q^{-1/600}=\infty
 \quad\Longrightarrow\quad\alpha\ge1/1000.} \tag{14}
\]
En efecto, si \(\alpha<s<1/1000\), escogiendo una pareja por cada primo derecho se obtiene \(\#\{q\le Y:q\in\mathcal Q\}\ll_s Y^{5s/3}\). La serie converge al sumar en intervalos diádicos porque \(5s/3<1/600\). El exponente del peso es menor que \(1/500\) en la nota anterior, y se aplica a un conjunto más restringido. No se afirma que la divergencia de una de esas dos series implique la de la otra.

El otro criterio mantiene la búsqueda en la banda pequeña. Con \(P\) tendiendo a infinito ponemos
\[
 R(P)=\sum_{P<p\le2P}\ \sum_{p<q\le p^{3/2},\ q\mid F_p}\log q.
\]
Un sumando cuesta como máximo \(\tfrac32\log(2P)\) y cada pareja produce un compuesto distinto \(\le(2P)^{5/2}\). Luego
\[
 \limsup_{P\to\infty}\frac{\log(1+R(P))}{\log P}\ge\frac1{400}
 \quad\Longrightarrow\quad \alpha\ge1/1000. \tag{15}
\]
En (15) no se descartan factores repetidos en la factorización. La sección 3 controla \(R(P)\) por arriba, mientras que (15) necesita una cota por abajo. Una fracción del peso que tienda a cero podría bastar holgadamente para (15). La desigualdad \(abc\) solo da el total de (4) y ese total es compatible con que casi todo el peso se concentre en un único primo enorme por fila.

Una consecuencia incondicional del recuento por producto de (2), con la misma dependencia de [2–3], es
\[
 \sum_{(p,q)\in\mathcal F,\ pq\le X}\frac{\log\log(pq)}{\log(pq)}
 \ge(1-e^{-2}-o(1))\log\log\log X.
\]
Se obtiene por sumación parcial, pues la derivada negativa del peso es \((\log\log x-1)/(x\log^2 x)\). Esto mantiene una serie divergente con filtro de tamaño y multiplicidad. El peso de (14) decrece mucho más deprisa.

## 8. Comprobación finita de ambos lados del umbral

Se buscaron parejas con \(2<p<2^{17}\), \(p<q<2^{30}\) y \(q\mid F_p\). Se encontraron y validaron **8 263 parejas** en 5 924 filas. Las 8 263 cumplen además \(q^2\nmid F_p\). En la tabla, «baja» y «alta» cuentan filas con al menos un divisor simple en \(p<q\le p^{3/2}\) y en \(p^{3/2}<q<2^{30}\), respectivamente. «Ambas» cuenta la intersección. La última columna corresponde a una única familia disjunta extraída de la banda alta de los datos.

| \(Y\) | Primos en \((Y,2Y]\) | Baja | Alta | Ambas | Familia disjunta |
|---:|---:|---:|---:|---:|---:|
| 4 096 | 464 | 154 | 179 | 60 | 179 |
| 8 192 | 872 | 304 | 271 | 102 | 269 |
| 16 384 | 1 612 | 524 | 447 | 150 | 445 |
| 32 768 | 3 030 | 991 | 682 | 226 | 682 |
| 65 536 | 5 709 | 1 900 | 964 | 333 | 962 |

En total, 4 945 parejas quedan en la banda baja y 3 318 en la alta. Hay 4 046 y 2 834 filas, respectivamente, con **956 en ambas**. Por ejemplo, \(17,61,137\) son primos, \(61^2<17^3<137^2\) y \(17\cdot61\cdot137\mid16!+1\). Una fila puede contribuir a ambos lados de la estimación. El emparejamiento bipartito de la banda alta cubrió las 2 834 filas y tras la depuración quedaron 2 825 parejas con 5 650 primos diferentes. Ningún porcentaje finito se extrapola al teorema 1, que permite divisores de cualquier altura.

Para **cada real** \(4096\le Y\le 65536\), las proporciones mínimas de los registros respecto de \(\pi(2Y)-\pi(Y)\) son

| Banda o selección | Mínimo exacto |
|---|---:|
| Baja | \(389/1234\) |
| Alta | \(963/5707\) |
| Ambas | \(111/1903\) |
| Familia disjunta | \(961/5707\) |

Se comprobaron los mínimos mediante \(j=\lfloor2Y\rfloor\), para el que \(\lfloor Y\rfloor=\lfloor j/2\rfloor\), y por un segundo cálculo que actualiza entradas y salidas en \(Y=p/2\) e \(Y=p\). Cada cota inferior usa solamente testigos positivos verificados. No se necesita que la búsqueda haya sido exhaustiva.

### 8.1. Comprobaciones y alcance de Lean

- `buscar.cpp` recorrió 54 400 027 primos impares hasta el corte. Usa productos de dos factores por paso y reducción vectorizada para localizar candidatos.
- `validar.cpp` comprobó por divisiones la primalidad de ambos extremos, la ausencia de duplicados y la divisibilidad con el factorial original módulo \(q^2\) mediante enteros de 128 bits. En `testigos.tsv` la tercera columna es \((F_p/q)\bmod q\). Un valor no nulo prueba la multiplicidad uno una vez probada la divisibilidad.
- `recuento.py` construyó la asignación de la sección 5 en el grafo finito y comprobó una cubierta del mismo tamaño antes de la depuración. `contraste.py` calculó directamente los factoriales enteros, confirmó los residuos y comprobó en cada fila la divisibilidad por \(p\) multiplicado por el producto de todos los primos registrados.
- `Radical1073.lean` comprueba (6) en su forma de divisibilidad, la cota entera base de (9) dados dos productos positivos distintos con sus congruencias, el paso logarítmico de (7) y la desigualdad finita que combina costes de filas y columnas. Para el recuento comprueba que \(p^3<q^2,\ q\le Y^3\) implican \(pq<Y^5\), y que si existen conjuntos de tales parejas válidas de cardinal al menos \(Y^{1/200}\) para enteros \(Y\) arbitrariamente grandes, se refuta la conjetura. Es una versión suficiente del criterio de crecimiento, con su hipótesis explícita.
- Los archivos se compilaron con Lean y Mathlib 4.24.0. El registro `lean.log` enumera los axiomas de los lemas indicados. La prueba asintótica, la implicación analítica de la sección 7, el emparejamiento infinito y el barrido numérico no se han formalizado aquí. La verificación externa de \(abc\) corresponde a otro proyecto y otra versión de Lean.

## 9. Balance y referencias

La conclusión más útil para el problema de tamaño es la separación entre la cantidad de primos y la suma de sus logaritmos. Los factores en la banda baja pueden aportar \(o(N^2)\) al peso total y, aun así, dar una potencia positiva de productos. Para pasar a la refutación sigue faltando demostrar una cota inferior como (15) en una sucesión no acotada, o la divergencia de (14).

1. [Erdős Problem a Day, informe del #1073](https://www.erdosproblemaday.com/report/1073). Definición del problema.
2. A. V. Sutherland, [Verification files for a Lean proof of the ABC conjecture](https://math.mit.edu/~drew/abc/), sección ClassicalABC, verificación fechada el 15 de diciembre de 2026. La propia página distingue la verificación de los enunciados formales de la revisión de los manuscritos.
3. OpenAI, [código del enunciado y demostración de la desigualdad clásica](https://github.com/openai/math/blob/main/lean/OAI/NumberTheory/ABC/Main.lean), lema `abc.variants.lt_constant_mul`.
4. NIST, [Digital Library of Mathematical Functions, §27.12](https://dlmf.nist.gov/27.12). Teorema de los números primos y consecuencias por sumación parcial.
5. [Sieve theory and gaps between primes, diapositiva 4](https://math.mit.edu/~drew/PrimeGapsOberwolfach3.pdf#page=4). Desigualdad de Brun–Titchmarsh para intervalos.
6. Princeton, [ORF 523, lección 6, teorema 1](https://www.princeton.edu/~aaa/Public/Teaching/ORF523/ORF523_Lec6.pdf#page=2). Teorema bipartito de König.
7. Como contexto, Convariance, [Distinct prime divisors of polynomially shifted factorials](https://hexagonmath.org/pdf/2612.01395v1), prepublicación. El error \(o(N)\) para todos los enteros podría absorber las filas \(p-1\). Aquí se trabaja con el conjunto de primos desde el inicio. La prueba escrita retoma los argumentos de huecos de `ESCAPE_1073.md` y de divisores compartidos de `EMPAREJAMIENTO_1073.md`.
