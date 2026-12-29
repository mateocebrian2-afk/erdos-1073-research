# Erdős 1073 · Dos divisores para un mismo índice compuesto

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, el texto y las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Es posible aprovechar los casos en que \(q\mid d!-1\) y \(m=q-d\) es compuesto. Dos primos con el mismo m dan un producto válido. Para esta vía se prueba una cota en casi todos los desplazamientos de la congruencia, tras limitar la multiplicidad por producto. El desplazamiento cero, que corresponde al problema, sigue sin control asintótico. Se dan también un criterio de recuento en un intervalo más ancho y una estimación de los falsos positivos de una criba sobre m.

En el caso exacto, para cada Y real de \([2^{17},2^{21}]\) se certifican al menos \(Y/(50\log^2Y)\) productos distintos procedentes únicamente de índices m compuestos. El intervalo es finito.

## 1. Cómo aprovechar las diferencias pares

Usamos logaritmos naturales. Sea \(A(x)\) el número de compuestos menores que x que dividen algún \(n!+1\). Escribimos
\[
 \alpha=\limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x}.
\]
Para m impar y un primo \(q>m\), por Wilson
\[
 (m-1)!(q-m)!\equiv-1\pmod q.
\]
Por tanto, para todo entero t,
\[
 (q-m)!\equiv1+t\pmod q
 \quad\Longleftrightarrow\quad q\mid (1+t)(m-1)!+1. \tag{1}
\]
En lo que sigue un acierto exacto tiene \(t=0\). Cuando m es primo, Wilson proporciona además el factor m. Si m es compuesto y hay dos aciertos distintos \(r<s\) para el mismo m, se obtiene
\[
 rs\mid(m-1)!+1.
\]
Por ejemplo, \(1243=11\cdot113\), y los primos 1297 y 1753 dividen ambos \(1242!+1\). Las dos diferencias son 54 y 510. No se usa un factor automático en este ejemplo.

Consideremos exclusivamente
\[
 Y<m<r<s\le2Y,\qquad m\text{ impar compuesto},\qquad r,s\text{ primos}.
\]
Sea \(k_{rs}(t)\) el número de m que satisfacen (1) simultáneamente para r y s. Depende de t módulo rs. Ponemos
\[
 D=\lceil Y^{1/3}\log Y\rceil,\quad
 B_Y(t)=\sum_{Y<r<s\le2Y}\min(k_{rs}(t),D),\quad
 N_Y(t)=\#\{(r,s):k_{rs}(t)>0\}.
\]
Cada pareja representa un producto distinto, y \(rs<4Y^2\). Se tiene
\[
 A(4Y^2)\ge N_Y(0)\ge B_Y(0)/D. \tag{2}
\]
La cota no multiplica artificialmente las contribuciones de productos que aparezcan en varios factoriales.

## 2. Media y dispersión al cambiar el residuo

**Teorema 1.** Sea \(\mu_Y\) la media de \(B_Y\) en un periodo completo. Entonces
\[
 \mu_Y\sim c_0\frac{Y}{\log^2Y},\qquad
 c_0=\frac{2-2\log 2-(\log2)^2}{4}>0.
 \tag{3}
\]
En cualquier intervalo de T enteros consecutivos, si \(T\ge Y^{10/3}\log^4Y\), para todos salvo \(O(T/\log Y)\) de esos enteros se cumple
\[
 B_Y(t)\ge \tfrac12\mu_Y,\qquad
 N_Y(t)\gg Y^{2/3}/\log^3Y. \tag{4}
\]
Los productos de (4) dividen enteros de la forma \((1+t)(m-1)!+1\). El teorema permite que cero pertenezca siempre al conjunto excepcional.

### 2.1. La media sin limitar las multiplicidades

