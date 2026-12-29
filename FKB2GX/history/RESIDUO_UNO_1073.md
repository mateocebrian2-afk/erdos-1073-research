# Erdős 1073 · Cómo aislar el residuo 1

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, redactó la nota y ejecutó las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Para el factorial original se certifican 2 489 productos distintos. En cada escala real entre 131 072 y 4 194 304 se alcanza al menos el 75 % de la media del recuento truncado. Para escalas arbitrariamente grandes se prueba un resultado diferente. Se puede aislar el residuo 1 mediante subgrupos y medir cuánto puede variar el recuento al dejar fijos todos los caracteres de orden pequeño. La estimación local necesaria para refutar la conjetura sigue abierta.

## 1. Qué se cuenta

Sea \(A(x)\) el número de compuestos \(v<x\) que dividen algún \(n!+1\), y sea
\[
 \alpha=\limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x}.
\]
El objetivo es demostrar \(\alpha>0\). Usamos logaritmos naturales. Nos restringimos a
\[
 Y<m<r<s\le 2Y,\qquad m\ \text{impar compuesto},\qquad r,s\ \text{primos}.
\]
Así se excluyen los productos que utilizan el factor automático \(m\) de Wilson. Si \(q>m\) es primo, definimos \(x_{mq}=(q-m)!\bmod q\). Por Wilson y la paridad de \(q-m\),
\[
 (m-1)!(q-m)!\equiv-1\pmod q,\qquad
 x_{mq}=1+t\pmod q\ \Longleftrightarrow\ q\mid(1+t)(m-1)!+1.
\]
Contamos con \(k_{rs}(t)\) los índices válidos para ambos primos. Definimos
\[
 D=\lceil Y^{1/3}\log Y\rceil,\quad
 B_Y(t)=\sum_{r<s}\min(k_{rs}(t),D),\quad
 N_Y(t)=\sum_{r<s}{\bf1}_{k_{rs}(t)>0}.
\]
La media \(\mu_Y\) de \(B_Y\) se toma sobre un periodo \(P_Y=\prod_{Y<q\le 2Y}q\) con \(q\) primo. Cada pareja cuenta un producto distinto. En particular
\[
 A(4Y^2)\ge N_Y(0)\ge B_Y(0)/D. \tag{1}
\]

**Media de referencia.** El teorema chino del resto da la media sin truncamiento
\[
 U_Y=\sum_{m}\sum_{m<r<s\le 2Y}\frac1{rs},\qquad
 \mu_Y\le U_Y,\qquad
 \mu_Y\sim c_0\frac{Y}{\log^2Y},\quad
 c_0=\frac{2-2\log 2-(\log 2)^2}{4}. \tag{2}
\]
En la primera suma se mantienen las condiciones sobre m. En efecto, por el teorema de los números primos, \(\sum_{m<q\le 2Y}1/q=(\log(2Y/m)+o(1))/\log Y\) uniformemente en el intervalo. Al formar pares, la diagonal cuesta \(O(1)\) en el total y excluir a los m primos cuesta \(O(Y/\log^3Y)\). El coeficiente es \(\tfrac14\int_1^2\log^2(2/u)\,du\).

Para justificar el truncamiento agrupamos los m por el par de residuos para r y s. Una clase de tamaño \(k>D\) tiene al menos \(k/3\) huecos sucesivos de longitud \(h\le H=\lceil2Y/D\rceil\) para Y grande, pues a lo sumo \(Y/H\) son mayores. Cada uno cumple
\[
 rs\mid F_h(m),\qquad F_h(Z)=\prod_{i=0}^{h-1}(Z+i)-1. \tag{3}
\]
Esto se deduce cancelando factoriales invertibles. Para m y h fijos, el entero positivo \(F_h(m)<(2Y)^h\) tiene \(O(h)\) factores primos mayores que Y. Hay \(O(h^2)\) parejas y cada una determina una sola clase. Se pierde a lo sumo \(O(YH^3)\) triples, con peso individual \(1/(rs)\le Y^{-2}\) en la media. El coste \(O(Y/\log^3Y)\) prueba (2).

