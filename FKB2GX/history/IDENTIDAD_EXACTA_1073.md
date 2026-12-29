# Erdős 1073 · La identidad factorial y el déficit de la totiente

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, el texto y las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Para los cocientes originales se certifica que, para todo valor real de \(Y\) entre \(2^{18}\) y \(2^{21}\), al menos \(Y/(4\log^2Y)\) primos \(p\) de \((Y,2Y]\) cumplen
\[
 1-\frac{\varphi(W_p)}{W_p}\ge \frac1{2Y}.
\]
Se demuestra además qué parte de este déficit viene forzada por la recurrencia factorial y las divisibilidades de Wilson de un bloque. Se obtiene una cota para los factores compartidos y una cota de rango para las factorizaciones. La extensión del resultado numérico a escalas arbitrariamente grandes sigue abierta.

## 1. Qué bastaría para la refutación

Sea \(A(x)\) el número de compuestos menores que \(x\) que dividen algún \(n!+1\), y sea \(\alpha=\limsup_{x\to\infty}\log(1+A(x))/\log x\). Para \(p\ge5\) primo escribimos
\[
 F_p=(p-1)!+1=pW_p,\qquad D(m)=1-\frac{\varphi(m)}m,\qquad D(1)=0.
\]
Por Wilson, \(W_p\) es entero. Si \(q\) es un primo que divide \(W_p\), entonces \(q\ge p\) y \(pq\mid F_p\), también si \(q=p\). El menor factor identifica a \(p\), por lo que todas las parejas distintas dan compuestos distintos.

Usamos la serie sin filtro de la nota TOTIENTE_1073.md. Con \(\sigma=1/998\) y \(0<s<1\), ponemos
\[
 G_s(u)=\lfloor u\rfloor+(u-\lfloor u\rfloor)^s,\qquad
 K_p(m)=p^{-2\sigma}G_\sigma(pD(m)),\qquad K=\sum_p K_p(W_p).
\]
La función \(G_s\) es creciente, subaditiva y mayor o igual que \(\max(u,u^s)\). Para la subaditividad basta sumar las partes fraccionarias. Si suman a lo sumo uno se usa la subaditividad de la potencia. Si suman más, la concavidad muestra que, a suma fija, el mínimo de la suma de las potencias se alcanza cuando una de las fracciones llega a uno. Como \(D(m)\le\sum_{q\mid m}1/q\), donde se suman primos distintos, para \(m\) sin factores menores que \(p\) vale
\[
 (D(m)/p)^\sigma\le K_p(m)\le\sum_{q\mid m}(pq)^{-\sigma}.
\]
La última desigualdad usa \(p/q\le1\). Si \(\alpha<\sigma\), se pueden sumar los productos distintos agrupándolos en intervalos diádicos, con una cota geométrica convergente. Por tanto
\[
 K=\infty\quad\Longrightarrow\quad\alpha\ge1/998>0{,}001.
\]
El argumento emplea el déficit completo. Las series anteriores restringidas a \(q>p^2\) no reciben aportación de las parejas cercanas consideradas aquí.

## 2. Un recuento en el que las repeticiones de p sí cuentan

Para \(Y\ge 4\) real definimos
\[
 \mathcal C(Y)=\{(p,q)\text{ primos}:Y<p<q\le2Y,\ q\mid W_p\},\qquad
 C(Y)=|\mathcal C(Y)|,\qquad R(Y)=\#\{p:\exists q,\ (p,q)\in\mathcal C(Y)\}.
\]
Sea \(L_p(Y)\) el producto de los \(q\) de esa fila, o 1 si está vacía. Sea \(r_p\) su número. Entonces
\[
 \boxed{\frac{C(Y)}{3(2Y)^{1/499}}\le
 S(Y):=\sum_{Y<p\le2Y} K_p(L_p(Y))
 \le\frac{C(Y)}{Y^{1/499}}.} \tag{1}
\]
En efecto, \(1-D(L_p)\le\exp(-r_p/(2p))\) y \(r_p\le p\). De \(1-e^{-x}\ge x/(1+x)\) resulta \(pD(L_p)\ge r_p/3\). Se usa \(G_\sigma(u)\ge u\) para la primera cota y la suma sobre parejas de la sección 1 para la segunda. Por otra parte, cada fila ocupada tiene \(D(W_p)\ge1/(2Y)\) y
\[
 \sum_{Y<p\le2Y}K_p(W_p)\ge (2Y)^{-1/499}R(Y).
 \tag{2}
\]
En particular, cualquiera de las siguientes condiciones bastaría para la divergencia de K.

