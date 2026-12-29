# Erdős 1073 · Divisores excepcionales del cociente de Wilson

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, el texto y las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Para el valor exacto del factorial se certifica una cota en todas las ventanas reales de un intervalo finito, incluso exigiendo que el segundo primo sea mayor que el cuadrado del primero. Se da un criterio de divergencia que descarta una cola infinita de divisores y una alternativa sobre los factores grandes si fracasa la refutación. Se prueba también una cota en todas las escalas grandes al variar el término añadido de forma que el factor de Wilson se conserve. Sigue abierta la cota inferior en escalas arbitrariamente grandes para el desplazamiento cero.

## 1. Los dos primos

Para cada primo impar p escribimos
\[
 F_p=(p-1)!+1,\qquad W_p=F_p/p,\qquad V_p=W_p/p^{v_p(W_p)}.
\]
Wilson asegura la integridad. Todo primo de \(V_p\) es mayor que p, porque los primos menores que p dividen el factorial. Para \(q>p\),
\[
 q\mid W_p\quad\Longleftrightarrow\quad pq\mid F_p
 \quad\Longleftrightarrow\quad (q-p)!\equiv1\pmod q.
\]
La última equivalencia se obtiene por Wilson en q tomando el complemento de longitud par. Los pares distintos dan productos distintos. El caso \(p\mid W_p\) da el producto \(p^2\), que se cuenta aparte.

Para \(p\ge7\), el resultado de Liouville recogido por Erdős y Stewart [1] implica \(V_p>1\). Esto sólo obliga a tener un segundo primo de tamaño a lo sumo \(W_p\), que crece como \(\exp((1+o(1))p\log p)\).

Sea \(A(x)\) el número de compuestos menores que x que dividen algún factorial más uno, y sea \(\alpha=\limsup_{x\to\infty}\log(1+A(x))/\log x\). El objetivo de esta etapa es \(\alpha\ge1/998>0{,}001\).

Para \(N/2<q\le N\), sea \(s_N(q)\) el producto de todas las potencias primas completas de \(q-1\) cuyas bases son a lo sumo \(N^{1/10}\). Denotamos por \(C_N\) el número de pares \(p<q\) con \(q\mid W_p\) y \(s_N(q)^9\le q\) en esa ventana. Cuando se fija q en una serie, el filtro se evalúa en el único extremo diádico \(N(q)=2^{\lceil\log_2 q\rceil}\) que lo contiene. Escribimos \(\mathcal Q\) para los q así aceptados. La nota anterior muestra por qué basta \(C_N\ge N^{1/499-o(1)}\) en infinitas ventanas diádicas. También se deduce directamente de \(C_N\le A(N^2)\).

## 2. Un criterio de divergencia con error de truncación sumable

Fijemos \(\delta=1/499\). Sea \(U_p\) el divisor de \(V_p\) que conserva con sus multiplicidades sólo los primos \(q>p^2\) pertenecientes a \(\mathcal Q\). Tomamos \(\varphi(1)=1\). Consideremos la serie de términos no negativos
\[
 \mathcal H=\sum_{p\text{ primo impar}}p^{2-2\delta}\log\frac{U_p}{\varphi(U_p)}. \tag{1}
\]
La divergencia de (1) implicaría la cota buscada para \(C_N\). Es equivalente a la divergencia de la serie
\[
 \boxed{\displaystyle
 \sum_p p^{-2/499}
 \sum_{\substack{p^2<q\le p^4,\ q\in\mathcal Q\\ q\mid W_p}}
 \frac{p^2}{q}.} \tag{2}
\]
Aquí y en adelante q es primo. Las multiplicidades no intervienen.

**Prueba.** La fórmula de Euler da
\[
 \log(U_p/\varphi(U_p))=\sum_{q\mid U_p}-\log(1-1/q).
\]
Sustituir cada término por \(1/q\) cuesta \(O(1/q^2)\). Hay \(O(p)\) factores primos distintos porque \(\log W_p\le p\log p\) y cada uno es al menos p. Con el peso exterior, el coste por fila es \(O(p^{-1-2\delta})\). Por la misma razón la parte con \(q>p^4\) en la suma ponderada de recíprocos es \(O(p^{-1-2\delta})\). Ambos errores son sumables. Incluso sin la restricción de primalidad al sumar estas cotas, la cola a partir de \(p>Y\) es \(O_\delta(Y^{-2\delta})\).

Para cada pareja de (2), como \(p^2<q\),
\[
 \frac{p^{2-2\delta}}q\le q^{-\delta}.
\]
Así (2) está acotada superiormente por \(2^\delta\sum_k 2^{-k\delta} C_{2^k}\). Si para algún \(\varepsilon>0\) se tuviese \(C_{2^k}\le 2^{k(\delta-\varepsilon)}\) en todas las escalas grandes, la serie convergería. La divergencia fuerza el resultado por extracción de una subsucesión. Sólo se ha probado la suficiencia de la divergencia.