Fijados m, r y s, el teorema chino del resto da una sola clase de t módulo rs. Así, la media sin el límite D es
\[
 \sum_{\substack{Y<m\le2Y\\m\text{ impar compuesto}}}
 \frac12\left[
 \left(\sum_{m<r\le2Y}\frac1r\right)^2-
 \sum_{m<r\le2Y}\frac1{r^2}\right]. \tag{5}
\]
Las sumas en r y s se extienden sobre primos. Por el teorema de los números primos y sumación parcial, uniformemente en el intervalo,
\[
 \sum_{m<r\le2Y}\frac1r
 =\frac{\log(2Y/m)+o(1)}{\log Y}.
\]
El término de cuadrados de recíprocos en (5) aporta \(O(1)\) en total. Entre los impares, retirar los primos cuesta \(O(Y/\log^3Y)\). La suma de Riemann da el coeficiente
\[
 \frac14\int_1^2\log^2(2/u)\,du=c_0.
\]

### 2.2. Pérdida al limitar las repeticiones de cada producto

Para cada r,s se agrupan los índices m por su clase de t. Cuando una clase tiene \(k>D\) elementos, al ordenarlos hay a lo sumo \(Y/H\) huecos mayores que \(H=\lceil 2Y/D\rceil\). Quedan al menos \(k-1-Y/H\ge k/3\) huecos cortos para Y grande. Dos índices \(m,m+h\) en la misma clase verifican
\[
 rs\mid \prod_{i=m}^{m+h-1} i-1. \tag{6}
\]
En efecto, sus factoriales son congruentes módulo r y s al ser invertibles los factores de (1) en una clase con acierto. El entero de (6) es positivo y menor que \((2Y)^h\), de modo que tiene \(O(h)\) divisores primos mayores que Y. Para m y h fijos hay \(O(h^2)\) posibles parejas. Cada una determina una sola clase de t.

Al pasar a la media, cada clase pesa \(1/(rs)\le1/Y^2\). Si Δ es la pérdida por sustituir k por \(\min(k,D)\), se tiene
\[
 \Delta\ll Y^{-2}\sum_{Y<m\le2Y}\sum_{h\le H} h^2
 \ll H^3/Y\ll Y/\log^3 Y.
\]
Esto demuestra (3) y permite reducir la multiplicidad de orden \(Y^{2/3}\) de la cota elemental de la sección 3 a \(Y^{1/3}\log Y\) en el recuento ponderado. No se supone pequeña la pérdida individual en \(t=0\).

### 2.3. Segundo momento

Escribimos \(g_{rs}=\min(k_{rs},D)\), una función periódica módulo rs, y usamos coeficientes de Fourier normalizados por el periodo. Se resta la media de cada función. Las frecuencias no constantes tienen denominador reducido rs, r o s. Es necesario agrupar las de denominador primo antes de aplicar la gran criba.

Para denominador rs cada frecuencia pertenece a una única pareja. Por Parseval la suma de los cuadrados de sus coeficientes es a lo sumo
\[
 \sum_{r<s}\frac1{rs}\sum_{a\bmod rs}g_{rs}(a)^2\le D\mu_Y.
\]
La separación entre frecuencias reducidas distintas en el círculo es al menos \((2Y)^{-4}\).

Para denominador r, se promedia primero sobre la segunda coordenada del teorema chino del resto y se suman los resultados sobre todos los otros primos s. Denotemos esa función de \(a\bmod r\) por \(b_r(a)\). La contribución del par no ordenado \(\{r,s\}\) es a lo sumo
\[
 \frac1s\#\{Y<m<\min(r,s): m\text{ impar compuesto},\ (r-m)!\equiv1+a\pmod r\}.
\]
Cada m compatible con la coordenada r da una sola clase en la coordenada s. Para cualquier r y cualquier clase a, los m de la coordenada r tienen todos el mismo factorial módulo r. El argumento de los huecos de la sección 3 da \(O(Y^{2/3})\) índices. Si \(1+a\equiv0\pmod r\), no hay ninguno. Por tanto \(0\le b_r(a)\ll Y^{2/3}/\log Y\) y \(\sum_r r^{-1}\sum_a b_r(a)=2\mu_Y\). Por Parseval, la energía de las frecuencias agrupadas de denominador primo es \(O(Y^{2/3}\mu_Y/\log Y)\). Su separación es al menos \((2Y)^{-2}\).