En particular, si para una sucesión no acotada de Y se cumple
\[
 B_Y(0)\ge T_Y,\qquad T_Y=Y^{-33/50}\mu_Y, \tag{4}
\]
entonces \(A(4Y^2)\gg Y^{1/150}/\log^3Y\) y \(\alpha\ge1/300\). Éste es un criterio suficiente.

## 2. Qué se ha certificado en el residuo exacto

Para cada Y real de los intervalos indicados se obtienen las tres cotas siguientes
\[
\begin{aligned}
 N_Y(0)&\ge 0.30\,U_Y && (2^{14}\le Y\le2^{22}),\\
 N_Y(0)&\ge 0.75\,U_Y && (2^{17}\le Y\le2^{22}),\\
 N_Y(0)&\ge Y/(50\log^2Y) && (2^{17}\le Y\le2^{22}).
\end{aligned} \tag{5}
\]
Como \(B_Y(0)\ge N_Y(0)\) y \(U_Y\ge\mu_Y\), las dos primeras desigualdades también valen para \(B_Y(0)\) respecto de \(\mu_Y\). Cubren (4) en el intervalo finito desde \(2^{14}\).

El barrido adicional ha considerado 268 216 primos \(2^{22}<q<2^{23}\) y encontrado 58 384 incidencias \((m,q)\) con \(q/2<m<q\), m impar compuesto y \(x_{mq}=1\). Al cruzarlas por m, incluidas las parejas con \(r<2^{22}<s\), se añaden 1 117 productos a los 1 372 anteriores. Los 2 489 productos son distintos y menores que \(2^{46}\). La verificación directa por división y por \((m-1)!\bmod rs=rs-1\) permite usar la lista como cota inferior sin presumir exhaustividad. El número total de la lista y los recuentos en cada ventana son magnitudes diferentes.

| j | Productos certificados en \(Y=2^j\) | Cota inferior de \(N_Y(0)/U_Y\) en el tramo |
|---:|---:|---:|
| 14 | 3 | 0,321652 |
| 15 | 6 | 0,351813 |
| 16 | 14 | 0,626015 |
| 17 | 29 | 0,939690 |
| 18 | 44 | 0,820261 |
| 19 | 81 | 0,767448 |
| 20 | 159 | 0,841994 |
| 21 | 262 | 0,853802 |
| 22 | 489 | 0,990231 |

Cada tramo es \([2^j,2^{j+1})\) salvo la última fila, que es sólo el extremo \(2^{22}\). Los decimales se redondean hacia abajo. El extremo inferior importa. Para \(j=13\) hay ventanas donde la lista aporta cero.

### Dos verificaciones de las ventanas

Para \(v=\lfloor2Y\rfloor\), un producto de la lista cuenta exactamente cuando \(s\le v<2m\). Las filas que pueden contribuir a \(U_Y\) satisfacen \(m\le v<2m\) y los primos deben ser mayores que m y a lo sumo v. Todas estas condiciones son constantes en cada tramo \(v\le2Y<v+1\).

El primer programa usa \(w_q=\lceil 2^{40}/q\rceil\). Para cada m activo mantiene implícitamente la suma de pesos sobre \(m<q\le v\) y la suma de productos de pesos sobre pares. Al incorporar un primo de peso w, la suma total de pares aumenta en w veces la suma total de pesos de las filas antes de incorporarlo. Una fila recién incorporada empieza vacía. Al retirar una fila se restan su suma de pesos y su contribución a los pares, que es \(((\sum w_q)^2-\sum w_q^2)/2\) en esa fila. El total de pares dividido por \(2^{80}\) mayoriza \(U_Y\). Se recorre cada v. Los acumuladores de pares son enteros con signo de 128 bits. Incluso \(\sum_{q\le2^{23}}w_q\le 2^{40}(1+\log(2^{23}))+2^{23}<2^{45}\), por lo que bastan 128 bits para las sumas sobre menos de \(2^{23}\) filas y para los cocientes por millón con 2 489 productos.