**Una versión sin imponer el filtro ni la banda inferior.** Para el problema original basta que diverja
\[
 \sum_p p^{1-\delta}\log\frac{V_p}{\varphi(V_p)}. \tag{3}
\]
En efecto, \(-\log(1-1/q)\le2/q\) y \(p^{1-\delta}/q\le q^{-\delta}\le(pq)^{-\delta/2}\). Si \(\alpha<\delta/2\), la serie de \((pq)^{-\delta/2}\) sobre los productos distintos converge por agrupación diádica. En (3) se puede despreciar \(q>p^3\) con coste por fila \(O(p^{-1-\delta})\). La versión (3) permite contar primos grandes que no satisfacen el filtro de la investigación sobre caracteres.

## 3. Qué impondría el fracaso del objetivo sobre los primos enormes

Sea \(Y<p\le2Y\) primo y sea \(B(Y)\) el número de esas filas en que algún primo \(p\le q\le Y^{248}\) divide \(W_p\), admitiendo el caso diagonal. Cada una aporta un producto distinto \(pq\le2Y^{249}\). Por consiguiente, si \(\alpha<1/998\), existe \(\varepsilon>0\) tal que para todo Y suficiente
\[
 B(Y)\ll Y^{249/998-\varepsilon}.
\]
En particular, en casi todas las filas el cociente tendría solamente divisores primos mayores que \(Y^{248}\).

**Cantidad de primos distintos.** Bajo esa misma hipótesis, todos los bloques suficientemente grandes contienen en conjunto
\[
 \gg Y/(\log Y)^2
\]
primos **distintos** mayores que \(Y^{248}\) dividiendo cocientes de Wilson de filas sin un divisor pequeño. La misma conclusión se cumple incondicionalmente en cualquier bloque grande con \(B(Y)\le\frac12(\pi(2Y)-\pi(Y))\).

Para probarlo, las filas restantes aportan \(\sum_p\log W_p\gg Y^2\) por Stirling y el teorema de los números primos. Fijemos un primo q de su unión y ordenemos sus valoraciones positivas \(v_1\ge\cdots\ge v_m\). La primera da \(v_1\log q\ll Y\log Y\). Entre las primeras j filas, \(j\ge2\), hay dos p y r con \(p<r\) a distancia a lo sumo \(Y/(j-1)\). Ambos factoriales son congruentes con \(-1\) módulo \(q^{v_j}\), por lo que
\[
 q^{v_j}\mid \prod_{i=p}^{r-1} i-1,\qquad
 v_j\log q\le\frac{Y\log(2Y)}{j-1}.
\]
El entero de la derecha de la divisibilidad es positivo. La suma en j da \(O(Y\log^2Y)\) por primo. Dividir la masa total por este máximo prueba la cota. Este argumento permite detectar la concentración, pero no contradice que los factores distintos sean todos enormes. El número de primos por sí solo no controla la altura.

## 4. Un resultado en escalas arbitrariamente grandes con una perturbación común

Estudiamos el desplazamiento entero t en los cocientes, de modo que
\[
 p(W_p+t)=(p-1)!+1+pt.
\]
El primer factor p se conserva exactamente para todo t. Sea
\[
 S_Y(t)=\#\{Y<p\le2Y,\ 4Y^2<q\le8Y^2:\ q\mid W_p+t\},
\]
con p y q primos. Para Y grande, estos q están entre \(p^2\) y \(p^4\). Se puede imponer también el filtro anterior eligiendo \(Y=2^j\) y \(N=8Y^2\).

**Teorema.** Sean \(\mathcal P\) las filas y \(\mathcal R\) los q de la ventana, con o sin el filtro. Supongamos \(|\mathcal R|\gg Y^2/\log Y\). Con \(M=|\mathcal P|\) y \(\mu=M\sum_{q\in\mathcal R}1/q\asymp Y/\log^2Y\), para todo intervalo I de T enteros consecutivos,
\[
 \sum_{t\in I}|S_Y(t)-\mu|^2
 \ll (T+Y^4)\frac{Y}{\log^2Y}. \tag{4}
\]
En la versión filtrada, \(S_Y\) cuenta sólo los q conservados. La hipótesis de cardinalidad para esa familia se obtiene de la sección 6 de SESGO_EXACTO_1073.md, incluida en el paquete. Sin filtro se sigue del teorema de los números primos.

Por tanto, si \(T\ge Y^3\log^4 Y\), para todos salvo \(O(T/\log Y)\) desplazamientos de I se cumple
\[
 S_Y(t)=\mu\big(1+O((\log Y)^{-1/2})\big).
\]
No se afirma que uno de esos desplazamientos sea cero.