- \(C(Y)\ge cY^{1/499}\) en una sucesión no acotada de escalas, con \(c>0\) fijo. Basta extraer ventanas disjuntas.
- \(C(2^j)\ge c\,2^{j/499}/j\) para todo j suficientemente grande. Basta incluso para un conjunto de j cuya suma de recíprocos diverja.

En sentido inverso, la convergencia de K implicaría \(C(Y)=o(Y^{1/499})\) para todo Y que tienda a infinito y \(\sum_j2^{-j/499}C(2^j)<\infty\). Una condición suficiente para la divergencia puede ser todavía más fuerte que una refutación de la conjetura.

### Identidad con diferencias pares

Si \(p<q\) y \(d=q-p\), entonces
\[
 -1\equiv(q-1)!\equiv(p-1)!(-1)^d d!\pmod q.
\]
Como d es par y \(p\ne q\), se obtiene
\[
 q\mid W_p\quad\Longleftrightarrow\quad d!\equiv1\pmod q. \tag{3}
\]
En particular, escribiendo \(P_d(Y)=\prod_{Y<p\le2Y-d,\ p,\ p+d\ {\rm primos}}(p+d)\), se tiene
\[
 \sum_{\substack{2\le d<Y\\d\ {\rm par}}}\log\gcd(d!-1,P_d(Y))
 =\sum_{(p,q)\in\mathcal C(Y)}\log q.
 \tag{4}
\]
El lado derecho está entre \(C(Y)\log Y\) y \(C(Y)\log(2Y)\). La suma de la izquierda incluye las condiciones de primalidad de ambos extremos. Una cota para los factores de \(d!-1\) que omita la primalidad de \(q-d\) no basta. Una cota inferior de orden \(Y^{1/499}\) para (4) en **todos** los bloques diádicos grandes bastaría, por el segundo criterio anterior.

## 3. Qué fuerza la recurrencia de un bloque

La siguiente comparación delimita el uso de la identidad exacta. La familia auxiliar conserva la recurrencia en un intervalo largo y la divisibilidad de Wilson en **todos** los primos de ese intervalo. La sucesión factorial auténtica es el miembro de parámetro cero.

Sea Y un entero grande y \(m=\lceil cY/\log Y\rceil\), con c una constante positiva fija. Tomemos
\[
 T_m=m!+t,\qquad T_n=nT_{n-1}\ (m<n\le 2Y),\qquad
 |t|\le m!/2,
\]
con t entero, y exijamos \(r\mid T_{r-1}+1\) para cada primo \(m<r\le2Y\). Sea \(V_p=(T_{p-1}+1)/p\) para \(Y<p\le2Y\).

**Teorema.** Si \(c\le 2\), para todo Y suficientemente grande el único t posible es cero. Para una constante c suficientemente grande,
\[
  S(Y)\le \min_t\sum_{Y<p\le2Y}K_p(V_p)
  \le S(Y)+O(Y^{-3/998}). \tag{5}
\]
En la cota superior se puede tomar un t estrictamente positivo. El error es sumable sobre \(Y=2^j\). Así, la divergencia de la suma diádica de los mínimos equivale a la de \(\sum_j 2^{-j/499}C(2^j)\). No se afirma que la divergencia de K para \(t=0\) equivalga a la de los mínimos.

