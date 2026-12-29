# Erdős 1073 · Qué puede detectar la función totiente

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, el texto y las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Una potencia fraccionaria del déficit de la totiente permite aprovechar factores primos mucho mayores que en el criterio logarítmico anterior. Se demuestra una condición suficiente menos exigente, se evalúa en los datos certificados y se delimita el alcance de las congruencias de módulo pequeño. La divergencia para los cocientes de Wilson exactos sigue sin demostrarse.

## 1. Objetivo y normalización

Para p primo impar definimos
\[
 F_p=(p-1)!+1,\qquad W_p=F_p/p,\qquad D(m)=1-\frac{\varphi(m)}m,\qquad D(1)=0.
\]
Los primos que dividen \(W_p\) son al menos p. Cada uno proporciona un compuesto distinto \(pq\mid F_p\), incluso cuando \(q=p\). El menor factor identifica la fila. A(x) cuenta los compuestos menores que x que dividen algún factorial más uno. Ponemos
\[
 \alpha=\limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x},
 \quad \delta=1/499,\quad \sigma=1/998.
\]

Para comparar con la serie previa conservamos su filtro. Para q primo impar tomamos el único N potencia de dos con \(N/2<q\le N\). Sea s el mayor divisor de \(q-1\) cuyos factores primos son a lo sumo \(N^{1/10}\). Incluimos q en \(\mathcal Q\) cuando \(s^9\le q\). Sea \(U_p\) la parte de \(W_p\) formada por todos los factores primos \(q\in\mathcal Q\) que superan \(p^2\), con multiplicidad. La serie de la nota DIVISORES_WILSON_1073.md es
\[
 H=\sum_p p^{2-2\delta}\log\frac{U_p}{\varphi(U_p)}. \tag{1}
\]
En este trabajo las sumas sobre divisores primos cuentan cada primo una sola vez. La multiplicidad no cambia D.

## 2. Un criterio que usa mejor los factores grandes

Para \(0<s<1\) y \(x\ge0\), definimos
\[
 G_s(x)=\lfloor x\rfloor+(x-\lfloor x\rfloor)^s.
\]
Es creciente, continua y satisface
\[
 \max(x,x^s)\le G_s(x)\le x+1,\qquad
 G_s(x+y)\le G_s(x)+G_s(y). \tag{2}
\]
Para la última desigualdad se suman las partes enteras. Si las fracciones a y b suman a lo sumo uno basta la subaditividad de la potencia. Si suman más de uno, a suma fija, el mínimo de \(a^s+b^s\) en el segmento admisible se alcanza en un extremo por concavidad. Ese mínimo es \(1+(a+b-1)^s\). Las cotas inferiores se deducen de \(a^s\ge a\) en el intervalo unidad y de \(x\ge x^s\) para \(x\ge1\).

**Lema.** Si todos los primos de m son al menos B, con \(B\ge1\), entonces
\[
 B^{-s} G_s(BD(m))\le\sum_{q\mid m}q^{-s}. \tag{3}
\]
En efecto, la fórmula de Euler da
\[
 D(m)=1-\prod_{q\mid m}(1-1/q)\le\sum_{q\mid m}1/q.
\]
Por (2) se puede separar el término de cada primo y \(G_s(B/q)=(B/q)^s\). Este paso es óptimo si se conoce sólo una cota inferior x de la suma de unos pesos arbitrarios en [0,1]. La suma de sus potencias es al menos \(G_s(x)\), y se alcanza con \(\lfloor x\rfloor\) pesos iguales a uno y un último peso fraccionario. No afirmamos optimalidad para pesos restringidos a recíprocos de primos.

**Proposición 1.** Bastaría que divergiese cualquiera de las siguientes series
\[
 \boxed{J=\sum_p p^{-2\delta}G_\delta(p^2D(U_p))}, \tag{4}
\]
\[
 \boxed{K=\sum_p p^{-2\sigma}G_\sigma(pD(W_p))}. \tag{5}
\]
La primera implica la abundancia requerida de primos con el filtro original. La segunda evita tanto el filtro como la extracción de factores, si se dispone de la totiente completa de \(W_p\).

