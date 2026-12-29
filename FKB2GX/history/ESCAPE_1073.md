# Erdős 1073 · ¿Pueden escapar todos los divisores primos del cociente de Wilson?

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) desarrolló las pruebas, redactó esta nota y ejecutó las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

## 1. Resultado y límite

Para \(p\) primo impar definimos
\[
 F_p=(p-1)!+1,\qquad W_p=F_p/p,\qquad V_p=W_p/p^{v_p(W_p)}.
\]
Wilson da la integridad de \(W_p\). Ningún primo menor que \(p\) divide a \(F_p\). Al quitar todas las potencias de \(p\), los primos que quedan son precisamente los \(q>p\) que dividen a \(W_p\). Esto separa los cuadrados \(p^2\), que también son útiles para el problema original. En esta nota \(p,q,r\) representan primos salvo indicación expresa. Los logaritmos son naturales. Las sumas sobre divisores primos cuentan cada uno una sola vez por fila.

**Resultado principal.** Se demuestra la convergencia
\[
 \boxed{\displaystyle
 \sum_{p}\ \sum_{\substack{q\mid V_p\\q>p^{3/2}}}
       \left(\frac pq\right)^4<\infty .}
 \tag{1}
\]
Incluso puede bajarse el corte a \(p^{3/2}/(\log p)^a\) con \(0\le a<1/10\). La estimación elemental por separado en cada fila daría \(O(1/p)\) en el corte original, insuficiente para sumar sobre los primos. La mejora viene de contar qué ocurre cuando un divisor aparece en dos filas próximas.

También se prueba una cota para los primos contados **una sola vez en todo el bloque**. Si para todo \(P<p\le2P\) faltan divisores \(p<q\le p^{3/2}\), entonces
\[
 \boxed{\displaystyle
 U_4(P):=\sum_{q\mid\prod_{P<p\le2P}V_p}(P/q)^4
 \ \le\ \frac{2/9+o(1)}{\sqrt P\log P}.}
 \tag{2}
\]
Por ello, para descartar el escape sistemático bastaría superar la constante \(2/9\) en el límite superior de \(\sqrt P\log P\,U_4(P)\). En todas las ventanas reales con \(4096\le P\le2\,097\,152\) verificamos \(U_4(P)\ge0{,}03874\,P/\log^2 P\). Este intervalo es finito.

**Sigue abierto** demostrar que para infinitos \(p\) existe tal \(q\). El paso adicional para refutar el #1073 por esta vía exige abundancia suficiente en función del tamaño de los productos. La convergencia de la parte exterior, por sí sola, es compatible con que la serie completa converja.

## 2. Dos filas con un divisor común

Escribimos \(L=\log P\) y tomamos \(P\) real suficientemente grande. Para \(Y\ge P\) sea
\[
 B(P,Y)=\#\{(p,q):P<p\le2P,\ Y<q\le2Y,\ q\mid V_p\}.
\]
**Proposición 1.** Uniformemente en \(Y\ge P\),
\[
 B(P,Y)\ll P Y^{2/3}L^{-4/3}. \tag{3}
\]

**Prueba.** Primero supongamos \(P\le Y\le P^2\). Para cada \(q\) ordenamos las filas en las que aparece. Si \(p<r\) son consecutivas en esa lista y \(g=r-p\), la identidad factorial implica
\[
 q\mid H_g(p),\qquad H_g(Z)=\prod_{i=0}^{g-1}(Z+i)-1.
 \tag{4}
\]
En efecto, al multiplicar \(F_p\) por el producto del intervalo y restar \(F_r\) queda exactamente \(H_g(p)\). La identidad sirve incluso para un divisor compuesto común.

Sea \(H=\lceil(YL)^{1/3}\rceil\). Para \(P\) grande, \(H\le P\) y \(\log H\asymp L\). Por cada \(q\), su primera aparición y las precedidas de un hueco mayor que \(H\) suman a lo sumo \(1+P/H\). En total son \(O(PY/(HL))\), por la cota para el número de primos hasta \(2Y\).