**Paso 1. Congruencias obligatorias.** Escribamos \(P=\prod_{m<r\le2Y,\ r\ {\rm primo}}r\). Se tiene
\[
 T_{r-1}-(r-1)!=t\prod_{i=m+1}^{r-1}i.
\]
El producto es invertible módulo r. Por Wilson las condiciones equivalen exactamente a \(P\mid t\). El teorema de los números primos y Stirling dan \(\log P=(2+o(1))Y\) y \(\log(m!)=(c+o(1))Y\). Esto demuestra la rigidez para \(c<2\). Para incluir la frontera, sea \(\vartheta(x)=\sum_{r\le x,\ r\ {\rm primo}}\log r\). Un valor no nulo es posible exactamente si
\[
 \log(m!)+\vartheta(m)\ge\vartheta(2Y)+\log 2.
\]
Por la estimación clásica \(\vartheta(x)=x+O(x/\log^2 x)\) [3], el lado izquierdo es \(m\log m+O(m/\log^2m)\). Para \(c=2\) queda por debajo del derecho en \((2+o(1))Y\log\log Y/\log Y\). Si \(u\log u=2Y\) con \(u>1\), el menor m que admite otro valor es \(u+O(Y/\log^3Y)\) por monotonía y el teorema del valor medio. Este umbral sólo concierne a la existencia de otro valor compatible con Wilson.

Si \(t=Pj\), cada primo \(p<q\le 2Y\) divide \(V_p\) exactamente cuando divide \(W_p\), pues se puede dividir la congruencia por p módulo q. Ningún primo \(r<p\) divide \(V_p\). Para \(m<r<p\) el factor r aparece en \(\prod_{i=m+1}^{p-1}i\), y para \(r\le m\) también hay un múltiplo de r en ese intervalo porque \(2m<Y\) para Y grande. Por tanto \(L_p(Y)\mid V_p\) y se obtiene la primera desigualdad de (5).

**Paso 2. Eliminación simultánea de los factores opcionales.** Fijemos \(B=1001\), \(Z=Y^B\) y \(M=\pi(2Y)-\pi(Y)\). La fórmula
\[
 V_p=W_p+j\,\frac{P}{p}\prod_{i=m+1}^{p-1}i
\]
tiene coeficiente de j invertible módulo p. Se prohíbe una clase de j módulo p para evitar \(p\mid V_p\). Para cada primo \(2Y<r\le Z\), el coeficiente es invertible módulo r en todas las filas. Prohibimos las clases en que r divide alguna de ellas, a lo sumo M clases. Denotemos por \(g_r\) la fracción prohibida en cada módulo. Entonces \(g_r<1/2\) para Y grande y
\[
 \Lambda=\sum_r g_r\le \sum_{Y<p\le2Y}1/p + M\sum_{2Y<r\le Y^B}1/r
 \le a_B M
\]
con \(a_B\ge1\) fijo, por la estimación de Mertens para primos. La última suma sólo recorre primos.

Sea k el menor impar mayor o igual que \(20a_B M\). En \(1\le j\le H\), la intersección de las prohibiciones en cualquier conjunto I de módulos tiene cardinal \(H\prod_{r\in I}g_r+O(M^{|I|})\) por el teorema chino del resto, con constante de error a lo sumo 1. La desigualdad inferior de Bonferroni hasta orden impar k da como cota inferior del número de j válidos
\[
 H\left(\prod_r(1-g_r)-\sum_{i>k}\frac{\Lambda^i}{i!}\right)-(k+1)(ZM)^k .
\]
El producto es al menos \(e^{-2\Lambda}\). La cola es a lo sumo \(2(e/20)^{k+1}\), que es \(o(e^{-2\Lambda})\). Como \(k=O_B(Y/\log Y)\), el logaritmo del último error es \(O_B(Y)\). Tomamos \(H=\lceil e^{b_B Y}\rceil\), con \(b_B\) una constante suficientemente grande. La cota es positiva y basta elegir \(c>2+b_B\) para que \(P H<m!/2\). Los parámetros de la criba no dependen de c. Se cumple incluso \(t/m!\le e^{-\eta Y}\) para cierto \(\eta>0\) fijo.

**Paso 3. Coste del resto.** Con el j obtenido, los únicos divisores primos de \(V_p\) hasta Z son los de \(L_p(Y)\). Las potencias adicionales de esos primos no cambian el déficit. Como \(V_p\ll(p-1)!\) y todos sus factores son al menos p, hay \(O(Y)\) factores con multiplicidad. Luego
\[
 0\le D(V_p)-D(L_p(Y))\ll Y^{1-B}.
\]
Por subaditividad de \(G_\sigma\), y porque \(pY^{1-B}=o(1)\), el incremento de \(K_p\) es \(O(Y^{-B\sigma})\). Sumar las filas prueba (5). En la versión filtrada de la nota anterior, todos los factores cercanos se descartan por ser menores que \(p^2\), y queda sólo una cola sumable para esta elección auxiliar.

