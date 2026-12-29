# Erdős 1073 · El cociente, los triples de índices y la condición cuadrática

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, el texto y las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Para el cociente de SESGO_EXACTO_1073.md se mejora el error a \(N^{-13/40+o(1)}\) mediante resultantes de productos consecutivos. Además, se prueba una cota de potencia para el número de índices primos en la clase de los cuadrados, para casi todo primo de la ventana. Incluso dentro de esa clase hay que detectar el elemento 1. La separación requerida en infinitas escalas queda abierta.

## 1. El objetivo exacto

Sean \(N=2^k\), \(D=\lfloor N^{1/8}\rfloor\), \(N/2<q\le N\) primo, \(Q=q-1\), s la parte de Q formada por todas las potencias de primos de base a lo sumo \(N^{1/10}\) y \(h=Q/s\). Para el cociente conservamos los q con \(s\le q^{1/9}\), formando la familia \(\mathcal Q_N\). Para p primo impar menor que q escribimos
\[
 x_{p-1}=-(p-1)!\bmod q,\qquad
 a_q=\#\{p:x_{p-1}=1\},\qquad C_N=\sum_{q\in\mathcal Q_N}a_q.
\]
Se excluye p igual a q. Wilson da \(pq\mid(p-1)!+1\) en cada acierto y la factorización única da \(C_N\le A(N^2)\), con A la función del problema. La identidad complementaria, dado que \(q-p\) es par, es
\[
 x_{p-1}=1\quad\Longleftrightarrow\quad (q-p)!\equiv1\pmod q.
\]

Usamos las cantidades de las secciones 2 a 4 de la nota previa, incluida en el paquete. En particular, \(X_q(j)\) es la energía media de un mismo índice para la anchura \(Q-j\), corregida por \(i/h^2\), donde i cuenta los índices con \(x_{p-1}^h=1\). Con \(I=\pi(q)-2\),
\[
 B_q(j)=\frac{j}{Q-j}\left((1-1/h)I/Q-i/h^2\right),\quad
 X_N(j)=\sum_q X_q(j),\quad B=\sum_q B_q(D)\asymp N^{1/8}/\log^2 N.
\]
En esta sección las sumas sobre q se restringen a \(\mathcal Q_N\). La fórmula que probaremos es
\[
 \boxed{\displaystyle
 G_N:=2-\frac{X_N(2D)}{X_N(D)}
 =\frac{C_N}{C_N+B}+O(N^{-13/40+o(1)}) .} \tag{1}
\]
Como \(13/40>1/8\), incluso un solo acierto se distingue asintóticamente de cero. Si \(C_N=0\), \(|G_N|\ll N^{-13/40+o(1)}\). Si \(C_N\ge1\), entonces \(G_N\gg N^{-1/8}\log^2 N\).

Más precisamente, para cualquier \(0<\alpha<1/8\), a lo largo de una sucesión no acotada de ventanas,
\[
 G_N\ge N^{-1/8+\alpha-o(1)}
 \quad\Longleftrightarrow\quad C_N\ge N^{\alpha-o(1)}. \tag{2}
\]
En el sentido directo se usa \(C_N/(C_N+B)\le C_N/B\). En el inverso se distingue \(C_N\le B\) de \(C_N>B\), y se absorben los factores logarítmicos. En ambos sentidos el error es de orden estrictamente inferior. Para \(\alpha=1/499\) basta cualquiera de estas desigualdades para obtener exponente superior de A al menos \(1/998\). La equivalencia explica por qué un error mejor, por sí solo, no prueba la separación.

## 2. Tres índices y dos polinomios