**Prueba.** Sea \(e(x)=\exp(2\pi i x)\). Por ortogonalidad aditiva,
\[
 S_Y(t)-\mu=\sum_{q\in\mathcal R}\sum_{a=1}^{q-1} b_{q,a}e(at/q),
 \qquad b_{q,a}=q^{-1}\sum_{p\in\mathcal P}e(aW_p/q).
\]
Las fracciones reducidas tienen separación circular al menos \(1/(64Y^4)\). Por la gran criba aditiva en forma dual [2] basta probar \(\sum |b_{q,a}|^2\ll Y/\log^2 Y\). Incluyendo el término cero para obtener una cota superior y aplicando Parseval,
\[
 \sum_{q,a\ne0}|b_{q,a}|^2
 \le\sum_{q\in\mathcal R}\frac1q
 \#\{(p,r)\in\mathcal P^2:q\mid W_p-W_r\}.
\]
La diagonal aporta \(\mu\). Si \(p<r\), los cocientes son estrictamente crecientes para esos índices grandes, como se ve comparando los factoriales consecutivos. El entero no nulo \(W_r-W_p\) tiene logaritmo \(O(Y\log Y)\), luego a lo sumo \(O(Y)\) divisores primos en la ventana. La contribución de los pares distintos es \(O(M^2Y/Y^2)=O(Y/\log^2Y)\). Esto prueba (4) y la afirmación excepcional se deduce por Chebyshev.

El resultado acota la concentración conjunta en t. En el valor fijo \(t=0\) aún es posible que todos los términos no constantes cancelen el principal. En particular, el teorema para t variable no contribuye productos a A salvo cuando se verifica el caso cero.

## 5. Certificado finito para el término exacto

Se calcularon los 1026 cocientes para \(5\le p\le8192\) y los máximos comunes divisores
\[
 g_p=\gcd\left(W_p,\prod_{q<2^{30},\ q\ \mathrm{primo}} q\right).
\]
El primorial incluye 54 400 028 primos. Se procesó por segmentos, reduciendo sus productos módulo el producto de los cocientes. Un árbol de restos permite recuperar el valor módulo cada fila incluso si dos filas tienen factores en común. Cada \(g_p\) es libre de cuadrados. Tras descomponerlo se comprobó el producto de los factores, la primalidad por divisiones hasta la raíz cuadrada y la congruencia directa \((p-1)!\equiv-1\pmod{pq}\).

| Selección | Pares | Filas p distintas | Primos q distintos |
|---|---:|---:|---:|
| Todos, incluidos cuadrados | 1043 | 654 | 1026 |
| \(q>p\) | 1040 | 652 | 1023 |
| \(q>p^2\) | 317 | 266 | 317 |
| \(q>p^3\) | 40 | 34 | 40 |

Los tres cuadrados corresponden a 5, 13 y 563. Hay 307 pares con \(p^2<q\le p^4\). Para estos últimos se verificó la cota continua
\[
 \boxed{C_N>N^{1/14}\quad(2^{22}\le N\le2^{30})}
\]
manteniendo el filtro de \(s_N(q)\) y usando sólo los pares de la banda indicada. Sin ese filtro, en el mismo intervalo, el recuento en la ventana supera \(N^{1/8}\). Son cotas inferiores obtenidas de una sublista y no recuentos exhaustivos de todos los p menores que q.

Cada pareja interviene para \(q\le N<2q\). La lista de cortes incluye q, \(2q\), los extremos del intervalo y las potencias décimas de primos que cambian el filtro. En cada intervalo \([a,b)\) se comprobó con enteros que el número filtrado elevado a 14 y el no filtrado elevado a 8 exceden b. El extremo final se comprobó por separado. El archivo celdas.tsv contiene 481 intervalos y el punto final.

| N | Pares certificados de la banda | Con filtro |
|---:|---:|---:|
| \(2^{22}\) | 8 | 3 |
| \(2^{24}\) | 25 | 9 |
| \(2^{26}\) | 38 | 9 |
| \(2^{28}\) | 30 | 11 |
| \(2^{30}\) | 48 | 17 |

La última tabla no estima el tamaño de los factores restantes de cada cociente. El archivo sumas.tsv contiene cotas inferiores de la suma de \(p^2/q\) en los bloques de p, con y sin el filtro diádico. El tope computacional en q puede ser menor que \(p^4\).

## 6. Qué queda exactamente

Una vía concreta para el valor fijo es probar la divergencia de (2) o de (3). Por ejemplo, para (2) bastaría obtener
\[
 \sum_{Y<p\le2Y}\sum_{\substack{p^2<q\le p^4,\ q\in\mathcal Q\\q\mid W_p}}\frac{p^2}{q}
 \ge cY^{2/499}
\]
con una constante positiva c en infinitos bloques diádicos. Cada bloque aportaría una cantidad positiva uniforme a la serie. Las estimaciones de las secciones 3 y 4 no demuestran esta desigualdad. El intervalo verificado tampoco se extrapola.

## Referencias

1. P. Erdős y C. L. Stewart, [On the greatest and least prime factors of n!+1](https://www.renyi.hu/~p_erdos/1976-27.pdf), sección 3, sobre el resultado de Liouville.
2. H. L. Montgomery y R. C. Vaughan, [The large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf), forma trigonométrica y dualidad.
3. SESGO_EXACTO_1073.md y COCIENTE_1073.md, notas previas del proyecto. La única entrada de distribución de primos de esas notas que usa la sección 4 es el tamaño de la familia filtrada.