Por (3) con \(B=p^2\), J está acotada superiormente por \(\sum_p\sum_{q\mid U_p}q^{-\delta}\). Si J diverge, agrupar q en ventanas diádicas muestra que el número de parejas en \((N/2,N]\) alcanza \(N^{\delta-o(1)}\) en una subsucesión. Todos sus productos son menores que \(N^{3/2}\), pues \(p<\sqrt q\). Por tanto
\[
 J=\infty\quad\Longrightarrow\quad \alpha\ge 2\delta/3=2/1497>0{,}001.
\]
Esto aprovecha la banda y mejora la conversión que usaría únicamente \(pq<N^2\). Por (3) con \(B=p\) se tiene \(K\le\sum_p\sum_{q\mid W_p}(pq)^{-\sigma}\). Si \(\alpha<\sigma\) la última suma converge, por la unicidad de los productos y la agrupación diádica. Así \(K=\infty\) implica \(\alpha\ge1/998\). La segunda conclusión no requiere que q supere estrictamente a p.

**Relación con H.** Como \(W_p<p^p\), hay menos de p divisores primos distintos. Luego \(D(U_p)\le1/p\). De \(D\le-\log(1-D)\le D/(1-D)\) y (2) se deduce, término a término,
\[
 J_p\ge(1-1/p)H_p,\qquad J_p\ge D(U_p)^\delta .
\]
Así la divergencia de H implica la de J. Para una fila con un solo primo admitido q, \(J_p=q^{-\delta}\), frente a \(H_p\sim p^{2-2\delta}/q\) al crecer q. Por ejemplo, si \(q\asymp p^5\), el término de H es de orden \(p^{-3-2\delta}\) y el de J es de orden \(p^{-5\delta}\). La sección 5 muestra que la diferencia puede cambiar la convergencia en familias auxiliares.

## 3. Cuánto se puede truncar

Retiremos de \(U_p\) los primos mayores que \(p^b\). Si \(D_0\) es el déficit después del corte,
\[
 0\le D(U_p)-D_0\le\sum_{q\mid U_p,\ q>p^b}q^{-1}\le p^{1-b}.
\]
Para \(b\ge3\), por monotonía y subaditividad, el coste en (4) es a lo sumo
\[
 p^{-2\delta}G_\delta(p^{3-b})=p^{-(b-1)\delta}.
\]
Basta cualquier \(b>500\), por ejemplo 501, para que el error sea sumable. Análogamente, en K el coste es a lo sumo \(p^{-b\sigma}\) si \(b\ge2\), sumable para \(b>998\). Estos son cortes teóricos suficientes. El ensayo numérico tiene un límite absoluto mucho menor.

La identidad de Euler también da una acotación directa de H. Si \(a\) es el menor primo de \(U_p>1\) y \(r=\omega(U_p)\), entonces
\[
 \frac{p^{2-2\delta}}{a}\le H_p\le\frac{p^{2-2\delta}r}{a-1}.
\]
Por tanto la fórmula del producto de Euler por sí sola no fuerza una aportación grande. Hace falta información sobre las alturas o sobre la distribución conjunta de los divisores.

**Si sólo interesa superar 0,001.** La prueba de J vale con cualquier exponente \(0<s<1\) sustituyendo a \(\delta\), y da \(\alpha\ge2s/3\) si la serie correspondiente diverge. Por ejemplo, con \(s=1/666\) bastaría probar
\[
 \sum_p D(U_p)^{1/666}=\infty
 \quad\Longrightarrow\quad \alpha\ge1/999>0{,}001.
\]
El corte \(p^{668}\) conserva esta divergencia, ya que el error es \(O(p^{-667/666})\) por fila. Esta variante asegura el objetivo para A, aunque no tiene por qué alcanzar el umbral anterior de \(1/499\) para el recuento en q.

## 4. Certificado para los cocientes originales

Se calcularon los 1898 cocientes para \(5\le p\le16384\) y sus máximos comunes divisores con el producto de los 54 400 028 primos menores que \(2^{30}\). Las primeras 1026 filas proceden del paquete anterior y se comprobaron de nuevo. Se añadieron 872 filas. Los dos programas de barrido se incluyen para reconstruir los máximos comunes divisores.

Denotemos por \(W_p^{[L]}\) y \(U_p^{[L]}\) el producto de los primos distintos del entero correspondiente inferiores a \(L=2^{30}\). La totiente de cada producto se calcula exactamente como \(\prod(q-1)\). Los déficits así obtenidos son cotas inferiores de los completos. No se ha calculado la totiente completa de los cocientes gigantes.

| Datos hasta el corte | Resultado |
|---|---:|
| Parejas con \(q\mid W_p\), incluidos tres cuadrados | 1757 |
| Parejas con el filtro y \(q>p^2\) | 154 |
| Filas con al menos un factor filtrado | 146 |
| H truncada, cota inferior | 43,01718659 |
| H truncada, cota superior | 43,01985581 |
| J truncada, cota inferior | 141,87425973 |
| K truncada, cota inferior | 1123,00146535 |