Sea \(M_q(r)=\#\{n=p-1:x_n^r=1\}\). Para \(1\le R\le N\) se cumple
\[
 \sum_{N/2<q\le N\atop q\ \mathrm{primo}}
 \ \sum_{r\mid q-1\atop R\le r<2R} M_q(r)
 \ll N^{8/5+o(1)} R^{3/5}. \tag{3}
\]
La suma incluye incluso los q fuera de la familia.

**Prueba.** Separamos los índices pares según su clase módulo 4. Fijados q, r y la clase, ordenamos los índices contados. Tres consecutivos \(n,n+t,n+t+u\) tienen \(t,u\ge4\). Fijemos un umbral L. Los huecos mayores que L son a lo sumo \(N/L\) por lista. Salvo \(O(1+N/L)\) inicios, tenemos dos huecos sucesivos a lo sumo L. Al sumar sobre q y r, el coste de las excepciones es \(O(N^{2+o(1)}/L)\) para \(1\le L\le N\), usando \(\tau(q-1)=N^{o(1)}\) como cota superior.

Para cada triple restante n es raíz común módulo q de
\[
 F(Z)=\left(\prod_{j=1}^t(Z+j)\right)^r-1,\qquad
 J(Z)=\left(\prod_{j=t+1}^{t+u}(Z+j)\right)^r-1 .
\]
Los polinomios no tienen raíz común compleja. Para \(\operatorname{Re}Z\le-t-1/2\), el módulo del producto en F es al menos \(\prod_{j=0}^{t-1}(j+1/2)>1\), y en el otro semiplano el producto en J satisface la misma desigualdad con u. Su resultante entero \(\mathcal R\) es, pues, no nulo.

La matriz de Sylvester tiene dimensión \(r(t+u)\). Las normas de sus filas están acotadas por la suma de módulos de coeficientes del polinomio correspondiente, a lo sumo \(1+(2L+1)^{rL}\). Por Hadamard,
\[
 \log|\mathcal R|\ll r^2 L^2\log(2L).
\]
Si hay m raíces comunes distintas módulo q entonces \(q^m\mid\mathcal R\). En efecto, la imagen de la aplicación de Sylvester \((A,B)\mapsto AF+BJ\), con \(\deg A<\deg J\) y \(\deg B<\deg F\), está en el núcleo de m evaluaciones independientes sobre el espacio de polinomios de grado menor que \(\deg F+\deg J\). La caída de rango implica la divisibilidad por la forma normal de Smith. Todos los n de una misma lista son distintos módulo q. Para cada r,t,u fijos, los inicios sumados sobre todos los q cuestan por tanto \(O(r^2L^2)\) al dividir por \(\log(N/2)\).

Sumar los dos huecos y los r da \(O(R^3L^4)\). Para \(R\le N^{2/3}\) tomamos \(L=\lfloor N^{2/5}R^{-3/5}\rfloor\). Para R mayor basta la cota trivial \(N^{2+o(1)}\). Se obtiene (3).

## 3. Aplicación al cociente original

Para \(r\mid Q\), sea \(m_q(r)\) el número de índices de orden exacto r y sea \(P_j(r)\) la media de \(|1+z+\cdots+z^{j-1}|^2\) sobre las raíces primitivas de orden r. Por (1) y (3) de la nota previa, con \(\gamma=1-2/h\),
\[
 X_q(j)-B_q(j)
 =\frac{\gamma((Q-j)^2-j)}{Q(Q-j)}a_q+
 \frac{\gamma}{Q(Q-j)}\sum_{r\mid Q,\ r>1}m_q(r)(P_j(r)-j),
\]
\[
 |P_j(r)-j|\ll j\tau(r)^2\min(1,j/r)\qquad(r>1).
\]
Para \(j=D,2D\), sumamos los módulos de los términos restantes por intervalos diádicos de r. Usando \(m_q(r)\le M_q(r)\) y (3) obtenemos
\[
 \ll N^{-2/5+o(1)} j\sum_{R=1,2,4,\ldots\le N}
 R^{3/5}\min(1,j/R)
 \ll N^{-2/5+o(1)}j^{8/5}=N^{-1/5+o(1)} .
\]
Por debajo de j se suma una progresión creciente y por encima una decreciente. Como \(h\gg N^{8/9}\), el coeficiente del acierto es \(1+O(N^{-7/8})\). Por tanto
\[
 X_N(D)=B+C_N+O(N^{-7/8} C_N+N^{-1/5+o(1)}),
\]
\[
 X_N(2D)=2B+C_N+O(N^{-7/8}(B+C_N)+N^{-1/5+o(1)}).
\]
En la segunda línea se usa la fórmula explícita del sesgo. Dividiendo por una cantidad comparable a \(B+C_N\) sale (1), pues \(1/5+1/8=13/40\).

## 4. Un resultado positivo para la condición cuadrática

Ponemos \(\eta=1/248\), \(Y=N^\eta\), y restringimos temporalmente p a \([Y,2Y]\). Para todo N suficientemente grande, salvo a lo sumo \(N^{1-\eta+o(1)}\) primos q de la ventana, **cada uno de los dos signos** de
\[
 \left(\frac{-(p-1)!}{q}\right)
\]
aparece al menos \(N^{\eta-o(1)}\) veces entre esos p primos. El símbolo es el de Legendre. Los tamaños Y son asintóticos y el argumento no se contrasta con las ventanas pequeñas de la sección 7.

**Paso 1. Pares cercanos.** Usamos la prueba de Polymath8b [1] para obtener \(Y^{1-o(1)}\) pares \(p<p'\) en el intervalo con \(p'-p\le246\). Precisamos por qué se usa la prueba cuantitativa. En el lema 3.4 y la aplicación de los teoremas 3.12 y 3.13(i) a la 50-tupla de la figura 1, la desigualdad estricta de los parámetros proporciona una suma positiva de tamaño al menos \(Y^{1-o(1)}\) en el intervalo diádico. En la notación de ese lema la escala es \(B^{1-k}Y/W\), con k fijo y B y W subpolinómicos. Los pesos de la sección 5.3 son cuadrados de combinaciones finitas de productos de sumas sobre divisores, con funciones acotadas fijas tras elegir el margen estricto. Cada sumando positivo cuesta a lo sumo \(Y^{o(1)}\) por la cota del divisor y el factor logarítmico de los primos. Cada sumando positivo exige dos primos. Descartar los desplazamientos que exceden el extremo superior elimina a lo sumo 246 inicios. Extrayendo codiciosamente intervalos disjuntos se pierde a lo sumo un factor constante, ya que el diámetro es fijo. Así obtenemos M pares con \(M=Y^{1-o(1)}\). La sola afirmación sobre el límite inferior de los huecos no bastaría.

**Paso 2. Ortogonalidad al variar q.** Para cada par j, tomamos \(b_j=\prod_{m=p_j}^{p'_j-1}m\) y su parte libre de cuadrados \(d_j\), de forma que \(b_j/d_j\) es un cuadrado. El primo \(p_j>Y\) (se puede descartar el extremo izquierdo) divide exactamente una vez su producto y no divide ningún otro, por disjunción y porque \(2p_j>2Y\). Los \(d_j\) son distintos y a lo sumo \((2Y)^{246}\).

Para enteros impares m consideramos \(S(m)=\sum_j(d_j/m)\) con símbolos de Jacobi. Para dos índices distintos, el producto de los símbolos es un carácter no principal sobre los impares, extendido por cero en los pares, de módulo \(4d_jd_k\). Esto se deduce por reciprocidad cuadrática y el factor privado \(p_j\). Por Pólya–Vinogradov [2], la suma sobre m de ese producto en la ventana es \(O(Y^{246}\log N)\), válida también para caracteres inducidos. Con la diagonal trivial,
\[
 \sum_{N/2<m\le N,\ m\ \mathrm{impar}} |S(m)|^2
 \ll NM+M^2 Y^{246}\log N.
\]
Hay a lo sumo \(O(N/M+Y^{246}\log N)=N^{1-\eta+o(1)}\) excepciones con \(|S(m)|>M/2\). Para q primo no excepcional, al menos \(M/4\) cocientes de factoriales tienen signo negativo. Cada uno fuerza un extremo de cada signo, con extremos distintos. Esto prueba la afirmación.

## 5. Cuántos candidatos sobreviven y dónde falta la prueba

Sea \(\mathcal S_N\) la subfamilia con \(s=2\). Tiene \(\gg N/\log^2 N\) primos. Para verlo se parte de \(q\equiv3\pmod4\) primo y se criban los divisores primos impares \(\ell\le N^{1/10}\) de \(q-1\). Para d impar libre de cuadrados la condición conjunta es una clase reducida módulo \(4d\). La densidad relativa es \(1/\varphi(d)\). Bombieri–Vinogradov hasta \(d\le N^{2/5}\) da error total \(O_A(N/\log^A N)\) para A fijo arbitrario con término principal basado en la integral logarítmica. La criba lineal inferior [3] de dimensión uno, con límite de cribado \(z=N^{1/10}+1/2\) y nivel \(N^{2/5}\), tiene parámetro que tiende a 4 y constante positiva. Si z elimina algún primo extra se obtiene una subfamilia suficiente. El producto local \(\prod_{2<\ell<z}(1-1/(\ell-1))\asymp1/\log z\) por Mertens. Esto da la cota indicada.

Aquí H es exactamente el subgrupo de los cuadrados. Si \(i_q^*\) cuenta los p en \([Y,2Y]\) con \(x_{p-1}\in H\), la sección 4 prueba
\[
 L_N:=\sum_{q\in\mathcal S_N}\frac{2i_q^*}{q-1}=N^{1/248+o(1)}. \tag{4}
\]
Es el término de los caracteres principal y cuadrático de la expansión exacta para esos p y q. Sea
\[
 R_N=\sum_{q\in\mathcal S_N}\frac1{q-1}
 \sum_{\chi^2\ne1}\sum_{Y\le p\le2Y,\ p\ \mathrm{primo}}\chi(x_{p-1}).
\]
Todo carácter en R tiene orden mayor que \(N^{1/10}\). Por ortogonalidad \(L_N+R_N\) es el número exacto de aciertos restringidos. Bastaría demostrar en infinitas ventanas
\[
 R_N\ge -(1-N^{-1/500})L_N, \tag{5}
\]
pues \(1/248-1/500>1/499\). Es una condición suficiente más restrictiva que el problema completo. No se ha probado (5).

**La concentración de los posibles aciertos es extrema.** Para p fijo hay a lo sumo \(O(Y)\) primos q en la ventana que dividen \((p-1)!+1\), por comparación de logaritmos. Sumando en p hay a lo sumo \(O(Y^2/\log Y)\) primos q con algún acierto restringido. Así, para casi cada q de \(\mathcal S_N\), hay \(N^{1/248-o(1)}\) candidatos cuadrados y a la vez cero aciertos en esta banda. La contribución de orden elevado cancela exactamente la proyección en esas filas. Esto no afirma que la cancelación sea total al sumar todas las filas, ni excluye aciertos para p mayores.

## 6. Por qué las correlaciones que sólo usan cocientes de residuos no bastan

Para casi todo q de la sección anterior existe un candidato cuadrado \(x_{p-1}\), aunque la banda no tenga aciertos. Multiplicar todos sus residuos por \(u=x_{p-1}^{-1}\in H\) produce al menos un acierto. Quedan intactos los cocientes entre residuos, las clases cuadráticas de cada índice, las magnitudes de las sumas de caracteres y las relaciones multiplicativas entre términos consecutivos. Cambia la normalización inicial del factorial. Estas listas modificadas sólo sirven como control lógico. No son factoriales que aporten soluciones al problema.

Por ello una prueba basada únicamente en esos datos invariantes necesitaría incorporar además la posición absoluta respecto del residuo 1. La restricción a primos pequeños de la sección 5 sugiere estudiar directamente los divisores en \((N/2,N]\) de los enteros \(((p-1)!+1)/p\). Para la banda, el valor de \(L_N+R_N\) es exactamente la suma sobre p del número de esos divisores primos con \(s=2\), contando una vez cada pareja. El factor p automático ya está retirado.

## 7. Ampliación del cálculo del cociente completo

| N | Primos de la familia | Primos q con acierto | Aciertos | Cociente | Tras retirar aciertos |
|---:|---:|---:|---:|---:|---:|
| \(2^{19}\) | 7634 | 590 | 621 | 1,000000598728 | 2,000000101796 |
| \(2^{20}\) | 14500 | 1156 | 1205 | 0,999999725477 | 1,999999919993 |

Se utilizaron todos los p impares menores que q para el cociente original. Los 1826 pares nuevos se verificaron con la igualdad complementaria de la sección 1 y, por separado, calculando el factorial directamente módulo pq. La tabla no verifica los exponentes asintóticos. El paquete contiene los pares, las distribuciones por órdenes, el código, la nota previa y las instrucciones de reproducción.

## Referencias

1. D. H. J. Polymath, [Variants of the Selberg sieve, and bounded intervals containing many primes](https://arxiv.org/pdf/1407.4897), lema 3.4, teoremas 3.12 y 3.13, sección 5.3 y figura 1.
2. [Desigualdad de Pólya–Vinogradov](https://w3.impa.br/~goncalves/NotesDavenport.pdf#page=46), notas alojadas en IMPA.
3. T. Tao, [The linear sieve and Chen’s theorem](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/), teorema 2 y aplicación de Bombieri–Vinogradov en la sección 3.
