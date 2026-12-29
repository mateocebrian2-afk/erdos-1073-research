# Erdős 1073 · Cómo contar cada producto una sola vez

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, redactó el texto y ejecutó las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Al elevar los residuos factoriales a potencias invertibles se conservan todos los aciertos en 1, incluso sus multiplicidades. Se puede hacer que, al promediar sobre el residuo objetivo, contar los productos una sola vez conserve casi toda la media de los triples. La sección 2 lo prueba para la familia de la nota anterior. La sección 3 da una variante con una proporción positiva de los primos y un único parámetro entero. Falta acotar el recuento en el propio residuo 1. La sección 5 presenta dos verificaciones finitas de productos que dividen factoriales más uno.

## 1. Objetivo y distinción entre las dos variables

Sea \(A(x)\) el número de compuestos menores que x que dividen algún \(n!+1\) y sea
\[
 \alpha=\limsup_{x\longrightarrow\infty}
 \frac{\log(1+A(x))}{\log x}.
\]
Un exponente positivo refutaría la conjetura de crecimiento subpolinómico [1]. Trabajamos con logaritmos naturales. Escribimos
\[
 \mathcal I=\{Y<m\le 3Y/2:m\text{ impar compuesto}\},\quad
 M=|\mathcal I|\sim Y/4,\quad
 x_{mq}=(q-m)!\bmod q
\]
para primos \(3Y/2<q\le2Y\). Por Wilson, \(x_{mq}(m-1)!\equiv-1\bmod q\). Si en una fila m las columnas \(r<s\) dan ambas 1, entonces \(rs\mid(m-1)!+1\). Sea \(N_{\mathcal Q}(Y)\) el número de parejas distintas que cumplen esto en una familia \(\mathcal Q\) de primos. Se tiene
\[
 A(4Y^2)\ge N_{\mathcal Q}(Y). \tag{1}
\]
En la familia anterior, \(C_Y(0)\) suma el mínimo entre la multiplicidad de cada pareja y \(D_*=\lceil Y^{59/150}\log Y\rceil\). El objetivo anterior \(C_Y(0)\ge Y^{2/5}\) era suficiente para \(\alpha\ge1/300\), por \(N_{\mathcal Q}\ge C_Y(0)/D_*\). Directamente bastaría \(N_{\mathcal Q}(Y)\ge Y^{1/150-o(1)}\) en escalas no acotadas. La diferencia de exponentes corresponde al cambio de magnitud contada. Por sí sola no reduce la dificultad aritmética.

Usaremos dos variables independientes.

- La potencia \(e_m\), común a todas las columnas de la fila, cambia la etiqueta a \(x_{mq}^{e_m}\). Si \(\gcd(e_m,q-1)=1\), la etiqueta vale 1 exactamente cuando ya valía 1.
- El parámetro u elige el residuo buscado, \(1+a_q u\bmod q\), con \(a_q\) invertible. El problema original siempre corresponde a \(u=0\). Por el teorema chino del resto, al recorrer u un periodo completo \(\prod_{q\in\mathcal Q}q\), los residuos buscados son independientes y uniformes.