Las tres sumas usan exactamente las mismas filas. H y J usan los mismos factores. K usa también los que el filtro excluye. El incremento de la suma al pasar de H a J procede de la función aplicada a los datos. No representa aciertos nuevos.

Para cada Y real en el intervalo indicado se obtienen las siguientes cotas para las sumas sobre \(Y<p\le2Y\) de los términos originales completos, usando únicamente aportaciones certificadas hasta L.

| Intervalo de Y | J en el bloque, al menos | K en el bloque, al menos |
|---|---:|---:|
| \([128,8192]\) | 3,87428216 | 17,72517880 |
| \([512,8192]\) | 8,73092960 | 55,00830715 |
| \([2048,8192]\) | 23,10661235 | 160,60849535 |

Cada p aporta en \([p/2,p)\). Se comprobaron los cortes y el extremo final. Se usaron exclusivamente fracciones y potencias enteras. Para la raíz de orden d de una fracción x se obtiene el mayor entero a con \(a^d\le10^{8d}x\). Para \(x=p^hD=m+r\), con m entero y \(0\le r<1\), se evalúan hacia abajo por separado \(m(1/p^2)^{1/d}\) y \((r/p^2)^{1/d}\). Para la cota superior de H truncada se usa \(-\log(1-D)\le D+D^2/(2(1-D))\) y se redondea hacia arriba. La cota superior de H no se extiende a los factores no examinados.

## 5. Qué información no distingue la divergencia

El resultado siguiente es un control lógico sobre las herramientas empleadas. Se refiere a enteros auxiliares, no a otra familia de soluciones de Erdős.

**Proposición 2.** En cada bloque diádico \(Y<p\le2Y\) suficientemente grande se puede añadir un mismo entero positivo \(t_Y\) a todos los \(W_p\) del bloque de modo que

- \(\log t_Y=o(Y\log Y)\),
- \(W_p+t_Y\equiv W_p\pmod m\) para todo \(m\le Y\),
- todas las diferencias entre dos filas del mismo bloque quedan exactamente iguales.

Pueden elegirse los desplazamientos, de manera independiente en cada bloque, para obtener cualquiera de estos comportamientos en las versiones auxiliares de H y J.

| Factores primos prescritos en la banda controlada | H | J |
|---|---|---|
| Ninguno hasta \(Y^{\lfloor\sqrt{\log Y}\rfloor}\) | Converge | Converge |
| Uno elegido por fila de orden \(Y^5\) | Converge | Diverge |
| Uno elegido por fila de orden \(Y^{5/2}\) | Diverge | Diverge |

En las dos últimas líneas se excluyen todos los demás primos hasta el mismo límite. Los primos elegidos pertenecen a \(\mathcal Q\) y superan \(p^2\). El término «uno» se refiere a divisores primos distintos.

### Prueba de la disponibilidad de primos

Para completar la justificación, en una ventana \((N/2,N]\) la media de \(\log s\) sobre q primos es \((1/10+o(1))\log N\). Se expande en potencias \(\ell^j\mid q-1\) para \(\ell\le N^{1/10}\), con peso \(\log\ell\). Para potencias hasta \(N^{1/3}\) se aplica Bombieri–Vinogradov [2] en la clase 1 a ambos extremos. El error medio es \(o(1)\) tomando un ahorro logarítmico suficientemente grande. Para las potencias superiores, el número de múltiplos enteros y una cola geométrica dan un error medio \(O(N^{1/10-1/3}\log^2 N)\). El principal de las primeras potencias es \(\sum_{\ell\le N^{1/10}}\log\ell/(\ell-1)\sim(\log N)/10\) por el teorema de los números primos, y las potencias superiores aportan \(O(1)\). Markov con umbral \(\log(N/2)/9\) deja al menos una fracción \(1/10-o(1)\) de los primos en \(\mathcal Q\).

### Elección de las congruencias

Sea \(B=\lfloor\sqrt{\log Y}\rfloor\), \(Z=Y^B\) y sea M el número de filas, de orden \(Y/\log Y\). Para \(b=5\) o \(5/2\), tomamos la ventana de extremo diádico \(N=2^{\lceil b\log_2Y\rceil}\), de tamaño comparable a \(Y^b\). Para cada p elegimos un primo distinto \(q_p\in\mathcal Q\) de esa ventana que no divida ninguna diferencia \(W_p-W_r\) con \(r\ne p\) en el bloque. Los cocientes son estrictamente crecientes para estos p grandes y las diferencias tienen logaritmo en valor absoluto \(O(Y\log Y)\). Cada diferencia excluye \(O(Y)\) primos de la ventana y, para cada p, en total se descartan \(O(YM)\). Quedan opciones porque \(Y^b/\log Y\gg YM\) con cociente tendiendo a infinito.