El segundo programa usa enteros de Python, \(w_q=\lceil2^{48}/q\rceil\) y 9 935 intervalos de enteros \(a\le v\le b\) sin saltos del número de productos. Sobreestima la media admitiendo todas las filas \(a/2<m\le b\) y todos los primos \(m<q\le b\). Si P y Q son las sumas prefijas de pesos y de cuadrados, el doble del numerador en una fila es
\[
 (P(b)-P(m))^2-Q(b)+Q(m).
\]
Basta sumar por prefijos las cantidades \(1,P(m),P(m)^2+Q(m)\) de los impares compuestos. Esta comprobación independiente de la media obtiene \(N_Y(0)/U_Y\ge0.765561\) desde \(2^{17}\) hasta \(2^{22}\). Para la tercera cota usa \(Y<(b+1)/2\) y
\[
 \log Y\ge 0.693 j+2\frac{a-2^{j+1}}{a+2^{j+1}}
\]
en cada tramo sin cambio de j. La serie de \(\log((1+z)/(1-z))\) con \(z=1/3\) da \(\log2>0.693\) con sus tres primeros términos. La menor cota certificada para \(N_Y(0)\log^2Y/Y\) desde \(2^{17}\) es 0,020401.

## 3. Una familia de primos que aísla el 1

**Proposición.** Para Y suficientemente grande hay un conjunto \(\mathcal Q\) de \(R\asymp Y/\log^2Y\) primos \(3Y/2<q\le2Y\) y un mismo primo \(a\le(\log Y)^{25}\) con estas propiedades. Para cada q se tiene
\[
 q-1=2k_q n_q,\quad k_q\ \text{primo},\quad
 Y^{0.088}\le k_q\le Y^{0.09},\quad P^-(n_q)>Y^{0.2},
 \qquad H_q=(\mathbb F_q^\times)^{2k_q}.
\]
Aquí \(P^-\) denota el menor factor primo. El subgrupo \(H_q\) tiene orden \(n_q\). Todo carácter multiplicativo módulo q de orden a lo sumo \(Y^{0.2}\) vale 1 en \(H_q\). Además,
\[
 1\in H_q,\qquad
 1+au\bmod q\notin H_q\quad
 \left(0<|u|\le J=\left\lfloor Y^{1/500}/(2a)\right\rfloor\right). \tag{6}
\]

### 3.1. Elección de los primos

Para cada k primo del intervalo indicado se parte de \(q\equiv3\bmod 4,\ q\equiv1\bmod k\), con q primo en \((3Y/2,2Y]\). El entero \(n=(q-1)/(2k)\) es impar. Cribamos los factores primos impares de n hasta \(Y^{0.2}\), excluido k por el momento. Para d libre de cuadrados formado con esos primos, la condición \(d\mid n\) selecciona una clase reducida módulo \(4kd\). El término principal de su recuento es
\[
 X_k g(d),\qquad X_k=\frac{\operatorname{li}(2Y)-\operatorname{li}(3Y/2)}{2(k-1)},
 \qquad g(d)=1/\varphi(d).
\]
La densidad en cada primo permitido es \(1/(\ell-1)\). Por Mertens, el producto \(\prod(1-g(\ell))\) hasta z es de orden \(1/\log z\), uniformemente al omitir k. La condición de dimensión uno de la criba lineal se sigue comparando con \(\prod(1-1/\ell)\), pues el cociente de los factores locales es \(1+O(1/\ell^2)\).

Tomamos nivel \(Y^{0.405}\) y \(z=Y^{0.2}\), incluyendo el extremo si es primo. El parámetro de la criba es \(2.025>2\), de modo que la función inferior es positiva [2]. Para el extremo puede usarse \(z=Y^{0.2}+1\) y cribar hasta \(z\) con desigualdad estricta. La suma de los errores absolutos sobre k y d es \(O_A(Y/\log^A Y)\) para cada A fijo, por Bombieri–Vinogradov [3]. En efecto, \(4kd\le4Y^{0.495}\) y cada módulo se repite \(O(1)\) veces, ya que cada posible k es un divisor primo de tamaño al menos \(Y^{0.088}\). El argumento sólo requiere el control del error agregado.