Fijamos para cada pareja una selección de filas. Sean \(M_{rs}\) su tamaño y \(Z_e(u)\) el número de parejas que alcanzan el objetivo en alguna de sus filas seleccionadas, contando una sola unidad por pareja. La media sin eliminar repeticiones y la media de productos distintos son
\[
 U=\sum_{r<s}\frac{M_{rs}}{rs},\qquad
 \lambda_e=\sum_{r<s}\frac{\#\{(x_{mr}^{e_m},x_{ms}^{e_m}):m\text{ seleccionado}\}}{rs}\le U. \tag{2}
\]
La fórmula es exacta porque cada par de etiquetas corresponde a una única clase módulo rs. En ambas construcciones todas las coincidencias en 1 siguen seleccionadas. Así \(Z_e(0)=N_{\mathcal Q}(Y)\) para todas las potencias permitidas.

### Lema de recuento en una clase lateral

Para un subgrupo de orden d de \(\mathbb F_q^\times\), cualquier clase lateral contiene las etiquetas de a lo sumo
\[
 O(Y^{2/3}d^{1/3}) \tag{3}
\]
filas. Si \(d>Y\) basta el recuento trivial. En otro caso, dos filas sucesivas en la clase a distancia h satisfacen
\[
 \left(\prod_{i=0}^{h-1}(m+i)\right)^d\equiv1\pmod q.
\]
El polinomio resultante tiene grado hd y los inicios son distintos módulo q. Para un corte H hay a lo sumo \(Y/H\) huecos mayores y \(\sum_{h\le H}hd\) menores o iguales. Tomando \(H=\lfloor(Y/d)^{1/3}\rfloor\) se obtiene (3). Funciona también para la etiqueta 1, con \(d=1\).

## 2. La familia anterior sin límite de multiplicidad en la media

Usamos la sección 3 de la nota anterior [2]. Para \(R=|\mathcal Q|\asymp Y/\log^2Y\) tenemos
\[
 q-1=2k_q n_q,\quad k_q\text{ primo},\quad
 Y^{0.088}\le k_q\le Y^{0.09},\quad P^-(n_q)>Y^{0.2}.
\]
El subgrupo \(H_q\) de orden \(n_q\) tiene índice \(2k_q\). Se seleccionan exactamente las filas con \(x_{mr}\in H_r\) y \(x_{ms}\in H_s\). El paso común a de [2] excluye \(1+au\) de todos los grupos cuando \(0<|u|\le\lfloor Y^{1/500}/(2a)\rfloor\). Además [2, sección 4] da
\[
 U\gg Y^{0.82}/\log^4Y. \tag{4}
\]
La cota se refiere a la media de triples. También se deduce de la cota inferior de la media truncada de [2], ya que el truncamiento sólo la reduce.

**Teorema 1.** Hay potencias enteras \(e_m\), iguales para todas las columnas de cada fila, que conservan los órdenes multiplicativos de todas las etiquetas, los valores de todos los caracteres de orden \(\le Y^{0.2}\), el conjunto de filas seleccionadas por pareja y todos los testigos exactos. Para ellas,
\[
 0\le U-\lambda_e\ll Y^{-1/60}U. \tag{5}
\]
En particular, en esta familia auxiliar la media (4) se mantiene contando como máximo uno por producto. El aislamiento del desplazamiento cero sigue siendo válido.

**Elección de las potencias.** Sea \(K=\operatorname{mcm}_q(2k_q)\), \(L=\operatorname{mcm}_q n_q\). Son coprimos. Elegimos por fila, independientemente, una unidad al azar con distribución uniforme módulo L, y tomamos \(e_m\) igual a esa unidad módulo L y a 1 módulo K. La elevación es un automorfismo en cada grupo y conserva cada clase lateral de \(H_q\). Todo carácter de orden \(\le Y^{0.2}\) tiene orden divisor de \(2k_q\), de donde la invariancia anunciada.

**Primer descarte para estimar la pérdida.** Las parejas con \(\gcd(n_r,n_s)>1\) son \(O(Y^{1.8})\). En efecto, comparten algún primo \(\ell>Y^{0.2}\) que divide a \(r-1\) y \(s-1\). El número de parejas está acotado por
\[
 \sum_{Y^{0.2}<\ell\le2Y}O((Y/\ell)^2)=O(Y^{1.8}).
\]
La cota para cada progresión usa que q es mayor que 1 y \(q-1\) es múltiplo positivo de \(\ell\). Aunque se perdieran todas las filas de esas parejas, el coste en (2) sería \(O(Y^{0.8})=o(Y^{-1/60}U)\).

**Órdenes pequeños.** Cada \(n_q\) tiene a lo sumo cuatro factores primos con multiplicidad para Y grande. Para cada divisor d de \(n_q\) de tamaño a lo sumo \(Y^{0.41}\), las etiquetas de orden d están en un subgrupo de ese tamaño. Por (3), las filas con alguno de los dos órdenes pequeños cuestan por pareja \(O(Y^{(2+0.41)/3})\). El coste agregado es
\[
 O\left(R^2Y^{-2+(2+0.41)/3}\right)\ll Y^{-1/60}U.
\]
Los descartes se hacen sólo para acotar un error. En particular, las filas con aciertos exactos siguen en la definición de \(Z_e\).

**Coincidencias entre otras filas.** En una pareja restante, sean \(d_r,d_s>Y^{0.41}\) los órdenes de una fila seleccionada y \(d=\min(d_r,d_s)\). Otra fila que coincida tras elevar a potencias ha de tener los mismos órdenes en cada coordenada. Por (3) hay \(O(Y^{2/3}d^{1/3})\) candidatas. La reducción de las unidades módulo L sobre las unidades módulo \(d_r d_s\) es sobreyectiva, y \(\gcd(d_r,d_s)=1\). Por tanto, en la segunda fila las imágenes son uniformes e independientes entre los elementos de sus órdenes respectivos. Condicionando en la primera fila, la probabilidad de coincidencia con una candidata es
\[
 \frac1{\varphi(d_r)\varphi(d_s)}\ll d^{-2}.
\]
Aquí \(\varphi(d_i)\gg d_i\) por el número acotado de factores. La probabilidad de repetición por fila es
\[
 O(Y^{2/3}d^{-5/3})=O(Y^{-1/60}).
\]
Las repeticiones entre las filas conservadas se pueden acotar sin compararlas con las descartadas, pues añadir filas nunca reduce el número de etiquetas distintas. Sumando con los pesos de (2), la pérdida esperada satisface (5), y alguna elección la alcanza.

**Qué se gana y qué falta.** La transformación puede separar coincidencias en otras etiquetas. Las repeticiones en 1 quedan exactamente como estaban. La prueba de (5) admite que todas las coincidencias auténticas estén entre las filas cuyo peso en la media se desprecia.

## 3. Una familia de densidad positiva y un solo parámetro

Dejamos ahora la familia específica del teorema 1. Para \(3Y/2<q\le2Y\) primo, definimos
\[
 L_q=P^+(q-1),\qquad S_q=(q-1)/L_q,\qquad
 \mathcal P_Y=\{q:Y^{0.04}\le S_q\le Y^{0.505}<L_q\}. \tag{6}
\]
Escribimos \(N^+(Y)=N_{\mathcal P_Y}(Y)\). Esta es la familia exacta usada en la primera comprobación de la sección 5.

**Teorema 2.** Para Y suficientemente grande, \(\mathcal P_Y\) contiene al menos el 3 % de los primos del intervalo. Hay una selección por clases multiplicativas y potencias \(e_m(v)\) con \(e_m(0)=1\) que preservan todas las etiquetas vistas por caracteres de orden \(\le Y^{0.505}\). Sea \(J=\lfloor Y^{1/100}\rfloor\). Con la elección de pasos de la sección 3.2, para todo v se tiene
\[
 Z_v(0)=N^+(Y),\qquad Z_v(u)=0\quad(0<|u|\le J).
 \tag{7}
\]
Si \(0\le v<\lceil Y^2\rceil\), salvo una fracción \(O(Y^{-1/200})\) de esos v,
\[
 \lambda_v=(1+o(1))M\sum_{r<s\text{ en }\mathcal P_Y}\frac1{rs}
 \asymp \frac{Y}{\log^2Y}. \tag{8}
\]
Aquí \(Z_v\) y \(\lambda_v\) son (2) con las potencias de parámetro v. La fórmula (8) es una media sobre u para cada v bueno. No se deduce de ella un valor en \(u=0\).

### 3.1. Densidad de los primos de (6)

Promediamos sobre los primos de \((3Y/2,2Y]\). Para \(0<b<1/2\) fijo escribimos
\[
 X_b(q)=\frac{1}{\log Y}\sum_{\ell\le Y^b,\ \ell\mid q-1}\log\ell
\]
con \(\ell\) primo. Bombieri–Vinogradov [3] y sumación parcial dan \(\mathbb E X_b=b+o(1)\). Para \(b=0.24\) también
\[
 \mathbb E X_b^2=\tfrac32 b^2+o(1),\qquad
 \operatorname{Var}X_b=\tfrac12 b^2+o(1).
\]
En efecto, los módulos de los términos cruzados son \(\ell\ell'\le Y^{0.48}\), con multiplicidad a lo sumo dos. Los pesos normalizados son acotados. El término cruzado principal es el cuadrado de \(\sum_{\ell\le Y^b}(\log\ell)/((\ell-1)\log Y)\), menos \(o(1)\) por la diagonal retirada. La diagonal verdadera es \(\sum_{\ell\le Y^b}(\log\ell)^2/((\ell-1)\log^2Y)=b^2/2+o(1)\), por el teorema de los números primos. En todas estas aplicaciones el error total se divide por \(\sim Y/(2\log Y)\), y se usa una potencia de ahorro arbitrariamente grande en [3].

Por la desigualdad unilateral de Chebyshev,
\[
 \Pr(X_{0.24}>0.04)\ge
 \frac{0.20^2}{0.20^2+0.24^2/2}+o(1)=\frac{25}{43}+o(1).
\]
Además, \(\Pr(L_q\le Y^{0.499})\le0.499+o(1)\). Para verlo se añade a \(X_{0.499}\) el peso de las potencias repetidas. El valor así obtenido es \(\log(q-1)/\log Y\ge1\) si \(L_q\le Y^{0.499}\). La corrección media es \(o(1)\). Hasta \(\ell^j\le Y^{0.4}\) se usa [3] y la convergencia de \(\sum_{\ell,j\ge2}\log\ell/\varphi(\ell^j)\), donde \(\ell\) es primo. Por encima, contar múltiplos de \(\ell^j\) cuesta en media a lo sumo
\[
 O\left(\log Y\sum_{\ell^j>Y^{0.4},\,j\ge2}\ell^{-j}\right)
 \ll (\log Y)Y^{-0.1}\sum_{\ell,j\ge2}\ell^{-3j/4}=o(1).
\]

Para \(Y^{0.499}<\ell\le Y^{0.505}\), Brun–Titchmarsh [4] en un intervalo de longitud \(Y/2\), seguido de Mertens [5], acota la proporción con alguno de esos divisores de \(q-1\) por
\[
 \left(\frac2{1-0.505}+o(1)\right)\log(0.505/0.499)<0.049
\]
para Y grande. Al restar ambas excepciones queda una proporción al menos \(25/43-0.499-0.049+o(1)>0.03\). El factor primo \(L_q>Y^{0.505}\) no entra en \(X_{0.24}\), así que \(S_q\ge Y^{0.04}\). La otra desigualdad se deduce de \(S_q\le 2Y^{0.495}\le Y^{0.505}\) para Y suficientemente grande.

### 3.2. Cómo se aísla el centro sin descartar ningún acierto

Sea \(H_q\) el subgrupo de orden \(L_q\), de índice \(S_q\). Existe un paso \(a_q\ne0\bmod q\) tal que \(1+a_qu\notin H_q\) para \(0<|u|\le J\). Por cada u se prohíben a lo sumo \(L_q\) pasos. En total son a lo sumo \(2JL_q=o(q)\), ya que \(L_q\le 2Y^{0.96}\). Los pasos se eligen antes de escoger las potencias. Pueden reunirse por el teorema chino del resto en un mismo entero, que podría ser muy grande. La longitud J se refiere a u.

Para cada q quitamos de la selección las clases laterales que contienen algún \(1+a_qu\ne0\bmod q\) con \(0<|u|\le J\). Ninguna es \(H_q\). Si el valor es cero no hay nada que quitar. Por (3) se pierden por primo a lo sumo
\[
 O(JY^{2/3}L_q^{1/3})=O(Y^{299/300}).
\]
Cada pareja conserva las filas que pasan ambas selecciones. Las potencias elegidas a continuación dejan cada clase lateral en sí misma, luego (7) será automática. La construcción aísla el centro deliberadamente. No se puede asumir que un intervalo así construido sea representativo del periodo.

### 3.3. Un parámetro común para todos los índices y primos

Sea \(K=\operatorname{mcm}_{q\in\mathcal P_Y} S_q\). Cada primo L que se da como algún \(L_q\) es mayor que todos los \(S_q\). Se elige un no cuadrado \(\eta_L\bmod L\) por cada L distinto. Existe un entero positivo C que cumple
\[
 C=0\bmod K,\qquad C=(1-\eta_L)^{-1}\bmod L
\]
para todos esos L. Tomamos \(B=\lceil\sqrt{2Y}\rceil\), escribimos \(m=i_m+Bj_m\) con \(0\le i_m,j_m<B\) y definimos
\[
 P_m(v)=1+i_m v+j_m v^2,\qquad
 e_m(v)=1+C(P_m(v)^2-1).
\]
Para v entero no negativo se obtienen exponentes positivos y \(e_m(0)=1\). Son 1 módulo \(S_q\). Módulo \(L_q\) valen \(C(P_m(v)^2-\eta_{L_q})\), que nunca se anula. Son por tanto unidades módulo \(q-1\). La acción sobre el cociente de orden \(S_q\) es la identidad, y todo carácter de orden a lo sumo \(Y^{0.505}\) tiene orden divisor de \(S_q\). Se deducen las invariancias y (7).

### 3.4. Prueba de la media de productos distintos

Sea \(R=|\mathcal P_Y|\asymp Y/\log Y\) y \(U_0=M\sum_{r<s}1/(rs)\asymp Y/\log^2Y\). Por la sección 3.2, \(U_0-U=O(Y^{-1/300}U_0)\).

Para acotar la pérdida de media podemos dejar aparte tres tipos de contribuciones.

1. Las parejas con \(L_r=L_s\) son \(O(Y^{2-0.505})\), sumando \((2Y/L)^2\) sobre \(L>Y^{0.505}\). Aun con M filas su coste relativo es \(O(Y^{-0.505}\log^2Y)\).
2. Las filas en que \(x_{mq}^{S_q}=1\) para alguna de las dos coordenadas son \(O(Y^{2/3}S_q^{1/3})=O(Y^{0.835})\) por columna, usando (3) y (6). Su coste relativo es \(O(Y^{-0.165})\). El recuento en cero sigue incluyendo esas filas.
3. En las filas restantes, \(x_{mq}^{S_q}\) tiene orden primo \(L_q\). Para comparar m y \(m'\) distintos, en cada coordenada expresamos esas dos potencias en una misma base del subgrupo de orden \(L_q\), con exponentes A y \(A'\) no nulos. La igualdad de las nuevas etiquetas implica
\[
 A e_m(v)-A'e_{m'}(v)=0\bmod L_q.
\]
El polinomio tiene grado a lo sumo 4 y no es idénticamente cero. Si \(A\ne A'\), el término constante no se anula. Si \(A=A'\), los dos polinomios \(P_m,P_{m'}\) son distintos porque sus dígitos son menores que \(B<L_q\) para Y grande. Tampoco son opuestos, pues ambos tienen constante 1 y \(L_q\) es impar. Sus cuadrados son distintos.

Para \(L_r\ne L_s\) se tienen a lo sumo 16 clases de v módulo \(L_rL_s\) que podrían dar colisión. Para v uniforme en el rango del teorema, su probabilidad es
\[
 \le 16\left(\frac1{L_rL_s}+\frac1{\lceil Y^2\rceil}\right)\ll Y^{-1.01}.
\]
Hay a lo sumo \(M^2\) comparaciones por pareja. La pérdida esperada por el tercer motivo es \(O(Y^{-0.01}U_0)\). Por Markov, salvo una fracción \(O(Y^{-1/200})\) de los parámetros, esta pérdida es a lo sumo \(Y^{-1/200}U_0\). Sumando los costes se obtiene (8). En particular, el error relativo total para los v buenos es \(O(Y^{-1/300})\). El tamaño acotado de v no da una cota similar para el coeficiente C.

### 3.5. Qué exigiría una refutación

Para cada v, incluso \(v=0\),
\[
 \frac{1}{2J+1}\sum_{|u|\le J} Z_v(u)=\frac{N^+(Y)}{2J+1}.
\]
Por (8), si en una sucesión no acotada de Y algún v bueno satisficiera
\[
 \frac{1}{2J+1}\sum_{|u|\le J} Z_v(u)\ge \frac{\lambda_v}{Y}, \tag{9}
\]
entonces \(N^+(Y)\gg Y^{1/100}/\log^2Y\) y \(\alpha\ge1/200\). Esta formulación no prueba (9). Cambiar v deja fijo el numerador de la media corta y, por construcción, toda la masa contabilizada en esa media se concentra en un único punto. Una manera directa de alcanzar el exponente anterior \(1/300\) sería demostrar \(N^+(Y)\ge Y^{1/150-o(1)}\) a lo largo de una sucesión no acotada.

## 4. Un segundo primo más grande con el primero ya fijado

Esta vía usa directamente las filas con un factor primo auténtico. Sea
\[
 F_m=(m-1)!+1,\quad
 \mathcal M_r=\{Y<m<r:m\text{ impar compuesto},\ r\mid F_m\},\quad
 H(Y)=\sum_{Y<r\le2Y}|\mathcal M_r|.
\]
Aquí r siempre es primo. Sea \(W=\prod_{Y<r\le2Y}r\). Para \(Y^{5/3}<s\le Y^2\) primo y \(Y<r\le2Y\), contamos una vez el producto rs cuando existe \(m\in\mathcal M_r\) con \(s\mid F_m+Wt\). Denotamos el recuento por \(D_Y(t)\). Para Y grande, r y s se distinguen por el tamaño. El primo r divide el entero para todo t y en cero se tiene
\[
 A(2Y^3)\ge D_Y(0).
\]
La desigualdad estricta de tamaño se sigue de \(r<s\), \(r\le2Y\), \(s\le Y^2\) y de que no pueden ser simultáneamente primos \(2Y\) e \(Y^2\) para Y grande.

**Teorema 3.** Sobre un periodo de t dado por el producto de los primos s,
\[
 \mathbb E_t D_Y(t)=\big(\log(6/5)+o(1)\big)H(Y). \tag{10}
\]
El error es uniforme si se toma cualquier subcolección de las primeras incidencias.

Sin eliminar repeticiones la media es \(H(Y)\sum_s1/s\), pues W es invertible módulo s. Por Mertens, la suma tiende a \(\log(2/(5/3))\). La demostración de (3) con \(d=1\) se aplica también al intervalo \((Y,r)\), de modo que \(h_r=|\mathcal M_r|\ll Y^{2/3}\). Prescindimos para la cota inferior de \(s\le Y^{5/3}\log Y\), con coste \(o(H(Y))\) por Mertens. Si dos filas de la misma columna r dan la misma clase de t módulo s, entonces
\[
 s\mid (m-1)!-(m'-1)!.
\]
La diferencia es no nula y el logaritmo de su valor absoluto es \(O(Y\log Y)\). Admite a lo sumo \(O(Y)\) primos de este rango, de peso conjunto \(O(Y^{-2/3}/\log Y)\). El coste de las repeticiones es a lo sumo
\[
 O\left(\frac{Y^{-2/3}}{\log Y}\sum_r h_r^2\right)=O(H(Y)/\log Y).
\]
Esto prueba (10), sin hipótesis de independencia de factoriales. Si \(H(Y)=0\), ambos miembros se anulan.

**Limitación.** En esta vía se desconoce una cota inferior polinómica para \(H(Y)\) en índices compuestos. También falta transferir una parte suficiente de (10) a \(D_Y(0)\). Directamente bastaría \(D_Y(0)\ge Y^{1/300-o(1)}\) en escalas no acotadas para \(\alpha\ge1/900>0.001\). Las dos condiciones sobre la media y la transferencia son un método posible, no requisitos del enunciado original.

## 5. Comprobaciones con los factoriales originales

### 5.1. Primos de la familia (6)

Reutilizamos los 2 489 productos de [2] y verificamos de nuevo cada uno por primalidad y por \((m-1)!\bmod rs=rs-1\). Se aplican todas las condiciones de (6) y de \(\mathcal I\). El resultado de dos comprobaciones enteras es
\[
 \boxed{
 N^+(Y)\ge\frac{Y}{1100\log^2Y}
 \quad(2^{18}\le Y\le2^{22}).
 } \tag{11}
\]
Desde \(2^{20}\) hasta \(2^{22}\) se puede reemplazar 1100 por 550. La familia (6) es distinta de la de la nota anterior. Las cotas son para todos los Y reales de los intervalos, con los extremos incluidos.

| Y | Productos certificados en Y | Mínimo certificado desde Y hasta \(2^{22}\) |
|---:|---:|---:|
| 262 144 | 4 | 4 |
| 524 288 | 9 | 4 |
| 1 048 576 | 18 | 13 |
| 2 097 152 | 33 | 25 |
| 4 194 304 | 66 | 66 |

En particular \(N^+(Y)\ge4>Y^{1/150}\) en todo el intervalo certificado. La potencia \(Y^{1/150}\) aún es menor que 2 en estas escalas. Superarla en un intervalo finito aporta poca información sobre su comportamiento a grandes alturas.

**Primer control.** Sea \(t=\lfloor6Y\rfloor\). Se exige \(4m\le t\), \(3s\le t\), \(t<6m\), \(t<4r\). Para ambas coordenadas q se requiere
\[
 6^{101}S_q^{200}\le t^{101},\qquad (t+1)^{101}<6^{101}L_q^{200}.
\]
Son condiciones conservadoras en cada celda. La inferior \(Y^{0.04}\le S_q\) es automática en las filas aceptadas, pues \(S_q\ge2\) y \(Y<2^{25}\). Se acumulan los puntos de entrada y salida. En un tramo \(t\le6Y<c\) sin cambio de recuento y con \(2^j\le Y<2^{j+1}\), se usa
\[
 Y<c/6,\qquad
 \log Y\ge0.693 j+2(t-6\cdot2^j)/(t+6\cdot2^j).
\]
Se deduce de la serie de \(\log((1+z)/(1-z))\) y de \(\log 2>0.693\). El extremo superior se trata también como inicio de celda. Las cotas inferiores sucesivas por millón de \(N^+(Y)\log^2Y/Y\) son 981 desde \(2^{18}\) y 1 936 desde \(2^{20}\).

**Segundo control.** Se divide cada intervalo \([2^j,2^{j+1}]\) en 1 024 bloques cerrados de igual longitud. Se recalculan los factores de \(q-1\) y se cuentan sólo los testigos válidos en todo el bloque, imponiendo cada límite en el extremo más desfavorable. Los cuatro mínimos inferiores por millón, para \(j=18,19,20,21\), son 1 857, 982, 2 039 y 1 920. Ambos controles usan la misma lista de productos, con procedimientos distintos para las ventanas.

### 5.2. Primer factor cercano y segundo en \((Y^{5/3},Y^2]\)

Se han verificado 1 256 primeras incidencias para 1 225 filas impares compuestas con \(m<r<2m,\ r<2^{16}\). Se han calculado los máximos comunes divisores de los \(F_m\) de esas filas con el producto de los 54 400 028 primos menores que \(2^{30}\). Entre los factores obtenidos hay 271 productos distintos en la lista auxiliar con \(r<s\), \(r^5<32s^3\), \(s<m^2\). Cada producto se comprueba directamente mediante el factorial. No se necesitan todos los factores posibles de \(F_m\). Los 271 productos no se repiten en la lista de 2 489 de la sección anterior.

Para cada Y real se ha certificado
\[
 \boxed{D_Y(0)\ge \max\left(\frac{H(Y)}8,\frac{Y}{70\log Y}\right)
 \quad(8192\le Y\le32768).} \tag{12}
\]
Desde 4 096 hasta 32 768 se cumplen las cotas con denominadores 10 y 100. El número H de primeras incidencias en este intervalo se comprueba exhaustivamente por recurrencia módulo cada r.

| Y | \(H(Y)\) | Productos distintos certificados en la segunda banda |
|---:|---:|---:|
| 4 096 | 46 | 7 |
| 8 192 | 110 | 23 |
| 16 384 | 187 | 28 |
| 32 768 | 344 | 57 |

Para \(t=\lfloor2Y\rfloor\) se imponen \(r\le t<2m\), \(4s\le t^2\) y \((t+1)^5<32s^3\). Así el testigo sirve en toda la celda. Un primer programa recorre los t y otro comprueba 2 283 tramos definidos por puntos de salto. Ambos usan cotas racionales para los logaritmos. Los controles son inferiores, sin suponer completas las búsquedas de productos.

## 6. Qué queda abierto

El teorema 1 controla las pérdidas por coincidencia de etiquetas en una media auxiliar de la familia anterior. El teorema 2 conserva todos los valores de caracteres de orden hasta \(Y^{0.505}\) y produce una media de orden \(Y/\log^2Y\) con productos distintos. En ambas pruebas, retirar de la estimación de la media las filas de etiqueta 1 sale barato. Por eso esas pruebas no dan ninguna cota inferior positiva en el centro. La desigualdad (9), aún pendiente, equivale a controlar ese centro.

El teorema 3 fija exactamente uno de los dos primos, y la prueba numérica (12) comprueba el segundo sin alterar el factorial. Ninguna de (11) y (12) se extiende aquí a escalas no acotadas. No se ha establecido \(C_Y(0)\ge Y^{2/5}\) en esas escalas ni se ha refutado la conjetura.

## Referencias

1. [Erdős Problem a Day, problema 1073](https://erdosproblemaday.com/report/1073). Definición y criterio de dos primos.
2. RESIDUO_UNO_1073.md, nota anterior del proyecto incluida en el archivo de fuentes. Se usan las secciones 3 y 4 para la familia del teorema 1.
3. [Encyclopedia of Mathematics, Bombieri prime number theorem](https://encyclopediaofmath.org/wiki/Bombieri_prime_number_theorem). Distribución media de primos en progresiones.
4. H. L. Montgomery y R. C. Vaughan, forma de Brun–Titchmarsh para intervalos, teorema 2 de 1973, recogida en [TME–EMT, capítulo sobre cribas](https://archimede.pages.math.cnrs.fr/tme-emt-wiki/_downloads/7c45357d156132d1bf94ff51ee6d5c75/tme-emt-wiki.pdf#page=67).
5. [MathWorld, segundo teorema de Mertens](https://mathworld.wolfram.com/MertensSecondTheorem.html). Suma de recíprocos de los primos.