Para los demás huecos basta contar todas las parejas \(p<r\le\min(2P,p+H)\). Hay \(O(P/L)\) elecciones de \(p\) y \(O(H/\log H)\) de \(r\) por Brun–Titchmarsh [2] con módulo 1. Para cada pareja, \(0<H_g(p)<(2P)^g\). Por tanto, el número de divisores primos distintos \(q>Y\) que pueden intervenir es a lo sumo \(g\log(2P)/\log Y\ll H\). De aquí
\[
 B(P,Y)\ll\frac{PY}{HL}+\frac{PH^2}{L^2}
 \ll\frac{P Y^{2/3}}{L^{4/3}}.
\]
La segunda restricción de primalidad, sobre \(r\), es la que permite obtener en el denominador una potencia del logaritmo mayor que uno.

Si \(Y>P^2\), usamos \(V_p\le W_p<p^p\). Al ser sus divisores primos mayores que \(p\), tiene menos de \(p\) factores distintos. De aquí \(B(P,Y)\ll P^2/L\), que implica (3) en ese rango. \(\square\)

### 2.1. La parte de la serie por encima del corte

Multiplicamos (3) en los bloques \((2^jY,2^{j+1}Y]\) por \((2P/(2^jY))^4\) y sumamos la progresión geométrica. Resulta
\[
 \sum_{P<p\le2P}\ \sum_{\substack{q\mid V_p\\q>Y}}(p/q)^4
 \ll \frac{P^5}{Y^{10/3}L^{4/3}}. \tag{5}
\]
Para \(Y=P^{3/2}\) se cancelan las potencias de \(P\). El corte individual \(p^{3/2}\) solo estrecha la suma. En \(P=2^j\) se obtiene \(O(j^{-4/3})\). Esto prueba (1) y da un resto \(O((\log X)^{-1/3})\) al restringir a \(p>X\). Con \(Y=P^{3/2}/(\log(2P))^a\) la serie mayorante es \(\sum_j O(j^{-4/3+10a/3})\), convergente para \(a<1/10\).

Existe también una consecuencia para la totiente ordinaria. Si \(b_p\) es el déficit \(1-\prod(1-1/q)\) restringido a \(q\mid V_p,\ q>p^{3/2}\), entonces
\[
 b_p\le\sum_{\substack{q\mid V_p\\q>p^{3/2}}}q^{-1}\le p^{-1/2},
 \qquad \sum_p b_p^2<\infty.
\]
En efecto, al sumar (3) con peso \(1/q\) para \(q>P^{3/2}\) obtenemos \(\sum_{P<p\le2P} b_p\ll P^{1/2}/L^{4/3}\). Se multiplica por el máximo y se suman los bloques.

### 2.2. Una limitación de los argumentos basados en contar factores

Sea \(\omega(m)\) el número de divisores primos distintos de \(m\). La cota (3) también da
\[
 \frac{\sum_{P<p\le2P}\omega(V_p)}{\sum_{P<p\le2P}p}
 \le \frac23-\frac29\frac{\log\log P}{\log P}
           +O(1/\log P). \tag{6}
\]
En efecto, con \(Z=P^{3/2}\sqrt L\) y \(\log^+ u=\max(0,\log u)\),
\[
 \sum_{P<p\le2P}\sum_{q\mid V_p}\log^+(Z/q)
 \ll \frac{P Z^{2/3}}{L^{4/3}}\ll P^2/L .
\]
Para verlo, el recuento acumulado hasta \(t\ge P\) es \(O(Pt^{2/3}/L^{4/3})\) sumando (3) en bloques desde \(P\). Se integra contra \(dt/t\) de \(P\) a \(Z\). Por otro lado,
\[
 \omega(V_p)\log Z\le\log V_p+\sum_{q\mid V_p}\log^+(Z/q).
\]
Usamos \(\log V_p\le p\log(2P)\) y \(\sum p\asymp P^2/L\) en el bloque [3]. Al dividir por \(\log Z=(3L+\log L)/2\) sale (6). Por tanto, intentar forzar un divisor pequeño solo por una media de más de \(2p/3\) factores tropieza con una cota superior en sentido contrario.