La gran criba aditiva de Montgomery y Vaughan [2], en su forma dual aplicada a cada grupo de frecuencias, da
\[
 \sum_{t\in I}|B_Y(t)-\mu_Y|^2
 \ll (T+Y^4)D\mu_Y+(T+Y^2)\frac{Y^{2/3}\mu_Y}{\log Y}. \tag{7}
\]
Al dividir por \(T\mu_Y^2\), el lado derecho es
\[
 O\!\left((1+Y^4/T)Y^{-2/3}\log^3Y
 +(1+Y^2/T)Y^{-1/3}\log Y\right)=O(1/\log Y)
\]
en el rango indicado. Chebyshev y \(N_Y(t)\ge B_Y(t)/D\) prueban (4).

### 2.4. Cuánto se necesita en el residuo original

Por (2) y (3), si para una sucesión no acotada de Y se tuviera
\[
 \boxed{ B_Y(0)\ge Y^{-33/50}\mu_Y, } \tag{8}
\]
resultaría \(A(4Y^2)\gg Y^{1/150}/\log^3Y\), de donde \(\alpha\ge1/300\). La fracción requerida tiende a cero. La desigualdad (7) controla la cantidad de excepciones y no su posición. En particular, el valor \(t=-1\) es siempre excepcional porque un factorial de índice menor que un primo jamás es cero módulo ese primo. No se ha probado (8).

## 3. Un segundo criterio sin exigir que el índice sea primo

Sea \(I_Y\) el conjunto de todos los impares \(Y<m\le2Y\), con \(M=|I_Y|\) y \(P=\pi(2Y)-\pi(Y)\). Para \(X>2Y\), escribimos
\[
 h_q=\#\{m\in I_Y:q\mid(q-m)!-1\},\qquad
 H=\sum_{2Y<q\le X}h_q,\qquad V=\#\{2Y<q\le X:h_q>0\},
\]
con q primo. Sea L el número de filas m en las que hay algún acierto o m es primo. Se tiene
\[
 \boxed{A(X^2+1)\ge V+P-L\ge V+P-M.} \tag{9}
\]
En efecto, asignamos cada q a una sola fila que lo admite. A cada fila prima agregamos el propio m por Wilson. Los conjuntos de primos de las distintas filas son disjuntos, porque los q externos son mayores que \(2Y\). En una fila con k primos, si \(k\ge1\), emparejamos el menor con cada uno de los demás. Obtenemos \(k-1\) productos distintos, todos divisores de \((m-1)!+1\). Quedan ocupadas a lo sumo L filas.

**Lema de multiplicidad.** Si r es primo mayor que Y, un residuo fijo de \((m-1)!\bmod r\) entre \(Y<m\le2Y\), \(m<r\), aparece \(O(Y^{2/3})\) veces. Al ordenar los índices, hay a lo sumo \(Y/J\) huecos mayores que \(J=\lceil Y^{1/3}\rceil\). Para cada hueco \(1\le h\le J\), los inicios son raíces del polinomio no nulo
\[
 \prod_{i=0}^{h-1}(Z+i)-1\pmod r.
\]
Hay a lo sumo h raíces y los inicios son distintos módulo r. La cota es \(1+Y/J+\sum_{h\le J}h\).

Si se admiten todas las incidencias, incluso cuando se repite q, un producto puede repetirse en filas distintas. Su factor mayor siempre es un primo externo. Por el lema, cada producto se repite a lo sumo \(O(Y^{2/3})\) veces. Resulta
\[
 A(X^2+1)\gg Y^{-2/3}(H+P-L)_+. \tag{10}
\]
Aquí \(u_+=\max(u,0)\). Si \(X=Y^b\) para b fijo y \(H\ge M\) en escalas arbitrariamente grandes, el teorema de los números primos da \(\alpha\ge1/(6b)\).