Como \(\sum_k1/(k-1)\to\log(0.09/0.088)>0\), las cotas superior e inferior dan \(\asymp Y/\log^2Y\) parejas. Descontar los casos \(k^2\mid q-1\) cuesta a lo sumo \(\sum_k O(Y/k^2+1)=O(Y^{0.912}+Y^{0.09})\). Los primos q supervivientes determinan k de manera única. Todo divisor de \(q-1\) de tamaño a lo sumo \(Y^{0.2}\) divide \(2k_q\). Esto prueba la afirmación sobre caracteres.

### 3.2. Exclusión simultánea de los desplazamientos pequeños

Sea \(Z=Y^{1/500}\). Para cada q consideramos los enteros positivos \(b\le Z\) cuya imagen pertenece al grupo generado por \(H_q\) y \(-1\), de orden a lo sumo \(2Y^{0.912}\). Su rango multiplicativo es la dimensión sobre \(\mathbb Q\) del espacio generado por sus vectores de exponentes primos.

Salvo para \(O(Y^{0.99746})\) primos q, ese rango es como máximo 21. Si hay 22 enteros independientes \(b_i\), tomamos \(L=\lceil(2Y^{0.912})^{1/22}\rceil\). Los \((L+1)^{22}\) productos con exponentes entre 0 y L no pueden ser todos distintos en el grupo. Por tanto q divide un entero
\[
 \prod_i b_i^{v_i^+}-\prod_i b_i^{v_i^-}\ne0,\qquad
 v_i^\pm=\max(\pm v_i,0),\quad 0<\max_i|v_i|\le L.
\]
El entero es no nulo por independencia, y tiene a lo sumo \(O(L)\) divisores primos mayores que Y por su tamaño. Sumando sobre las tuplas y los vectores, el número de excepciones es
\[
 O(Z^{22}L^{23})=O(Y^{22/500+0.912\cdot23/22})=O(Y^{0.99746})=o(R).
\]
En rango a lo sumo 21 se pueden seleccionar a lo sumo 21 coordenadas primas cuya proyección es inyectiva en el espacio generado. Cada coordenada entera tiene \(O(\log Y)\) valores. Incluyendo ambos signos, hay \(O((\log Y)^{21})\) enteros \(0<|b|\le Z\) con \(b\bmod q\in H_q\).

Para cada uno de estos b distinto de 1 se vetan los primos que dividen \(b-1\). Por q se vetan \(O((\log Y)^{22})\) primos. Entre los primos \(a\le(\log Y)^{25}\), por promediado hay uno vetado sólo para \(o(R)\) valores de q. Descartamos esos q. Si \(0<|u|\le J\), el entero \(1+au\) tiene valor absoluto a lo sumo Z y difiere de 1. Si vale cero queda fuera del grupo. En otro caso su pertenencia al grupo vetaría a. Esto prueba (6).

## 4. Cuántos candidatos sobreviven a la proyección

Usamos los m impares compuestos de \(I=(Y,3Y/2]\) y los r, s de \(\mathcal Q\). Retenemos el triple \((m,r,s)\) cuando \(x_{mr}\in H_r\) y \(x_{ms}\in H_s\). Sea \(k^*_{rs}(u)\) el número de tales m con ambos residuos iguales a \(1+au\) en sus campos respectivos. Definimos
\[
 D_*=\lceil Y^{59/150}\log Y\rceil,\qquad
 C_Y(u)=\sum_{r<s\text{ en }\mathcal Q}\min(k^*_{rs}(u),D_*),\qquad
 \lambda_Y=\operatorname{media}_{u\bmod\prod_{q\in\mathcal Q}q} C_Y(u).
\]
La proyección conserva todos los aciertos en cero dentro de los rangos escogidos. El cambio de familia sí puede descartar aciertos que se encuentren fuera de esos rangos. Se tiene
\[
 C_Y(u)=0\quad(0<|u|\le J),\qquad
 B_Y(au)\ge (D/D_*)C_Y(u),\qquad
 N_Y(0)\ge C_Y(0)/D_* . \tag{7}
\]