La construcción permite que t cambie de bloque a bloque. No produce una sucesión global con \(T_0=1\) distinta del factorial. Para la serie auténtica es necesario controlar los pares de (4) o aprovechar información adicional sobre el valor inicial exacto que obligue a aparecer otros factores.

## 4. Dos restricciones sobre la factorización auténtica

### Un factor compartido entre varias filas

Sean \(Y<p_1<\cdots<p_k\le2Y\) primos con \(k\ge2\) fijo. Entonces
\[
 \boxed{\log\gcd(W_{p_1},\ldots,W_{p_k})\ll_k Y(\log Y)^{1/k}.} \tag{6}
\]
En particular, cualquier factor compartido por dos filas es a lo sumo \(\exp(O(Y\sqrt{\log Y}))\), frente a un tamaño de las filas de orden \(\exp(\Theta(Y\log Y))\).

**Prueba.** Sean \(n_i=p_i-1\), \(A_i=n_i!\) y \(D_*=\gcd_i W_{p_i}\). Se tienen \(A_i\equiv-1\pmod {D_*}\). Para un entero \(H\ge1\) ordenamos las \((H+1)^k\) sumas \(\sum_i b_i n_i\) con \(0\le b_i\le H\), conservando repeticiones. Dos consecutivas distan \(O_k(Y/H^{k-1})\). Por diferencia hay coeficientes enteros \(a_i\), no todos nulos, con
\[
 |a_i|\le H,\qquad \left|\sum_i a_i n_i\right|\ll_k Y/H^{k-1}.
\]
Reducimos \(\prod_i A_i^{a_i}=U/V\) a términos coprimos. Esta fracción no es 1. Si j es el mayor índice con \(a_j\ne0\) y \(j>1\), el primo \(p_{j-1}\) divide \(A_j\) y no divide ningún factorial de índice menor. Para \(j=1\) basta \(A_1>1\). Como todos los factoriales son coprimos a \(D_*\), se tiene
\[
 D_*\mid U-(-1)^{\sum_i a_i}V\ne0.
\]
Para cada primo \(\ell\le2Y\), la fórmula de Legendre da
\[
 \left|\sum_i a_i v_\ell(A_i)\right|
 \ll_k \frac{Y}{H^{k-1}(\ell-1)}+H\frac{\log(2Y)}{\log\ell}.
\]
La suma de los valores absolutos ponderados por \(\log\ell\) es \(\log(UV)\). Usando \(\sum_{\ell\le2Y}\log\ell/(\ell-1)\ll\log Y\) y \(\pi(2Y)\ll Y/\log Y\) resulta
\[
 \log D_*\le \log 2+\log(UV)\ll_k Y\log Y/H^{k-1}+HY.
\]
Tomar \(H=\lceil(\log Y)^{1/k}\rceil\) demuestra (6).

**Consecuencia para la totiente.** Si una fila comparte un primo con otra, su déficit es al menos \(\exp(-C Y\sqrt{\log Y})\) para cierta constante C. Incluso multiplicando esa cota por el número de filas y tomando la potencia \(1/998\), se obtiene una cota inferior sumable en escalas diádicas. Para los primos cercanos de (3), el factor automático de la fila q es q en \(F_q\), y en general no divide \(W_q\). Por eso el recuento en (1) no exige que q aparezca en dos cocientes.

### Independencia multiplicativa

Sea Y entero grande. Para un conjunto de \(m_0\sim Y/\log Y\) primos de \((Y,2Y]\), sea \(R_*\) el rango racional de la matriz \((v_q(W_p))_{p,q}\), con columnas para todos los primos que aparecen. Entonces
\[
 \boxed{R_*\ge (1-o(1))\,\frac{Y\log\log Y}{\log^2Y}.} \tag{7}
\]
Se pueden, en particular, emparejar al menos ese número de filas con otros tantos divisores primos distintos, pues un menor no nulo contiene un término no nulo en su determinante.