**Objetivo cuantitativo para las congruencias exactas.** Con \(b=166\) basta probar, en una sucesión no acotada de escalas,
\[
 H\ge\frac15 M\sum_{2Y<q\le Y^{166}}\frac1q. \tag{11}
\]
Por Mertens [3], la suma de recíprocos tiende a \(\log 166>5\). Así (11) daría \(\alpha\ge1/996>0{,}001\). El 20 % se refiere a un valor de referencia calculable, no a una proporción demostrada. El término de referencia es la media exacta al cambiar 1 por \(1+t\) en la congruencia para cada q y promediar en un periodo común.

### 3.1. Dónde cambia el signo del exceso para casi todos los desplazamientos

Pongamos \(W=\prod_{Y<p\le2Y}p\) sobre primos y sustituyamos \(1\) por \(1+Wt\) en la definición de H, obteniendo \(H(t)\) con \(H(0)=H\). Esta elección conserva simultáneamente los P factores automáticos de las filas primas. En esta sección los q son estrictamente mayores que \(2Y\), por lo que W es invertible módulo q.

Sea \(e=\exp(1)\), \(X=cY^e\) con \(c>0\) fijo y \(T\ge Y^{2e-1}\log^3Y\). Con \(\nu=M\sum_{2Y<q\le X}1/q\), se tiene
\[
 \nu+P-M=
 \left(1-\frac{\log 2}{2}+\frac{\log c}{2e}+o(1)\right)\frac{Y}{\log Y}. \tag{12}
\]
Para \(c\ne c_*=\exp(e(\log 2-2))\simeq0{,}028656\), el signo de \(H(t)+P-M\) coincide con el de \(c-c_*\) salvo para \(O_c(T/\log Y)\) enteros de cualquier intervalo de longitud T.

**Prueba.** La estimación clásica del error del teorema de los números primos [4] permite escribir, por sumación parcial,
\[
 \sum_{2Y<q\le X}1/q
 =\log\log X-\log\log(2Y)+o(1/\log Y)
 =1+\frac{(\log c)/e-\log2}{\log Y}+o(1/\log Y).
\]
Junto con \(P\sim Y/\log Y\) y \(M=Y/2+O(1)\), se obtiene (12).

Para la varianza, cada m aporta una clase de t módulo q, y dos m aportan la misma clase si y sólo si sus factoriales coinciden módulo q. La energía de las frecuencias no constantes en q es a lo sumo el número de parejas ordenadas de filas con el mismo factorial módulo q, dividido por q. Para \(q\le Y^2\), el lema de multiplicidad y Mertens dan una energía total \(O(Y^{5/3})\). Para \(q>Y^2\) la diagonal aporta \(O(Y)\). Cada diferencia no nula de dos factoriales tiene logaritmo en valor absoluto \(O(Y\log Y)\), luego a lo sumo \(O(Y)\) divisores primos mayores que \(Y^2\). Con el peso \(1/q\le Y^{-2}\), la contribución de las \(O(Y^2)\) parejas no diagonales es \(O(Y)\). La gran criba en las dos bandas da
\[
 \sum_{t\in I}|H(t)-\nu|^2
 \ll_c (T+Y^4)Y^{5/3}+(T+X^2)Y.
\]
La afirmación se sigue de Chebyshev al nivel de una constante positiva por \(Y/\log Y\). El cambio de signo concierne al exceso respecto de todas las filas. Un signo negativo es compatible con que existan productos válidos.

### 3.2. Una serie que incluye los productos de dos primos externos