Imponemos
\[
 t\equiv0\pmod{\operatorname{mcm}(1,\ldots,Y)},\qquad
 t\equiv-W_p\pmod{q_p}
\]
para todas las filas. En el primer caso de la tabla se omite la segunda condición. Por el teorema chino del resto obtenemos \(t=t_0+Lj\), con \(0\le t_0<L\) y \(\log L=O(Y)\), por el teorema de los números primos y \(M\log Y=O(Y)\). Los primos prescritos sólo dividen la fila elegida. Ningún primo menor o igual que Y divide ninguna fila porque ya era así antes de trasladar.

### Exclusión de los otros factores

Para cada primo \(Y<r\le Z\) no prescrito hay a lo sumo M clases prohibidas de j módulo r. Sea \(g_r\) la proporción prohibida. Entonces \(g_r\le M/r<1/2\) y
\[
 \Lambda=\sum_r g_r\ll M\log\log Y
\]
por la estimación de Mertens para los recíprocos de primos. Tomamos el entero impar k inmediatamente superior a \(M(\log\log Y)^2\). Al aplicar inclusión y exclusión inferior hasta k a \(1\le j\le T\), cada intersección asociada a un conjunto S de primos tiene cardinal
\[
 T\prod_{r\in S}g_r+O(M^{|S|}),
\]
por el teorema chino del resto. El producto principal completo es \(\prod_r(1-g_r)\ge e^{-2\Lambda}\). La cola de su expansión tiene valor absoluto a lo sumo \(\sum_{i>k}\Lambda^i/i!=o(e^{-2\Lambda})\), ya que \(k/\Lambda\to\infty\) cuando \(\Lambda>0\). El error entero conjunto está acotado por \((k+1)(ZM)^k\). Su logaritmo es
\[
 O(Y\sqrt{\log Y}(\log\log Y)^2)=o(Y(\log Y)^{3/4}).
\]
Con \(T=\lceil\exp(Y(\log Y)^{3/4})\rceil\) queda alguna solución positiva y \(\log(t_0+LT)=o(Y\log Y)\).

### Consecuencia para las series

Cada fila modificada conserva tamaño logarítmico \((1+o(1))p\log p\), y el cambio relativo es a lo sumo \(\exp(-(1-o(1))Y\log Y)\). Los divisores restantes superiores a Z aportan un error sumable en ambas series por la sección 3, pues B tiende a infinito y sigue habiendo \(O(p)\) factores primos por fila. Con un factor de tamaño \(Y^b\) por fila, el bloque aporta, salvo ese error, órdenes
\[
 H_Y\asymp Y^{3-2\delta-b}/\log Y,\qquad
 J_Y\asymp Y^{1-b\delta}/\log Y.
\]
Esto demuestra la tabla. Para la afirmación sobre H se usa la aditividad del logaritmo de Euler en factores coprimos. Para J se usan la monotonía y la subaditividad de (2).

Por tanto, el tamaño de las filas, sus congruencias hasta Y y sus diferencias dentro de cada bloque son compatibles tanto con convergencia como con divergencia. Los desplazamientos no conservan la igualdad \(pW_p=(p-1)!+1\). El resultado no excluye argumentos que aprovechen esa igualdad, las relaciones entre bloques o información adicional sobre la totiente exacta.

## 6. El paso abierto

Bastaría demostrar que para infinitos Y diádicos la suma de (4) sobre \(Y<p\le2Y\) supera una constante positiva fija. Una condición suficiente aún más simple es \(\sum_p D(U_p)^{1/499}=\infty\). Los cálculos de la sección 4 sólo dan un conjunto finito de bloques. La construcción de la sección 5 muestra por qué extrapolar a partir de congruencias pequeñas o del tamaño del factorial no proporciona la prueba que falta.

## Referencias

1. [Euler’s totient function](https://mathworld.wolfram.com/TotientFunction.html), fórmula del producto de Euler.
2. [Bombieri prime number theorem](https://encyclopediaofmath.org/wiki/Bombieri_prime_number_theorem), estimación media en progresiones.
3. DIVISORES_WILSON_1073.md, nota anterior incluida en el archivo de fuentes.