## 3. Qué cota inferior sería suficiente

Definimos el déficit de la totiente de Jordan de orden cuatro y su suma ponderada
\[
 D_4(m)=1-\frac{J_4(m)}{m^4}=1-\prod_{q\mid m}(1-q^{-4}),
 \quad D_4(1)=0,\qquad E(X)=\sum_{p\le X}p^4D_4(V_p).
\]
Esta definición usa el cociente completo, sin imponer a priori que alguno de sus factores sea pequeño. Sea
\[
 S(X)=\sum_{p\le X}\ \sum_{\substack{q\mid V_p\\q\le p^{3/2}}}(p/q)^4 .
\]

**Proposición 2.** Para una constante real \(C\),
\[
 E(X)=S(X)+C+O((\log X)^{-1/3}). \tag{7}
\]
En particular, si \(E(X)\) no está acotada, habrá infinitas filas con un divisor en la banda, incluso tras el recorte logarítmico de la sección 2.1 para cada \(a<1/10\) no negativo.

**Prueba.** Ponemos \(l_p=\sum_{q\mid V_p}q^{-4}\le p^{-3}\). Las dos primeras desigualdades de Bonferroni dan \(0\le l_p-D_4(V_p)\le l_p^2/2\). Tras multiplicar por \(p^4\) el error está acotado por \(1/(2p^2)\), que es sumable. El otro error, de signo contrario, es el de (1). Sus sumas parciales tienen el resto estimado tras (5), lo que prueba (7). La misma prueba de convergencia funciona con el corte rebajado y un resto distinto. \(\square\)

Así, si faltan aciertos en todo un bloque, necesariamente
\[
 \Delta E(P):=E(2P)-E(P)\ll(\log P)^{-4/3}. \tag{8}
\]
La hipótesis \(\Delta E(P)\gg 1/\log P\) para \(P\) arbitrariamente grande ya sería suficiente para excluir el escape sistemático. No se ha probado esa hipótesis.

### 3.1. Contar una sola vez cada primo del bloque

Sea \(M(P)=\prod_{P<p\le2P}V_p\). Para \(k>1\) fijado ponemos
\[
 U_k(P)=\sum_{q\mid M(P)}(P/q)^k.
\]
El teorema de los números primos [3] y la sumación parcial dan
\[
 \sum_{q>Z}q^{-k}
 =-\frac{\pi(Z)}{Z^k}+k\int_Z^\infty\frac{\pi(t)}{t^{k+1}}\,dt
 \sim \frac{Z^{1-k}}{(k-1)\log Z}.
\]
En la última equivalencia se usa \(\pi(t)\sim t/\log t\) y se integra por partes. Si ninguna fila del bloque admite \(q\le p^{3/2}\), todos los divisores primos de \(M(P)\) superan \(P^{3/2}\). Incluso contando cada primo posible por encima de ese umbral se obtiene
\[
 U_k(P)\le\left(\frac{2}{3(k-1)}+o(1)\right)
             \frac{P^{(3-k)/2}}{\log P}. \tag{9}
\]
Para \(k=4\) esto prueba (2). Para \(k=3\) el límite superior de \(\log P\,U_3(P)\) bajo escape sistemático sería a lo sumo \(1/3\). La estimación (9) no podría aplicarse directamente a la suma por filas, donde un mismo primo puede repetirse.

**Objetivo aritmético sin listar los divisores.** Una forma suficiente de superar (2) es
\[
 \limsup_{P\to\infty} P^{9/2}\log P
 \left(1-\frac{J_4(M(P))}{M(P)^4}\right)>\frac29. \tag{10}
\]
En efecto \(P^4D_4(M(P))\le U_4(P)\). Los dos límites superiores normalizados son iguales. En efecto, por Bonferroni, la diferencia absoluta de las dos expresiones a escala finita es a lo sumo
\[
 \tfrac12 P^{9/2}\log P
 \left(\sum_{q>P}q^{-4}\right)^2\ll P^{-3/2}/\log P.
\]
La utilidad de (10) es precisar la escala del déficit que faltaría demostrar para un único entero construido a partir de todo el bloque. Evaluar la totiente de Jordan de ese entero sigue siendo una dificultad aritmética.