**Prueba.** Para \(L=\lfloor Y/(2m_0)\rfloor\), los \((L+1)^{m_0}\) productos \(\prod W_p^{b_p}\), con \(0\le b_p\le L\), son distintos. Su inverso módulo \(Y!\) es \(\prod p^{b_p}\), porque \(pW_p\equiv1\pmod{Y!}\). Este último producto es a lo sumo \((2Y)^{Y/2}<Y!\) para Y grande. La unicidad de la factorización recupera los exponentes.

La proyección en \(R_*\) columnas independientes es inyectiva sobre el espacio de las filas. Los vectores de exponentes proyectados de esos productos son enteros no negativos cuya suma de coordenadas no supera \(LT\), con \(T=\sum_p\Omega(W_p)\le2Ym_0\), ya que todos los factores primos de \(W_p<p^p\) son al menos p. Por el recuento de composiciones débiles,
\[
 (L+1)^{m_0}\le {LT+R_*\choose R_*}
 \le \left[e(1+LT/R_*)\right]^{R_*}.
\]
Como \(LT\le Y^2\), una primera aplicación da \(R_*\gg Y\log\log Y/\log^2Y\). Reinsertar esta cota en \(\log(e(1+Y^2/R_*))\) lo acota superiormente por \(\log Y+O(\log\log Y)\). Esto da (7).

**Qué impondría la convergencia.** Para cualquier A fijo positivo, cada fila con un divisor primo \(q\le Y^A\) aporta al menos \((2Y^{A+1})^{-1/998}\) a K. Si K converge, tales filas son \(o(Y^{(A+1)/998})\). En particular, para \(A=248\) se podrían borrar todas ellas sin cambiar el equivalente de \(m_0\) para un bloque completo. La cota (7) seguiría siendo obligatoria usando sólo primos mayores que \(Y^{248}\). Una demostración de que el rango de esas columnas cae por debajo de (7) en una proporción fija en infinitas escalas bastaría para contradecir la convergencia. El cálculo siguiente aconseja prudencia con esta vía, a una altura de corte distinta.

## 5. Comprobaciones exactas

### Parejas cercanas

Se recorrieron los primos \(q<2^{22}\) y las diferencias pares \(2\le d<q/2\) con \(p=q-d\) primo. Los primos \(q\le8\) se descartan directamente porque \(2!\ne1\bmod q\) para los q impares posibles. La recurrencia de \(d!\bmod q\) usa dos factores por paso. Se encontraron 10 555 parejas, con 10 314 primos p distintos y 10 354 primos q distintos. Las 146 parejas en la zona común \(p\le16384\) coinciden exactamente con las de los datos anteriores al exigir \(p<q<2p\).

Un segundo programa comprueba la primalidad por divisiones, la ausencia de productos repetidos y la congruencia \((p-1)!\equiv-1\pmod{pq}\) para **cada** pareja con el factorial original. Esta comprobación basta para las cotas inferiores aunque se prescindiera de la exhaustividad de la búsqueda.

| Y | Parejas C(Y) | Filas distintas R(Y) |
|---:|---:|---:|
| 16 384 | 56 | 54 |
| 32 768 | 84 | 83 |
| 65 536 | 132 | 130 |
| 131 072 | 260 | 257 |
| 262 144 | 446 | 443 |
| 524 288 | 842 | 824 |
| 1 048 576 | 1 570 | 1 544 |
| 2 097 152 | 2 771 | 2 732 |

Para evitar la extrapolación entre potencias de dos, se activó cada pareja en \([q/2,p)\), controlando por separado el número de p activos. El programa recorre todos los puntos donde cambia alguno de los recuentos, las potencias de dos y el extremo final. Se obtienen, simultáneamente para cada Y real de los intervalos, las cotas siguientes. Los logaritmos son naturales.

| Intervalo de Y | Cota inferior comprobada para \(R(Y)\log^2Y/Y\) |
|---|---:|
| \([2^7,2^{21}]\) | 0,111829 |
| \([2^{12},2^{21}]\) | 0,180026 |
| \([2^{13},2^{21}]\) | 0,233338 |
| \([2^{18},2^{21}]\) | 0,259355 |
| \([2^{19},2^{21}]\) | 0,271739 |