Para \(Y=2^j\), \(j\ge2\), conservemos para cada primo \(2Y<q\le Y^{499}\) cualquier conjunto de
\[
 t_q=\min\!\left(h_q,\left\lceil (Yq^{-1/499})^{3/4}\right\rceil\right)
\]
filas que lo admitan. Sean \(T_j=\sum_q t_q\), \(M_j=M\), \(P_j=P\). Denotemos por \(\mathcal U\) el conjunto de semiprimos con dos factores primos distintos que dividen algún factorial más uno. Entonces
\[
 \sum_{j\ge2}\frac{(T_j+P_j-M_j)_+}{2^j}
 \ll\sum_{u\in\mathcal U} u^{-1/998}. \tag{13}
\]
En efecto, repitamos la formación de parejas de la sección 3 con las incidencias conservadas, agregando los factores de Wilson. Si \(u=rs\) con \(r<s\), s es externo y el producto aparece a lo sumo \(t_s\) veces en un bloque. Como \(Y\ge s^{1/499}\), la suma de estos costes divididos por Y está acotada por
\[
 \sum_{Y=2^j\ge s^{1/499}}
 \left(Y^{-1/4}s^{-3/(4\cdot499)}+Y^{-1}\right)
 \ll s^{-1/499}\le u^{-1/998}.
\]
Se suman términos no negativos. La divergencia del lado izquierdo de (13) implicaría \(\alpha\ge1/998\) por agrupación diádica del derecho. Bastaría \(T_j\ge M_j\) en un conjunto de j cuya suma de recíprocos diverja. Esta serie incluye pares externos nacidos de m compuesto. La serie de la totiente de los cocientes de Wilson de la nota anterior sólo aprovechaba índices m primos.

## 4. Si se conserva el requisito de que m sea primo

El argumento siguiente acota los falsos positivos en un conjunto arbitrario de índices, incluso cuando éste se ha seleccionado mediante congruencias factoriales. Es independiente del uso de los índices compuestos en las secciones anteriores.

Fijamos \(b=500\), \(z=\lfloor(\log Y)^b\rfloor\), \(\eta=1/\log\log Y\), y denotamos por \(\mathcal L\) el conjunto de primos impares hasta z, de tamaño K. Se entiende que Y es suficientemente grande para que \(z<Y\) y \(\eta<1/2\). Para m impar, llamamos favorables a los \(a\in\mathcal L\) tales que
\[
 (a,m)=1,\qquad a^{(m-1)/2}\equiv\left(\frac a m\right)\pmod m,
 \tag{14}
\]
con símbolo de Jacobi. Retenemos m si al menos \((1/2+\eta)K\) bases son favorables.

**Teorema 2.** Todos los primos de \((Y,2Y]\) son retenidos. Entre los impares compuestos de ese intervalo son retenidos a lo sumo
\[
 Y^{1/500+o(1)}=o(Y^{1/499}).
 \tag{15}
\]
La afirmación para primos es el criterio de Euler. Damos una prueba de la cota para compuestos.

### 4.1. Exclusión de cuadrados

Toda base favorable satisface \(a^{m-1}\equiv1\pmod m\). Si \(r^2\mid m\) para un primo impar r, las bases favorables y sus productos pertenecen a un subgrupo módulo \(r^2\) de tamaño a lo sumo \(r-1\). Esto se debe a que el grupo de unidades es cíclico de orden \(r(r-1)\) y \(r\nmid m-1\).

- Si \(r\le\log^2z\), Siegel–Walfisz [5] para módulos hasta \(\log^4z\) muestra que esas clases contienen a lo sumo \((1/r+o(1))K\) bases, uniformemente.
- Para \(\log^2z<r\le z/\log^2z\), contar todos los enteros de esas clases da a lo sumo \(z/r+r=o(K)\).
- Para \(z/\log^2z<r\le z\), hay \(\gg K^2\) productos distintos de dos bases favorables, de tamaño a lo sumo \(z^2\). Las clases admiten a lo sumo \(z^2/r+r=O(z\log^2z)=o(K^2)\) enteros.
- Si \(r>z\), tomamos \(k=\lfloor\log(r^2-1)/\log z\rfloor\ge2\). Los productos de k bases favorables distintas son menores que \(r^2\). Su número es al menos \({\lfloor K/2\rfloor\choose k}\). Por el teorema de los números primos, \(k\le\log(2Y)/\log z\) y \(\log(K/(3k))\ge (1-1/b-o(1))\log z\). Como \(k\ge(2/3)\log(r^2-1)/\log z\), el logaritmo del número de productos es al menos \((4/3)(1-1/b-o(1))\log r>\log r\).