### 3.2. Diferencia entre infinitud y refutación

Sea \(A(x)\) el número de compuestos menores que \(x\) que dividen algún \(n!+1\), como en el #1073 [1]. Sea \(A_*(x)\) el subrecuento formado por los \(pq<x\) de la banda \(q\mid V_p,\ q\le p^{3/2}\). Por Wilson y \(q\ne p\), todos dividen a \(F_p\). La factorización única y \(p<q\) identifican cada pareja. Para una función no negativa ponemos
\[
 e(G)=\limsup_{X\to\infty}\frac{\log(1+G(X))}{\log X},
 \qquad \alpha=e(A).
\]
Se tiene
\[
 \boxed{\quad e(U_4)\le e(E)\le2e(A_*)\le 2\alpha .\quad} \tag{11}
\]
En efecto, \(U_4(P)\le\sum_{P<p\le2P}p^4l_p\le E(2P)+O(1)\). Para \(e(A_*)<s\le4\), la serie \(\sum_m m^{-s}\) sobre los productos de la banda converge al agruparlos en bloques diádicos y usar \(A_*(x)\ll x^{s'}\) con \(e(A_*)<s'<s\). Para \(p\le X\) y \(p<q\),
\[
 (p/q)^4\le(p/q)^s=p^{2s}(pq)^{-s}\le X^{2s}(pq)^{-s}.
\]
Así \(S(X)\ll_s X^{2s}\). Aplicamos (7) y hacemos descender \(s\) hasta \(e(A_*)\).

Por tanto, \(e(E)\ge1/500\) o \(e(U_4)\ge1/500\) daría \(\alpha\ge1/1000\). También bastaría la divergencia de \(\sum_p p^{4-1/500}D_4(V_p)\), ya que con \(e(E)<1/500\) la serie convergería por bloques diádicos. El exponente \(1/500\) corresponde a una suma ponderada. Una cota de ese orden sobre el número sin ponderar de parejas no da automáticamente la misma conclusión. La mera infinitud de las filas tampoco la da.

## 4. Un refinamiento por triples de apariciones

**Proposición 3.** Para \(P\le Y\le P^2\),
\[
 B(P,Y)\ll (PY/L)^{4/5}. \tag{12}
\]
La ganancia respecto de (3) es en el exponente de \(P\) cuando \(Y=P^b\) y \(b<3/2\) es fijo. En el punto \(b=3/2\), (3) conserva la mejor potencia del logaritmo.

**Prueba.** En cada lista de apariciones de \(q\) cortamos en los huecos mayores que \(H\), con \(2\le H\le P\). Contamos por separado las dos primeras posiciones de cada tramo. En total cuestan \(O(PY/(HL))\). Las restantes corresponden a triples consecutivos \(p,p+g,p+g+h\), con \(g,h\) pares entre 2 y \(H\). El punto \(x=p+g\) es raíz común módulo \(q\) de
\[
 f_g(X)=\prod_{i=1}^{g}(X-i)-1,\qquad
 b_h(X)=\prod_{i=0}^{h-1}(X+i)-1.
\]
Estos dos polinomios no tienen raíz común compleja. En efecto, para una raíz común con \(t=\Re x\), ambos productos antes de restar uno tienen módulo uno. Si \(t\le0\) el primero tiene módulo al menos 2, y si \(t\ge1\) lo mismo ocurre con el segundo. Para \(0<t<1\) se requiere
\[
 (1-t)(2-t)\le1,\qquad t(1+t)\le1.
\]
Por ello \(1/3<t<2/3\). Si alguna longitud es al menos 4, los cuatro primeros factores correspondientes tienen producto de módulos mayor que \((1/3)(4/3)(7/3)(10/3)>1\), y los demás son mayores que uno. Si \(g=h=2\), al restar las ecuaciones se obtiene \(x=1/2\), que no es raíz.

Sea \(R\) el determinante de Sylvester de ambos polinomios, distinto de cero por coprimalidad. Cada una de sus \(g+h\) filas contiene coeficientes de uno de los dos polinomios desplazados por una potencia de \(X\), de tamaño a lo sumo \((H+1)!+1\). La expansión del determinante da \(\log|R|\ll H^2\log(2H)\).

Para \(g,h,q\) fijos, los distintos triples dan \(d_q\) puntos \(x\) distintos módulo \(q\), porque \(0<x<q\). Los vectores de evaluación en esos puntos son independientes por Vandermonde y anulan las filas de la matriz de Sylvester. Luego su rango módulo \(q\) es a lo sumo \(g+h-d_q\). Se deduce \(q^{d_q}\mid R\). En detalle, se eligen filas independientes módulo \(q\) que generen las demás y se restan combinaciones enteras de ellas a las restantes. Quedan al menos \(d_q\) filas con todas las entradas divisibles por \(q\).

Así, para cada patrón \((g,h)\),
\[
 \sum_{Y<q\le2Y} d_q\le\frac{\log|R|}{\log P}\ll H^2.
\]
Hay a lo sumo \(H^2\) patrones. Sumando y tomando \(H=\lceil(PY/L)^{1/5}\rceil\) resulta (12). \(\square\)

**Consecuencia condicionada.** Si \(\Delta E(P)\gg P^{1/500}\) en una sucesión no acotada, bastan en ella los divisores
\[
 q\le p^{2399/1600}=p^{1{,}499375}
\]
para obtener el exponente \(0{,}001\) en el recuento restringido. En efecto, al sumar (12) con peso \((2P/q)^4\) por bloques a partir de \(P^b\) hasta \(P^2\) obtenemos
\[
 \sum_{P<p\le2P}\sum_{\substack{q\mid V_p\\q>p^b}}(p/q)^4
 \ll P^{(24-16b)/5}L^{-4/5}+O(P^{-2}/L).
\]
Más allá de \(P^2\) se usó la cota trivial de \(O(P^2/L)\) incidencias en total. Para \(b=2399/1600\), el exponente es \(1/500\) y el logaritmo hace al resto \(o(P^{1/500})\). El resto de la prueba es la comparación de pesos de (11). Esta aplicación pide una cota cuantitativa en una sucesión, más precisa que una afirmación solo sobre el exponente superior en el caso de igualdad.

## 5. Por qué disponer de muchos factores distintos puede ser insuficiente

La siguiente construcción comprueba qué se pierde al relajar la igualdad exacta del factorial. No es un contraejemplo para los cocientes de Wilson auténticos.

**Proposición 4.** Para cualquier sucesión de enteros \(1\le K_p=o(p)\) y todo primo suficientemente grande \(p\), existe un entero \(N_p>W_p\) tal que

- \(pN_p\equiv1\pmod{(p-1)!}\) y \(\log N_p=\log W_p+O((K_p+1)\log p)\).
- Al menos \(K_p\) primos distintos de \((p^{3/2},2p^{3/2}]\) dividen a \(N_p\) con exponente exactamente uno. En particular \(N_p\) no es potencia perfecta.
- Todos los divisores primos de \(N_p\) superan \(p^{3/2}\).

**Prueba.** Ponemos \(A=(p-1)!\), \(Z=p^{3/2}\) y consideramos \(N=W_p+tA\). Los primos menores que \(p\) quedan excluidos automáticamente. Por [3] podemos escoger \(K_p\) primos distintos \(r_i\) en \((Z,2Z]\). Exigimos \(W_p+tA\equiv r_i\pmod{r_i^2}\). Como \(A\) es invertible módulo \(r_i^2\), el teorema chino del resto fija una clase \(t_0\) módulo \(R=\prod_i r_i^2\), con \(0\le t_0<R\).

Tomemos \(t=t_0+jR\), \(1\le j\le T=\lceil Z\rceil\). Cada primo \(p\le q\le Z\) impide una sola clase de \(j\) módulo \(q\), porque \(RA\) es invertible módulo \(q\). El número de candidatos eliminados es a lo sumo
\[
 T\sum_{p\le q\le Z}\frac1q+\pi(Z)
 =(\log(3/2)+o(1))T<T .
\]
La última igualdad se obtiene por sumación parcial de [3] entre \(p\) y \(p^{3/2}\). Elegimos un superviviente. Como \(t\le(T+1)R\), \(A/W_p<p\) y \(R\le(2Z)^{2K_p}\), se obtiene la cota logarítmica anunciada. \(\square\)

Por ejemplo se puede imponer \(K_p=\lfloor\sqrt p\rfloor\) y conservar \(\log N_p/\log W_p\to1\). La diferencia decisiva está en el multiplicador del factorial.
\[
 pN_p-1=(1+pt)(p-1)!,\qquad pW_p-1=(p-1)! .
\]
Además, el multiplicador elegido depende de la fila. El ejemplo deja abierta la posibilidad de explotar la igualdad con multiplicador uno o las relaciones simultáneas entre filas. Descarta deducir el resultado solo de las congruencias indicadas, la escala logarítmica, la ausencia de potencias perfectas y una abundancia sublineal de factores distintos.

## 6. Comprobaciones finitas

### 6.1. Barrido ampliado

Se recorrieron los primos \(2<p<2^{19}=524\,288\) y \(p<q\le p^{3/2}\). Se hallaron **17 634 parejas para 14 504 valores de \(p\)**. Los primeros 9 267 pares, al restringir a \(p<2^{18}\), coinciden con el barrido anterior. El mayor producto de la lista nueva es \(196\,053\,139\,961\,713\). Todos se han comprobado con el factorial original módulo \(pq\). La tabla cuenta filas distintas, salvo la columna de parejas.

| \(P\) | Primos en \((P,2P]\) | Parejas | \(q\le p^{3/2}\) | \(q\le p^{5/4}\) | \(q\le p^{11/10}\) |
|---:|---:|---:|---:|---:|---:|
| 4 096 | 464 | 196 | 154 | 100 | 49 |
| 8 192 | 872 | 377 | 304 | 173 | 84 |
| 16 384 | 1 612 | 655 | 524 | 315 | 151 |
| 32 768 | 3 030 | 1 219 | 991 | 588 | 281 |
| 65 536 | 5 709 | 2 277 | 1 900 | 1 125 | 460 |
| 131 072 | 10 749 | 4 322 | 3 578 | 2 163 | 972 |
| 262 144 | 20 390 | 8 367 | 6 880 | 4 023 | 1 829 |

En **cada** ventana real \(4096\le P\le262\,144\) se han certificado las siguientes proporciones mínimas de filas con al menos un divisor en la banda indicada.

| Corte superior | Fracción mínima de los registros | Porcentaje por defecto |
|---|---:|---:|
| \(p^{3/2}\) | \(389/1234\) | 31,52 % |
| \(p^{2399/1600}\) | \(777/2468\) | 31,48 % |
| \(p^{5/4}\) | \(216/1169\) | 18,47 % |
| \(p^{11/10}\) | \(16/203\) | 7,88 % |

Para al menos dos divisores distintos hasta \(p^{3/2}\), la proporción certificada es \(363/6586\), superior al 5,51 %. Los cortes se deciden con potencias enteras. Las ventanas se comprobaron por dos métodos, sumas acumuladas para cada \(t=\lfloor2P\rfloor\) y cambios en \(P=p/2,p\).

### 6.2. Sumas ponderadas con y sin repeticiones entre filas

Se añadieron 16 194 parejas verificadas de archivos previos del proyecto con \(2^{19}<p<2^{22}\). Esa lista adicional es parcial. El conjunto de 33 828 parejas contiene 32 977 primos \(q\) distintos. En ambas listas se han vuelto a verificar la primalidad, \(p<q\), \(q^2\le p^3\) y \(pq\mid(p-1)!+1\) para cada pareja. Por positividad, cualquier omisión conserva la validez de las cotas inferiores.

Para todo \(P\) real con \(4096\le P\le2\,097\,152\) obtenemos
\[
 \boxed{
 \Delta E(P)\ge 0{,}142408\,\frac P{\log^2 P},\qquad
 U_3(P)\ge 0{,}071620\,\frac P{\log^2 P},\qquad
 U_4(P)\ge 0{,}038741\,\frac P{\log^2 P}.}
 \tag{13}
\]

Para \(\Delta E\), con \(Q_p\) el conjunto certificado en la fila, se redondeó hacia abajo a múltiplos de \(10^{-12}\) la cantidad
\[
 p^4\left(1-\frac{\prod_{q\in Q_p}(q^4-1)}{\prod_{q\in Q_p}q^4}\right).
\]
En cada tramo de contenido constante se usa el extremo derecho como cota superior para \(P\) en el denominador y \(\log P\ge0{,}693j\) para \(2^j\le P<2^{j+1}\). La desigualdad \(\log2>0{,}693\) se comprueba, por ejemplo, con los tres primeros términos de \(2\sum_{n\ge0}3^{-(2n+1)}/(2n+1)\). Un segundo cálculo reprodujo la cota por sumas parciales en cada celda de longitud \(1/2\).

Para \(U_k\) se formó la unión de los intervalos \([p/2,p)\) de todas las apariciones de cada \(q\), redondeando \(q^{-k}\) hacia abajo en unidades de \(10^{-40}\). En cada tramo de conjunto activo constante se usa el extremo izquierdo, porque \(P^{k-1}(\log P)^2\) es creciente. Se incluyen las potencias de dos y los extremos del intervalo entre los puntos de evaluación.

**Alcance de la comprobación.** El buscador vectorizado calcula factoriales pares con dos factores por paso y reducción por operaciones fusionadas. Se recorrieron 20 306 368 primos impares hasta \(379\,625\,062\). Las cotas certificadas utilizan exclusivamente la validación entera de cada pareja. El verificador independiente usa divisiones para comprobar la primalidad y productos intermedios de 128 bits para recalcular \((p-1)!\) módulo \(pq\). Se ha repetido todo el proceso de verificación y se han comparado las tablas y los registros.

### 6.3. Alcance de Lean

El archivo `Escape1073.lean` compiló con Lean y Mathlib 4.24.0. Las cuatro demostraciones comprobadas son `hueco` para (4), `peso` y `suma_pesos` para la comparación de (11), y `bonferroni` para la aproximación de los déficits. El registro `lean.log` lista los axiomas estándar. Las pruebas asintóticas de esta nota se presentan por escrito. Lean no certifica el barrido ni la existencia de una sucesión infinita de aciertos.

## 7. Siguiente paso

La cuestión inmediata es demostrar (10) para los productos exactos \(M(P)\), o bien demostrar que \(\Delta E(P)(\log P)^{4/3}\) no está acotada. Son condiciones suficientes distintas para obtener infinitud. Para conseguir el exponente \(0{,}001\), el objetivo cuantitativo de esta vía es (11) con \(e(E)\ge1/500\). Extender cualquiera de las cotas (13) a escalas arbitrariamente grandes sería mucho más fuerte de lo necesario. Ninguna de esas extensiones se deduce del cálculo.

## Referencias

1. [Erdős Problem a Day, informe del #1073](https://erdosproblemaday.com/report/1073). Definición y antecedentes.
2. [TME-EMT-Wiki, capítulo 12, sección 12.1](https://archimede.pages.math.cnrs.fr/tme-emt-wiki/_downloads/7c45357d156132d1bf94ff51ee6d5c75/tme-emt-wiki.pdf#page=67). Desigualdad de Brun–Titchmarsh en la forma de Montgomery y Vaughan, teorema 2 de 1973.
3. [NIST, Digital Library of Mathematical Functions, §27.12](https://dlmf.nist.gov/27.12). Teorema de los números primos.
4. Material del proyecto utilizado para contrastar y ampliar los datos, `FILAS_1073.md` y el fichero `pares.tsv` de `LEAN_850_1073_fuentes.zip`. Las dos listas necesarias para reproducir las cotas están en el paquete adjunto.