**Proposición.** En esta misma familia,
\[
 \lambda_Y\gg Y^{0.82}/\log^4Y. \tag{8}
\]
La cota para la media se puede obtener usando únicamente triples con \(x_{mr}\ne1\) y \(x_{ms}\ne1\). Esta precisión explica por qué la media puede ser grande aunque no se conozca un solo acierto en cero a una escala dada.

### 4.1. Distribución en un subgrupo

Basta restringirse a \(m\equiv3\bmod6\) en I, que son compuestos para Y grande. Para un carácter multiplicativo no principal módulo q se tiene, en esa progresión,
\[
 \left|\sum_m\chi((q-m)!)\right|\ll Y^{7/8}. \tag{9}
\]
La misma cota vale para todos los m impares de \((Y,q)\). En efecto, en la variable \(d=q-m\) se promedian traslaciones \(d\mapsto d+eh\), con e igual a 6 o 2 y \(1\le h\le L=\lfloor Y^{1/4}\rfloor\). Se pierde \(O(L)\) en los extremos y \(d+eL<q\). Tras extraer \(\chi(d!)\), Cauchy permite extender al campo completo la suma de cuadrados del promedio de \(\chi(\prod_{i=1}^{eh}(d+i))\). Se extienden los caracteres por cero en cero. En los términos cruzados se cancela el prefijo común fuera de \(O(L)\) raíces. Queda un polinomio de grado positivo \(e|h-h'|\) con raíces simples. La cota de Weil [4] da \(O(L\sqrt q)\) por término cruzado, incluso si se conjuga el carácter. Así la suma original está acotada por
\[
 O\left(L+\frac{\sqrt Y}{L}(Lq+L^3\sqrt q)^{1/2}\right)=O(Y^{7/8}).
\]
Por ortogonalidad de los \(2k_q\) caracteres triviales sobre \(H_q\), el número de índices de la progresión de paso 6 con \(x_{mq}\in H_q\) es
\[
 \frac{\#\{m\in I:m\equiv3\bmod6\}}{2k_q}+O(Y^{7/8})\asymp Y/k_q.
\]
Es importante que \(1-0.09>7/8\).

### 4.2. Control de las repeticiones

Para cada q y cada etiqueta b escribimos \(l_q(b)\) para la cantidad de índices de la progresión con \(x_{mq}=b\). Se cumple \(\sum_b l_q(b)^2\ll Y^{3/2}\). Dividimos I en \(O(\sqrt Y)\) bloques de longitud \(\lceil\sqrt Y\rceil\) y aplicamos Cauchy a los recuentos por bloque de cada etiqueta. Dentro de los bloques, las coincidencias ordenadas cuestan en total \(O(Y)+2\sum_{1\le h\le\lceil\sqrt Y\rceil}h=O(Y)\), pues para cada h los inicios son raíces de \(F_h\bmod q\) y son distintos módulo q. Esta prueba vale también si se usan todas las filas impares entre Y y q.

Descartamos la etiqueta 1 y las etiquetas con más de \(L_0=\lceil Y^{0.59}\log Y\rceil\) índices. El coste por q es \(O(Y^{3/4}+Y^{3/2}/L_0)=o(Y/k_q)\). Quedan \(\gg Y/k_q\) filas por q. Para cada fila m sumamos los \(k_q\) de sus primos supervivientes. La suma de estas cantidades sobre m es \(\gg RY\), así que por Cauchy la suma de sus cuadrados es \(\gg R^2Y\). La diagonal cuesta \(O(RY^{1+0.18})=o(R^2Y)\). Cada triple superviviente aporta el peso \(k_r k_s\) en la suma sobre parejas no ordenadas.

Finalmente, por cada pareja de primos y pareja de etiquetas se conservan a lo sumo \(D_*\) filas, elegidas antes de fijar u. Para \(H=\lceil2Y/D_*\rceil\), una clase que excede el límite tiene al menos un tercio de su tamaño en huecos sucesivos de longitud a lo sumo H. Fijados r y h, hay a lo sumo h inicios m por (3) módulo r. Cada m admite \(O(h)\) primos s por tamaño de \(F_h(m)\). Esto descarta \(O(RH^3)\) triples, de peso total
\[
 O(Y^{0.18}R H^3)=O(Y^3/\log^5Y)=o(R^2Y).
\]
Llamemos \(\mathcal T\) al conjunto que queda. Hemos probado
\[
 \sum_{(m,r,s)\in\mathcal T} k_rk_s\gg R^2Y,\qquad
 |\mathcal T|\gg R^2Y^{0.82}. \tag{10}
\]
Cada triple cuenta en una única clase de u módulo rs, pues a es invertible. El límite por clase ya está incorporado, por lo que su media \(1/(rs)\) se puede sumar para minorar \(\lambda_Y\). Esto da (8).

## 5. Qué ocultan los caracteres de orden pequeño

### 5.1. Dos desplazamientos que difieren en el recuento por todo el umbral

Hay dos enteros \(t_+,t_-\) que modifican el residuo 1 en el mismo conjunto de a lo sumo \(O(Y^{17/100}/\log Y)\) primos del intervalo \((Y,2Y]\), y cumplen
\[
 \chi(1+t_+)=\chi(1+t_-)=1
 \quad(Y<q\le 2Y,\ \chi\bmod q,\ \operatorname{ord}(\chi)\le Y^{1/5}),
\]
\[
 B_Y(t_-)\le B_Y(0),\qquad B_Y(t_+)-B_Y(t_-)\ge T_Y. \tag{11}
\]
En estas fórmulas los caracteres se toman por separado en cada primo q del intervalo.

En efecto, por la sección 4.2 existe una misma fila \(m_0\) con \(\gg RY^{-0.09}\) primos q que admiten \(x_{m_0q}\in H_q\setminus\{1\}\). Basta promediar el número de incidencias tras los descartes individuales, antes de limitar las parejas. Elegimos entre ellos el menor número M de primos con \(\binom M2\ge T_Y\). Por (2), \(M\asymp Y^{17/100}/\log Y\), por debajo del número disponible. En cada primo elegido imponemos \(1+t_+\equiv x_{m_0q}\pmod q\).

Para la otra elección, por (9) con paso 2, entre todos los m impares de \((Y,q)\) hay a lo sumo
\[
 (q-Y)/(4k_q)+O(Y^{7/8})<|H_q|-1
\]
que dan una etiqueta en \(H_q\), para Y grande. Existe una etiqueta distinta de 1 en \(H_q\) que no aparece en ninguna de esas filas. La asignamos a \(1+t_-\) módulo q. En todos los demás primos ambos residuos valen 1. El teorema chino del resto da los dos enteros. Las parejas de primos sin modificar cuentan lo mismo. Toda pareja con algún primo modificado aporta cero en \(t_-\). En \(t_+\), las \(\binom M2\) parejas internas tienen al menos el testigo \(m_0\). Esto prueba (11).

En particular, cualquier aproximación de \(B_Y(t)\) que sólo dependa de esos valores de caracteres tiene error absoluto al menos \(T_Y/2\) en uno de los dos puntos. Este límite se refiere a aproximación uniforme. No impide usar la recurrencia de los factoriales u otra información específica en \(t=0\). Tampoco prueba que \(B_Y(t_-)\) esté por debajo del umbral.

### 5.2. Una variación aleatoria que modifica una proporción decreciente de primos

Se puede probar además un resultado de alta probabilidad. En cada \(q\in\mathcal Q\), independientemente, activamos el primo con probabilidad
\[
 p=C Y^{-3/10}\log Y
\]
para una constante fija suficientemente grande y Y suficientemente grande. En un primo activo el residuo \(1+t\) se escoge uniformemente en \(H_q\setminus\{1\}\). En todos los demás vale 1. Con probabilidad al menos
\[
 1-\exp(-cY^{1/150}/\log^3Y)
\]
se modifican a lo sumo \(O(Y^{7/10}/\log Y)\) primos y \(B_Y(t)\ge T_Y\).

Para probarlo, sea \(X=\sum_i X_i\), donde i recorre \(\mathcal T\) y \(X_i\) indica la coincidencia en sus dos primos. Ambos deben estar activos. Por (10) se tiene
\[
 \nu=\mathbb E X=\sum_{(m,r,s)\in\mathcal T}
 \frac{p^2}{(n_r-1)(n_s-1)}
 \gg \frac{p^2R^2}Y\gg C^2 Y^{2/5}/\log^2Y.
\]
El truncamiento previo da \(B_Y(t)\ge (D/D_*)X\). Como \(D/D_*\sim Y^{-0.06}\), al elegir C grande, \(X\ge\nu/2\) implica (4) con t en lugar de cero.

Sea \(\mathcal N_i\) la vecindad cerrada de i formada por los triples que comparten algún primo con él, incluido el propio i. Escribamos \(p_i=\mathbb E X_i\) y
\[
 \delta=\max_i\sum_{j\in\mathcal N_i}p_j,\qquad
 \Delta=\sum_i\sum_{j\in\mathcal N_i}\mathbb E(X_iX_j).
\]
Cada primo adicional tiene probabilidad \(O(pY^{-0.91})\) de adoptar una etiqueta prescrita. Se obtiene \(\delta\ll RYp^2Y^{-1.82}\ll_C Y^{-0.42}\). Condicionado a \(X_i=1\), con la misma pareja de primos hay a lo sumo \(D_*\) coincidencias compatibles. Con un solo primo común hay a lo sumo \(2R L_0\) opciones compatibles para la fila y el otro primo. Su contribución esperada es \(O(R L_0 p Y^{-0.91})=O_C(Y^{0.38})\). Por tanto \(\Delta\ll_C\nu D_*\).

**Justificación de la cola inferior.** Para indicadores que dependen de conjuntos de coordenadas independientes, con vecindad por intersección como arriba y \(\delta\le1\), sea \(Z_F(w)=\mathbb E\exp(-w\sum_{i\in F}X_i)\), \(0\le w\le1/16\). Para \(i\in F\) la independencia fuera de la vecindad da
\[
 Z_F\ge Z_{F\setminus\{i\}}-w p_i Z_{F\setminus\mathcal N_i}.
\]
Por inducción en el tamaño de F, \(Z_F/Z_{F\setminus\{i\}}\ge1-2wp_i\). En efecto, partiendo de \(F\setminus\{i\}\), quitar sucesivamente los demás vecinos aumenta Z por un factor a lo sumo \(\exp(4w\delta)\le2\), usando el caso inductivo. Para la familia completa, quitar la unión de dos vecindades aumenta Z por un factor a lo sumo \(\exp(8w\delta)\le2\).

Escribamos Z para la familia completa. Al desarrollar \(-Z'=\sum_i\mathbb E[X_i e^{-wX}]\), usamos \(e^{-v}\ge1-v\) en la parte de la vecindad de i. El término principal es \(p_i Z_{F\setminus\mathcal N_i}\ge p_i Z\). En cada error asociado a j se puede quitar también \(\mathcal N_j\) de la exponencial para mayorizar la esperanza y obtener independencia con \(X_iX_j\). Resulta
\[
 -Z'\ge \nu Z-2w\Delta Z,\qquad \log Z(w)\le -w\nu+w^2\Delta.
\]
Por Markov, con \(w=\min(1/16,\nu/(4\Delta))\),
\[
 \Pr(X\le\nu/2)\le\exp(-w\nu/4).
\]
Aquí \(\nu/D_*\gg_C Y^{1/150}/\log^3Y\). El número de activos supera \(2pR\) con probabilidad a lo sumo \(e^{-pR/3}\) por la cota binomial de Chernoff. La unión de las dos excepciones da lo anunciado.

**Alcance.** La proximidad es sólo en número de coordenadas. Cualquier representante entero no nulo de t es múltiplo del producto de los primos sin modificar. El logaritmo de ese producto es \((1+o(1))Y\) por el teorema de los números primos. Además, si se fija \(t=0\), todos los indicadores usados en X valen cero por construcción.

### 5.3. Excepciones en un periodo completo

Sin restringir los primos, para t uniforme módulo \(P_Y\) se obtiene
\[
 \Pr(B_Y(t)\le\mu_Y/2)\le \exp(-c\sqrt Y/\log Y). \tag{12}
\]
Para cada par de etiquetas se eligen de antemano hasta D filas, de modo que la suma de indicadores sea exactamente \(B_Y\). Las coordenadas de t son independientes y uniformes por el teorema chino del resto. Se tiene \(\delta\ll1/\log Y\) contando \(O(Y)\) filas por pareja, \(O(Y/\log Y)\) parejas por primo y probabilidad a lo sumo \(Y^{-2}\) por indicador. Los vecinos con la misma pareja contribuyen a \(\Delta\) a lo sumo \(D\mu_Y\). Si sólo comparten q, sus filas han de tener igual etiqueta en q. El argumento de los bloques de la sección 4.2 da a lo sumo \(O(Y^{3/2})\) pares ordenados de esas filas para cada q. Por tanto
\[
 \Delta\ll D\mu_Y+Y^{3/2}
 \sum_{Y<q\le2Y}\frac1q
 \left(\sum_{Y<r\le2Y}\frac1r\right)^2
 \ll Y^{3/2}/\log^3Y.
\]
La desigualdad de la sección anterior con \(\nu=\mu_Y\) prueba (12). El conjunto excepcional permitido sigue siendo mucho mayor que un punto por periodo.

## 6. El paso local que falta

La fórmula (6) determina qué cuenta una media en una progresión muy corta. Se tiene
\[
 \frac1{2J+1}\sum_{|u|\le J}C_Y(u)=\frac{C_Y(0)}{2J+1}. \tag{13}
\]
Un objetivo suficiente para una sucesión no acotada de Y sería
\[
 \boxed{\frac1{2J+1}\sum_{|u|\le J} C_Y(u)
 \ \ge\ Y^{-21/50}\lambda_Y.} \tag{14}
\]
En efecto, como \(J\gg Y^{1/500}/\log^{25}Y\), por (8) y (13) se obtendría
\[
 C_Y(0)\gg \frac{Y^{0.402}}{\log^{29}Y},\qquad
 B_Y(0)\gg \frac{Y^{0.342}}{\log^{29}Y},\qquad
 A(4Y^2)\gg \frac{Y^{13/1500}}{\log^{30}Y}.
\]
La segunda cota excedería (4) para Y suficientemente grande y la tercera daría \(\alpha\ge13/3000\). Todas estas consecuencias son condicionales.

**Límite del avance.** Por (13), la desigualdad (14) equivale a una cota puntual para \(C_Y(0)\). La proyección identifica dónde debe estar la contribución local, pero no garantiza su existencia. Los controles de las secciones 4 y 5 permiten que toda la masa observada en sus pruebas proceda de etiquetas distintas de 1. Para avanzar por esta vía hay que controlar la coincidencia de las etiquetas exactas en una misma fila m, usando información que (11) no conserva. Las verificaciones de la sección 2 se refieren a la familia completa de índices compuestos. No comprueban (14) para la familia cribada. No se ha refutado la conjetura.

## Referencias

1. [Erdős Problem a Day, informe del problema 1073](https://erdosproblemaday.com/report/1073). Definición del recuento y búsqueda finita.
2. J. Friedlander y H. Iwaniec, *Opera de Cribro*, teorema 11.12. Véase también el [enunciado de la criba lineal, teorema 2 de T. Tao](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/). Para la demostración se remite al libro, como indica el autor de las notas en el comentario de agosto de 2024.
3. [Encyclopedia of Mathematics, Bombieri prime number theorem](https://encyclopediaofmath.org/wiki/Bombieri_prime_number_theorem). Versión para la función de recuento de primos en progresiones.
4. R. Lidl y H. Niederreiter, *Finite Fields*, teorema 5.41. Véase la [formulación del teorema 5 sobre caracteres multiplicativos](https://page.mi.fu-berlin.de/szabo/PDF/SubgraphsPNG.pdf#page=35).
5. La nota anterior del proyecto, DIFERENCIAS_1073.md, introdujo el truncamiento de la sección 1 y el primer bloque de 1 372 productos de índice compuesto. El paquete de esta nota incluye los datos y el código para reproducir las comprobaciones sin depender de aquella.