Los cuatro casos son incompatibles con la proporción requerida. El entero m retenido es libre de cuadrados.

### 4.2. Un carácter cuadrático con sesgo

Supongamos m compuesto y elijamos un primo \(r\mid m\) con \(u=v_2(r-1)\) mínimo. Entonces \(h=v_2(m-1)\ge u\), pues todos los factores de m son 1 módulo \(2^u\). Para cada base favorable, elevamos (14) módulo r al exponente impar \((r-1)/2^u\). Por el criterio de Euler módulo r obtenemos
\[
 \left(\frac a m\right)=
 \begin{cases}
 1 & h>u,\\
 (a/r) & h=u .
 \end{cases}
\]
Por consiguiente, o bien \(t=m\) o bien \(t=m/r>1\) es un impar libre de cuadrados con
\[
 \sum_{a\in\mathcal L}\left(\frac a t\right)\ge2\eta K. \tag{16}
\]

### 4.3. Recuento de los t y recuperación de m

Para \(N<t\le2N\le4Y\) los caracteres de Jacobi considerados son primitivos de conductores distintos. Afirmamos que el número de t que satisfacen (16) es a lo sumo \(N^{1/b}Y^{o(1)}\), uniformemente en esos intervalos. Si \(N<z\), basta la cota trivial. En otro caso pongamos \(k=\lfloor\log N/\log z\rfloor\). Al elevar la suma de caracteres a la potencia k obtenemos coeficientes \(c_n\) que cuentan productos ordenados de k primos de \(\mathcal L\), con \(n\le z^k\le N\). La gran criba cuadrática de Heath-Brown en su forma para coeficientes generales [6, fórmula (2)] da, para todo \(\varepsilon>0\),
\[
 \sum_t\left|\sum_{a\in\mathcal L}(a/t)\right|^{2k}
 \ll_\varepsilon N^{1+\varepsilon}
 \sum_{n_1n_2\ {\rm cuadrado}} c_{n_1}c_{n_2}
 \le C_\varepsilon N^{1+\varepsilon}(2k)^k K^k.
\]
En la última desigualdad se emparejan las \(2k\) posiciones de un producto cuadrado de primos iguales por parejas. Hay a lo sumo \((2k)^k\) emparejamientos y \(K^k\) asignaciones. Dividir por \((2\eta K)^{2k}\) acota el recuento por
\[
 \ll_\varepsilon N^{1+\varepsilon}\left(\frac{k}{2\eta^2 K}\right)^k.
\]
Como \(\log(K/k)\ge(1-1/b-o(1))\log z\), \(\log(1/\eta)=o(\log z)\) y \(k\log z=\log N+O(\log z)\), resulta la afirmación al ser \(\varepsilon\) arbitrario.

Si \(t=m\) ya hemos acabado. Si \(t=m/r\), para t fijo consideramos el subgrupo de unidades módulo r generado por las bases favorables a m. Su orden g divide \(r-1\) y \(m-1\) porque el grupo es cíclico. Por tanto \(g\mid t-1\). El número de elecciones para g es a lo sumo \(\tau(t-1)=Y^{o(1)}\). Además
\[
 g\ge r^{1-1/b}Y^{-o(1)}.
\]
En efecto, para \(r>z\) se cuentan los productos de \(\lfloor\log(r-1)/\log z\rfloor\) bases favorables distintas, todos menores que r, como en la sección 4.1. El redondeo cuesta \(O(\log z)=o(\log Y)\) en el logaritmo. Para \(r\le z\) la cota es trivial con el mismo tipo de error.