Para el cálculo racional sea \(a\le 2Y<b\) un tramo de recuento constante y \(j=\lfloor\log_2(a/2)\rfloor\). Con \(z=(a-2^{j+1})/(a+2^{j+1})\) se usa
\[
 \log Y\ge j\frac{693147}{10^6}+2(z+z^3/3+z^5/5).
\]
Es la serie de la tangente hiperbólica inversa con términos positivos. Se comprueba la cota inferior de \(\log 2\) con sus siete primeros términos en \(1/3\). El denominador Y se acota superiormente por \(b/2\), y en el último punto se toma \(a=b=2^{22}\). Se multiplica la cota del cociente por un millón y se redondea hacia abajo.

Una segunda comprobación, control.py, toma sólo el menor q de cada p. La unión de las ventanas de esa fila es exactamente \([\min q/2,p)\). Recorre los 3 670 016 intervalos de longitud \(1/2\) y el extremo final. En cada intervalo \(t\le 2Y<t+1\), con t entero y \(b=2^{1+\lfloor\log_2(t/2)\rfloor}\), usa \(\log Y\ge0{,}693\lfloor\log_2(t/2)\rfloor+2(t-b)/(t+b)\) y \(Y\le(t+1)/2\). Esta comprobación de la constante 1/4 sólo necesita las parejas validadas.

Así, para todo \(2^{18}\le Y\le2^{21}\), las filas con \(D(W_p)\ge1/(2Y)\) son al menos \(Y/(4\log^2Y)\), y (2) da
\[
 \boxed{\sum_{Y<p\le2Y} K_p(W_p)\ge
 \frac{Y^{1-1/499}}{4\cdot2^{1/499}\log^2Y}.} \tag{8}
\]
La misma tabla implica \(A(4Y^2)\ge Y/(4\log^2Y)\) en ese intervalo finito, ya que cada producto satisface estrictamente \(pq<4Y^2\). No se afirma que la fórmula continúe fuera del intervalo.

### Restos tras el corte de la investigación anterior

Para \(5\le p\le16384\) se retomaron los divisores certificados en el barrido anterior hasta \(2^{30}\). Se calculó cada \(W_p\) exacto y se dividió por el producto \(g_p\) de esos primos distintos. En las 1 898 filas, \(g_p\) es coprimo al resto \(B_p=W_p/g_p\). Sólo las seis primeras filas tienen \(B_p=1\). Los 1 892 restos restantes son no cuadrados y satisfacen
\[
 \gcd\left(B_p,\prod_{Y<r\le2Y,\ r\ne p,\ r\ {\rm primo}}B_r\right)=1
\]
en el bloque diádico al que pertenece p. Se usó un árbol de productos y restos. Por tanto cada una de esas filas tiene un primo de valoración impar superior a \(2^{30}\) que no aparece en ninguna otra fila del mismo bloque. En 1 121 de ellas hay a la vez un primo por debajo del corte. La independencia de los factores grandes es compatible en estos datos con muchos factores pequeños en las mismas filas. El corte numérico no reproduce el umbral teórico \(Y^{248}\).

## 6. Qué falta

El resultado más directo pendiente es una cota inferior para la suma de (4) que conserve las dos condiciones de primalidad. Bastaría \(\gg Y^{1/499}\) en todos los bloques diádicos grandes, o \(\gg Y^{1/499}\log Y\) en una sucesión no acotada. Las secciones 3 y 4 explican por qué la recurrencia en un bloque y la mera abundancia de factores independientes no proporcionan por sí solas esa estimación. No se ha descartado la convergencia de K para los factoriales auténticos.

## Referencias y datos

1. [Erdős Problem a Day, informe del problema 1073](https://erdosproblemaday.com/report/1073), enunciado y búsqueda finita.
2. [Segundo teorema de Mertens](https://mathworld.wolfram.com/MertensSecondTheorem.html), suma de los recíprocos de primos.
3. [Deléglise y Nicolas, sección 3.2](https://cs.uwaterloo.ca/journals/JIS/VOL18/Deleglise/deleglise3.pdf), término de error para la función de Chebyshev.
4. TOTIENTE_1073.md, nota anterior incluida en el archivo de fuentes. El archivo README.txt da los comandos de reproducción.