Así \(r=1+jg\) con \(j\le (2Y/N)^{1/b}Y^{o(1)}\). Al multiplicar por el número de t en el intervalo y sumar en los \(O(\log Y)\) intervalos diádicos se obtiene (15).

**Aplicación.** En el conjunto de m impares distintos con \(Y<m<q\le2Y\) y \(q\mid(q-m)!-1\) para algún primo q, sean R el número de m primos y J el número de m retenidos. Uniformemente,
\[
 0\le J-R\le Y^{1/500+o(1)}.
\]
Si \(J\gg Y^{1/499}\) en una sucesión no acotada, se tendría \(R\gg Y^{1/499}\) y \(\alpha\ge1/998\). La misma condición fuerza la divergencia del criterio de totiente para Wilson. En efecto, cada m primo retenido aporta un q con \(D(W_m)=1-\varphi(W_m)/W_m\ge1/(2Y)\), donde \(W_m=((m-1)!+1)/m\). Por tanto el bloque aporta una constante positiva a \(\sum_{p\ {\rm primo}}(D(W_p)/p)^{1/998}\), y se pueden extraer bloques disjuntos. El teorema limita los falsos positivos, pero falta la cota inferior para J. El exponente 500 en z es teórico y no se ha usado en los cálculos finitos.

## 5. Datos certificados para el residuo exacto

### 5.1. Diferencias pares próximas

Se enumeraron los primos \(q<2^{22}\) y las diferencias pares \(2\le d<q/2\) con \(q\mid d!-1\). Resultaron 74 165 incidencias y 72 574 valores distintos de \(m=q-d\). Entre las incidencias, 10 555 tienen m primo y 63 610 tienen m compuesto. Se verificó por separado la primalidad de q y la congruencia del factorial original módulo q. Para cada m se formaron todas las parejas de primos externos y, cuando m era primo, se añadió su factor de Wilson.

| Procedencia | Productos distintos |
|---|---:|
| m primo, se usa m como uno de los dos factores | 10 555 |
| m primo, ambos factores mayores que m | 244 |
| m compuesto, ambos factores mayores que m | 1 372 |
| Unión sin duplicados | 12 171 |

El programa originales.cpp comprobó directamente para cada producto rs la primalidad de ambos factores y \((m-1)!\bmod rs=rs-1\). Todos los productos son distintos y menores que \(2^{44}\). Esto es una cota inferior para A en ese punto, sin pretensión de enumerar todos los compuestos admisibles.

Para el recuento \(N_Y(0)\) de la sección 1 se conservaron exclusivamente los 1 372 productos de índice compuesto. Como en la lista no hay repeticiones, cada uno suma una unidad exactamente en \(s/2\le Y<m\). Los valores en las potencias de dos de la tabla son recuentos en la muestra.

| Y | Productos de índice compuesto |
|---:|---:|
| 131 072 | 29 |
| 262 144 | 44 |
| 524 288 | 81 |
| 1 048 576 | 159 |
| 2 097 152 | 262 |

El programa coincidencias.py recorre todos los tramos entre eventos, incluye las potencias de dos y trata el punto final. En \(a\le2Y<b\), con \(j=\lfloor\log_2(a/2)\rfloor\), usa \(Y\le b/2\) y
\[
 \log Y\ge j\frac{693147}{10^6}+2(z+z^3/3+z^5/5),
 \qquad z=\frac{a-2^{j+1}}{a+2^{j+1}}.
\]
Es la serie de la tangente hiperbólica inversa con términos positivos. Se comprueba la cota de \(\log2\) con los siete primeros términos en \(1/3\). El resultado, hacia abajo, es \(N_Y(0)\log^2Y/Y\ge0{,}020414\) en \([2^{17},2^{21}]\). En particular
\[
 \boxed{A(4Y^2)\ge N_Y(0)\ge Y/(50\log^2Y)\qquad(2^{17}\le Y\le2^{21}).}
\]
El segundo programa control.py verifica directamente la constante 1/50 recorriendo 3 932 160 intervalos de longitud 1/2 y el punto final. Esta cota utiliza una familia distinta de la que usaba m primo en IDENTIDAD_EXACTA_1073.md. Los 10 555 productos iniciales ya estaban en el paquete anterior.

### 5.2. Verificación del exceso sin multiplicidades

Para los 4 094 impares entre 5 y 8191 se calculó el máximo común divisor de \((m-1)!+1\) con el producto de los 54 400 028 primos menores que \(2^{30}\). Se obtuvieron 4 961 incidencias, incluidas 1 026 automáticas. Los primos encontrados se verifican por divisiones y sus productos por aritmética entera.

Para \(16\le Y\le4096\) se considera \(X=Y^3\), conservando sólo los primos conocidos \(q<2^{30}\). Escribimos \(t=\lfloor2Y\rfloor\) y usamos el corte conservador \(8q\le t^3\). En el recuento externo exigimos \(t<q\) y \(m\le t<2m\). Estas condiciones son suficientes en todo el intervalo \(t\le2Y<t+1\). Las filas automáticas sólo exigen \(m\le t<2m\).

| Y | M | P | V certificado | L en la muestra | V+P−M | V+P−L |
|---:|---:|---:|---:|---:|---:|---:|
| 128 | 64 | 23 | 59 | 47 | 18 | 35 |
| 256 | 128 | 43 | 131 | 101 | 46 | 73 |
| 512 | 256 | 75 | 251 | 181 | 70 | 145 |
| 1 024 | 512 | 137 | 554 | 381 | 179 | 310 |
| 2 048 | 1 024 | 255 | 930 | 716 | 161 | 469 |
| 4 096 | 2 048 | 464 | 1 639 | 1 316 | 55 | 787 |

En los 8 161 valores de t examinados, el mínimo de \((V+P-M)/M\) es \(50/2041\) y el de \((V+P-L)/M\) es \(1/3\). Para esta última cota, tanto V como L pertenecen a la misma muestra. La construcción de (9) vale para cualquier subcolección de incidencias verdaderas y da \(A(Y^6+1)\ge M/3\) en ese intervalo finito.

## 6. El paso que falta

La desigualdad (8) aborda los índices compuestos cercanos. La desigualdad (11) amplía el rango y permite contar incidencias sin comprobar la primalidad de m. Ambas se refieren al residuo exacto. La estimación (7) sigue siendo compatible con una cancelación casi completa en ese residuo en todas las escalas grandes. Los cálculos y las medias no demuestran la divergencia para el problema 1073.

## Referencias

1. [Erdős Problem a Day, informe del problema 1073](https://erdosproblemaday.com/report/1073). Enunciado y búsqueda finita.
2. H. L. Montgomery y R. C. Vaughan, [The large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf), teorema 1. Se usa su forma dual por igualdad de normas de una matriz y su adjunta.
3. [Segundo teorema de Mertens](https://mathworld.wolfram.com/MertensSecondTheorem.html). Recíprocos de primos.
4. M. Deléglise y J.-L. Nicolas, [On the Largest Product of Primes with Bounded Sum](https://cs.uwaterloo.ca/journals/JIS/VOL18/Deleglise/deleglise3.pdf), sección 3.2. Error clásico en el teorema de los números primos.
5. H. L. Montgomery y R. C. Vaughan, [Multiplicative Number Theory I, capítulo 11](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf), corolario 11.19 sobre Siegel–Walfisz.
6. Z. Liu, [Explicit quadratic large sieve inequality](https://arxiv.org/pdf/2505.09637), fórmula (2), que recoge la gran criba cuadrática de Heath-Brown.
