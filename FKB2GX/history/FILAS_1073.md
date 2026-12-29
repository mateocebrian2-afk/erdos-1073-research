# Erdős 1073 · Filas de Wilson con divisores de tamaño controlado

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, el texto y las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad ni una solución completa.

## 1. Qué se ha conseguido

Sea \(A(x)\) el número de enteros compuestos \(m<x\) que dividen algún \(n!+1\). La pregunta del #1073 es si \(A(x)\le x^{o(1)}\). Se busca un exponente superior positivo, por pequeño que sea. Para cada primo impar \(p\) ponemos

\[
 F_p=(p-1)!+1,\qquad W_p=F_p/p.
\]

Por Wilson \(W_p\) es entero. Todos sus divisores primos son al menos \(p\). Para \(q>p\) primo se cumple

\[
 q\mid W_p\quad\Longleftrightarrow\quad(q-p)!\equiv1\pmod q.
\]

El objetivo elegido es conseguir suficientes parejas con \(q\) a lo sumo una potencia fija de \(p\).

| Avance | Alcance |
|---|---|
| Dos criterios para conseguir exponente 0,001 | Implicaciones formales comprobadas en Lean. Las hipótesis de abundancia siguen abiertas |
| Cálculo de la contribución de todos los divisores que conservan el factor \(p\) | Identidad de exponentes demostrada en el apartado 3 |
| Exclusión de cuadrados y cubos para \(W_p,\ p\ge5\) | Pruebas aritméticas en el apartado 4 |
| A lo sumo \(O_\varepsilon(P^{1/2+\varepsilon})\) potencias perfectas en \(P<p\le2P\) | Deducción de estimaciones de Yu y Siegel–Walfisz en el apartado 5 |
| Al menos un 31,52 % de las filas de cada ventana con \(p<q\le p^{3/2}\) | Verificación para cada \(Y\) real entre 4 096 y 131 072, con \(Y<p\le2Y\) |

En particular, las potencias de un único primo explican pocas de las filas con \(W_p\) compuesto. Quedan dos dificultades. No se ha acotado suficientemente el número de \(W_p\) primos, y un cociente con dos primos distintos todavía puede tener ambos muy por encima de \(p^b\) para cualquier \(b\) fijo.

## 2. Dos criterios comprobados en Lean

### 2.1. Contar todas las parejas aunque se repita la fila

Sea \(T(N)\) la cantidad de parejas de primos \(2<p<q\), \(p\le N\), con \(q^2\le p^3\) y \(q\mid W_p\). Puesto que el producto \(pq\) recupera la pareja por factorización única y \((pq)^2\le N^5\), se tiene

\[
 T(N)\le A(X_N),\qquad X_N=\lfloor\sqrt{N^5}\rfloor+1.
\]

Así, en cualquier escala con \(T(N)^{400}\ge N\),

\[
 X_N\le 1+A(X_N)^{1000}.
 \tag{1}
\]

La verificación formal permite cualquier subconjunto certificado de parejas. También admite seleccionar una sola pareja por cada primo \(p\). El exponente 400 se obtiene de \(1000/(1+3/2)\).

### 2.2. Una sola fila puede bastar

Sea \(n\) cualquier natural. Si hay \(r\ge2\) primos distintos \(\le Y\) que dividen a \(n!+1\), cada elección de dos de ellos da un compuesto distinto **estrictamente menor** que \(Y^2\). Por tanto

\[
 A(Y^2)\ge\binom r2\ge r^2/4.
\]

Si \(r^{1000}\ge Y\), se obtiene \(Y^2\le(4A(Y^2))^{1000}\). Esto sirve también cuando \(n+1\) es compuesto. En una fila de Wilson se pueden usar los productos \(q_1q_2\) quitando por completo el factor \(p\).

En ambos casos, que la condición correspondiente se cumpla en escalas arbitrariamente grandes implica

\[
 \alpha=\limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x}\ge0{,}001.
\]

Los lemas `potencia_banda` y `potencia_concentracion` de `Filas1073.lean` verifican las desigualdades con constantes. `banda_001` y `concentracion_001` verifican las implicaciones hacia la negación de la conjetura. Las hipótesis `abundancia_banda 400` y `concentracion 1000` se ven en sus firmas. El registro `lean.log` muestra los axiomas estándar. La prueba formal no incorpora los datos finitos ni supone una distribución aleatoria.

## 3. Qué se gana al permitir todos los divisores de una fila

En esta sección permitimos \(q=p\) cuando \(p\mid W_p\). Esto incluye el compuesto \(p^2\). Para una función de recuento \(G\), sea \(e(G)=\limsup_{x\to\infty}\log(1+G(x))/\log x\). Definimos

\[
\begin{aligned}
 H(x)&=\#\{pd<x:\ p\text{ primo impar},\ d>1,\ d\mid W_p\},\\
 C(x)&=\#\{(p,q):\ p\text{ primo impar},\ q\text{ primo},\ q\mid W_p,\ pq<x\},\\
 r_p(Y)&=\#\{q\le Y:\ q\text{ primo},\ q\mid W_p\},\qquad M(Y)=\max_p r_p(Y).
\end{aligned}
\]

El menor primo de cada producto de \(H\) identifica a \(p\). La fila puede contener más factores que los que caben juntos bajo el corte \(x\).

**Teorema 1.** Con \(\tau=e(C)\) y \(\mu=e(M)\),

\[
 \boxed{e(H)=\max(\tau,\mu),\qquad \tau\le e(H)\le2\tau.}
 \tag{2}
\]

**Prueba.** Está claro que \(H\ge C\). Si \(0<\lambda<\mu\), para \(Y\) arbitrariamente grande alguna fila tiene al menos \(Y^\lambda\) primos hasta \(Y\). Para cada \(j\ge1\) fijo, elegimos \(j\) de ellos y multiplicamos por \(p\). Hay \(\gg_jY^{j\lambda}\) productos distintos inferiores a \(Y^{j+1}+1\). Esto da \(e(H)\ge j\lambda/(j+1)\). Haciendo crecer \(j\) se obtiene \(e(H)\ge\mu\).

Sea \(s>\max(\tau,\mu)\) y elijamos \(\mu<s'<s\). En toda fila,

\[
 L_p=\sum_{q\mid W_p}q^{-s}\le\sum_{j\ge0}2^{-js}M(2^{j+1})\ll_s1,
\]

donde las sumas sobre \(q\) solo incluyen primos. Como \(-\log(1-q^{-s})\ll_s q^{-s}\), resulta

\[
 \sum_{\substack{d\mid W_p\\d>1}}d^{-s}
 \le \prod_{q\mid W_p}(1-q^{-s})^{-1}-1\ll_s L_p.
\]

La última desigualdad usa la acotación uniforme de \(L_p\). Multiplicando por \(p^{-s}\) y sumando obtenemos una cota por una constante veces \(\sum_{p,q\mid W_p}(pq)^{-s}\), con \(p\) como índice primo de la fila. Esta serie converge porque \(s>\tau\), agrupando los productos en intervalos diádicos. Por tanto \(H(x)\ll_s x^s\). Finalmente \(M(Y)\le C(Y^2+1)\) da \(\mu\le2\tau\).

### 3.1. Identidad exacta en función del corte \(q\le p^b\)

Para \(P\) potencia de dos, \(b\ge1\) fijo, ponemos
\[
 T_b(P)=\sum_{P<p\le2P}r_p(p^b),\qquad M_b(P)=\max_{P<p\le2P}r_p(p^b).
\]
Los exponentes superiores en \(P\) diádico se denotan por \(t(b),m(b)\), respectivamente. Entonces
\[
 \boxed{\quad e(H)=
 \max\left(\sup_{b\ge1}\frac{t(b)}{1+b},
            \sup_{b\ge1}\frac{m(b)}b\right).\quad}
 \tag{3}
\]

En efecto, \(T_b(P)\le C((2P)^{1+b}+1)\) y \(M_b(P)\le M((2P)^b)\), dando una dirección. Para la otra, cada \(W_p<p^p\) tiene a lo sumo \(p\) factores primos distintos. Si \(q>p^B\), la parte que contribuye a \(C(x)\) procede de \(p<x^{1/(1+B)}\) y tiene tamaño \(O(x^{2/(1+B)})\). La que contribuye al máximo \(M(Y)\) tiene tamaño \(O(Y^{1/B})\).

En el resto, particionamos \([1,B]\) en intervalos \([a,b]\) de longitud a lo sumo \(\delta>0\). Si \(a\le\log q/\log p\le b\), para \(C(x)\) basta sumar \(T_b(P)\) sobre \(P\le x^{1/(1+a)}\). Para \(M(Y)\) basta el máximo de \(M_b(P)\) sobre \(P\le Y^{1/a}\), y sumar los máximos sobre los intervalos. Los exponentes de estas contribuciones son a lo sumo \(t(b)/(1+a)\) y \(m(b)/a\). Dado que \(t(b)\le2\) y \(m(b)\le1\), el error al cambiar \(a\) por \(b\) es \(O(\delta)\) uniforme. Dejamos tender \(\delta\) a cero y \(B\) a infinito. Se obtienen ambas igualdades de exponentes y (3).

**Consecuencia cuantitativa.** Para decidir si \(e(H)\ge0{,}001\) basta en (3) restringir el primer supremo a \(1\le b\le2000\) y el segundo a \(1\le b\le1001\). Los demás términos no superan \(2/2001\) y \(1/1001\), ambos estrictamente menores que \(0{,}001\). Esto acota las bandas que hay que estudiar en la familia \(H\). El problema completo puede tener contribuciones fuera de \(H\).

En la banda \(b=3/2\) bastaría \(t(3/2)\ge1/400\) o \(m(3/2)\ge3/2000\). Las condiciones asintóticas con exponente en el límite admiten pérdidas subpolinómicas. Las condiciones enteras del apartado 2 son suficientes y algo más exigentes en la frontera.

### 3.2. Relación con la totiente

Para \(s>0\) sea \(D_s(W_p)=1-\prod_{q\mid W_p}(1-q^{-s})\). Para \(s=1\) se obtiene \(1-\varphi(W_p)/W_p\). Si \(s>\mu\), la misma suma diádica que en (2), empezando en \(q\ge p\), da \(L_p\to0\) y por tanto \(D_s(W_p)\to0\). Si \(0<s<\mu\), alguna sucesión de filas cumple \(r_p(Y)\ge Y^{s+\delta}\) para algún \(\delta>0\), de donde \(D_s(W_p)\ge1-\exp(-Y^\delta)\). Cada fila fija tiene finitos factores y \(p\) tiende a infinito en esa sucesión.

En particular, para \(s>0\),
\[
 \limsup_{p\to\infty}D_s(W_p)>0\quad\Longrightarrow\quad e(H)\ge s.
\]
En la otra dirección, cuando \(s>\mu\) la serie \(\sum_p p^{-s}D_s(W_p)\) tiene el mismo comportamiento de convergencia que \(\sum_p p^{-s}L_p\), ya que \(1-e^{-L_p}\le D_s(W_p)\le L_p\). Así queda separado el efecto de una fila excepcional del de la suma de muchas filas.

## 4. El cociente de Wilson no puede ser cuadrado ni cubo

**Teorema 2.** Para todo primo \(p\ge5\), \(W_p\) no es un cuadrado ni un cubo entero.

### 4.1. Cuadrados

Para \(p=5\), \(W_5=5\). Sea \(p\ge7\) y supóngase \(W_p=a^2\). Como \(pa^2\equiv1\pmod8\), tenemos \(p\equiv1\pmod8\). Para cada primo impar \(\ell<p\) la identidad \(pa^2=(p-1)!+1\) hace a \(p\) un cuadrado módulo \(\ell\). La reciprocidad cuadrática da \((\ell/p)=(p/\ell)=1\), y también \((2/p)=1\). Por factorización, todos los enteros entre 1 y \(p-1\) serían cuadrados módulo \(p\). Esto es imposible.

### 4.2. Cubos

Para \(p\ge7\), si \(W_p=a^3\), entonces \(pa^3\equiv1\pmod9\), de donde \(p\equiv\pm1\pmod9\). Además \(p\) es cubo módulo cada primo racional \(\ell<p\), pues \(p\equiv(a^{-1})^3\pmod\ell\).

Usamos los enteros de Eisenstein \(\mathcal O=\mathbb Z[\omega]\), \(\omega=e^{2\pi i/3}\), de norma \(\operatorname{Nm}(\alpha)=|\alpha|^2\). Sea
\[
 \chi(\alpha)=\left(\frac{\alpha}{p}\right)_3
\]
el símbolo cúbico sobre \((\mathcal O/p\mathcal O)^\times\), multiplicativo en los factores primos del denominador. Recordamos los dos casos de [2].

- Para \(p\equiv2\pmod3\) el cociente es \(\mathbb F_{p^2}\). El carácter de orden 3 es no trivial y su restricción a \(\mathbb F_p^\times\) es trivial.
- Para \(p\equiv1\pmod3\) el cociente es el producto de dos copias de \(\mathbb F_p\). Los caracteres de los dos primos conjugados se cancelan sobre los enteros racionales. El producto es no trivial porque las dos coordenadas se pueden elegir por separado.

Así existe una unidad residual \(\beta\) con \(\chi(\beta)\ne1\). Afirmamos que \(\chi(\alpha)=1\) para todo \(\alpha\) con \(0<\operatorname{Nm}(\alpha)<p\).

Primero, \(\omega\) es cubo en cada cuerpo residual, pues \(9\mid p-1\) en el caso descompuesto y \(9\mid p^2-1\) en el inerte. Por tanto \(\chi\) es trivial sobre las seis unidades. También \(\chi(1-\omega)=1\), porque \((1-\omega)^2=-3\omega\) y un valor de orden divisor de tres cuyo cuadrado es 1 vale 1. Para cualquier otro primo de Eisenstein que divida \(\alpha\), tomamos un asociado primario \(\lambda\). El primo racional \(\ell\) que hay debajo cumple \(\ell\le\operatorname{Nm}(\lambda)<p\). Así \(p\) es cubo módulo \(\lambda\). Elegimos el signo de \(p\) que lo hace primario. Por reciprocidad cúbica [2, teorema 7.11],

\[
 \left(\frac{\lambda}{p}\right)_3
 =\left(\frac{\pm p}{\lambda}\right)_3=1.
\]
El cambio de signo no importa, pues \(-1\) es cubo. La factorización en \(\mathcal O\) demuestra la afirmación.

Para concluir, tomamos el retículo
\[
 \mathcal L=\{\alpha\in\mathcal O:\alpha\bmod p\mathcal O\in\mathbb F_p\beta\}.
\]
Tiene índice \(p\) en \(\mathcal O\) y área fundamental \(p\sqrt3/2\). Un vector no nulo \(\alpha\) de longitud mínima es primitivo en el retículo y completa una base. Restando al segundo vector un múltiplo entero de \(\alpha\), su proyección sobre \(\alpha\) tiene longitud a lo sumo \(|\alpha|/2\). Su longitud total es al menos \(|\alpha|\) por minimalidad. El área es por ello al menos \(\sqrt3|\alpha|^2/2\). Se sigue que \(\operatorname{Nm}(\alpha)\le p\).

Un elemento no nulo de \(p\mathcal O\) tiene norma al menos \(p^2\). En consecuencia \(\alpha\equiv c\beta\pmod{p\mathcal O}\) con \(c\in\mathbb F_p^\times\). Es una unidad residual y \(p\nmid\operatorname{Nm}(\alpha)\). Tenemos pues \(0<\operatorname{Nm}(\alpha)<p\), pero \(\chi(\alpha)=\chi(\beta)\ne1\). Es la contradicción buscada para los cubos.

## 5. Frecuencia de las demás potencias perfectas

**Teorema 3.** Para cada \(\varepsilon>0\),
\[
 \#\{P<p\le2P:\ p\text{ primo},\ W_p=A^k,\ A\ge2,\ k\ge2\}
 \ll_\varepsilon P^{1/2+\varepsilon}.
 \tag{4}
\]
Aquí \(A,k\) son enteros. Esta cota es incondicional, con constantes no efectivas por el uso de Siegel–Walfisz.

**Paso 1. El exponente es pequeño.** Basta considerar un exponente primo \(k\). Si \(W_p=A^k\), se tiene \(A\ge p\) porque sus factores primos son al menos \(p\). También \(k\le p\) y \(\log A\le p\log p/k\). Para \(P\) grande,

\[
 P/2<v_2((p-1)!)=v_2(pA^k-1).
\]

En la primera cota de Yu [3, pp. 241–242] usamos las dos bases impares \(p,A\), exponentes \(1,k\), cuerpo racional y primo local 2. La expresión es no nula y las alturas pueden tomarse como \(\log p,\log A\). Con \(L=\log P\),

\[
 P\ll(\log p)(\log A)\log(20\log A)\log(\max(3,k))
 \ll PL^4/k.
\]
Luego \(k\ll L^4\). La prueba del apartado 4 permite además restringirse a \(k\ge5\).

**Paso 2. Una criba para cada \(k\).** Basta tomar \(0<\varepsilon<1/2\). Sean \(z=P^{1/2+\varepsilon/2}\), \(y=P^{\varepsilon/2}\) y \(S_k\) el conjunto de primos de la ventana con \(W_p\) potencia \(k\)-ésima. Para cada primo \(\ell\le z<P\), el elemento \(p\) está en el subgrupo de potencias \(k\)-ésimas de \(\mathbb F_\ell^\times\). Por tanto \(S_k\) ocupa a lo sumo

\[
 \nu_\ell=\frac{\ell-1}{\gcd(k,\ell-1)}
\]

clases módulo \(\ell\). Pongamos \(s=|S_k|\). Si \(s>0\), por Cauchy hay al menos \(s^2/\nu_\ell-s\) parejas ordenadas de elementos distintos de \(S_k\) congruentes módulo \(\ell\). Para cada pareja de primos distintos de la ventana, la suma de \(\log\ell\) sobre los primos que dividen su diferencia es a lo sumo \(\log P\). En consecuencia,

\[
 s\left(\sum_{\ell\le z}\frac{\log\ell}{\nu_\ell}-\log P\right)
 \le \sum_{\ell\le z}\log\ell-\log P.
 \tag{5}
\]

La suma de la izquierda dentro del paréntesis, antes de restar \(\log P\), es al menos
\[
 \sum_{\ell\le z}\frac{\log\ell}{\ell-1}
 +(k-1)\sum_{\substack{y<\ell\le z\\\ell\equiv1\bmod k}}
             \frac{\log\ell}{\ell-1}.
\]
La primera suma es \(\log z+o(L)\) por el teorema de los números primos. En la segunda aplicamos Siegel–Walfisz [4] y sumación parcial. Uniformemente para \(y\le u\le z\), se tiene \(k\le(\log u)^5\) para \(P\) suficientemente grande en función de \(\varepsilon\), por el paso 1. El error exponencial en \(\sqrt{\log u}\) absorbe el factor \(k-1\) y las potencias de logaritmos de la sumación parcial. La contribución es
\[
 \frac{k-1}{\varphi(k)}\log(z/y)+o_\varepsilon(L)=\log(z/y)+o_\varepsilon(L).
\]
La suma completa es al menos \((1+\varepsilon/2+o_\varepsilon(1))L\). El lado derecho de (5) es \(O(z)\), por lo que \(s\ll_\varepsilon z/L\). Sumando los \(O(L^4)\) exponentes posibles resulta (4).

**Consecuencias.** Fuera de esas excepciones, si \(W_p\) es compuesto tiene al menos dos primos distintos. Si además \(p\nmid W_p\), ambos son mayores que \(p\), y el menor es estrictamente inferior a \(\sqrt{W_p}\). Cuando \(p\mid W_p\), el cuadrado \(p^2\) es ya admisible. Si \(W_p\) fuera potencia de un único primo con exponente mayor que 1, por el teorema 2 ese exponente sería al menos 5.

Por ejemplo, sea \(C_*(U)\) el número de primos \(5\le p\le U\) con \(W_p\) compuesto. Para un entero \(U\) grande y \(x>(U-1)!+1\), (4) da
\[
 A(x)\ \ge\ \pi(U)-2+2C_*(U)-O_\varepsilon(U^{1/2+\varepsilon}).
 \tag{6}
\]
En efecto, cada fila aporta al menos un producto y las filas con dos primos distintos \(q,r\mid W_p\) aportan al menos \(pq,pr,pqr\). Estos productos conservan como menor primo a \(p\), incluso si \(q=p\). Las excepciones se suman en bloques diádicos. El corte en (6) es factorial. El resultado no da una potencia positiva de \(x\).

## 6. Qué se puede deducir para el problema completo

La familia \(H\) es una parte del problema. Para cubrir también los testigos \(n\) con \(n+1\) compuesto, llamamos admisible a un semiprimo \(rs\), con primos \(r\le s\), cuando \(rs\mid n!+1\) para algún \(n\). Se permiten cuadrados. Denotamos por \(B(x)\) el número de esos semiprimos inferiores a \(x\).

**Reducción a semiprimos.** Recordamos la identidad anterior del proyecto \(e(B)=\alpha\). Para que el argumento sea autónomo, sea \(u>e(B)\), de modo que la serie de pesos \(\sum_{rs\text{ admisible},\,r\le s}(rs)^{-u}\) converge. La serie de los enteros producidos por productos arbitrarios de tales semiprimos queda acotada por el producto convergente de \((1-(rs)^{-u})^{-1}\). Esto cubre todos los compuestos admisibles con un número par de factores primos, contados con multiplicidad.

Para los de longitud impar se separan tres factores. Cada una de sus tres parejas es admisible. Sea \(K_{rs}=(rs)^{-u/2}\) si \(rs\) es admisible y 0 en otro caso, contando las dos orientaciones. La suma de \(K_{rs}^2\) es finita. Por Cauchy, en cualquier truncación finita,
\[
 \sum_{r,s,t}K_{rs}K_{st}K_{tr}
 \le\left(\sum_{r,s}K_{rs}^2\right)^{3/2}.
\]
En efecto, la suma en \(t\) está acotada por el producto de las normas de las filas \(r,s\), y se vuelve a aplicar Cauchy. Cada triple aporta \((rst)^{-u}\). El resto se cubre por el producto anterior. Por convergencia monótona, la serie para todos los compuestos admisibles converge. Esto da \(\alpha\le u\), y la otra dirección es inmediata.

**Una prueba de frecuencia que evita contar dos veces el mismo semiprimo.** Asignamos a cada semiprimo admisible el menor \(n\) para el que divide \(n!+1\). Para \(P\) diádico y \(b>1\) fijo sean

- \(Z_b(P)\) el número de \(n\in(P,2P]\) que son primer testigo de algún semiprimo admisible con ambos factores \(\le n^b\).
- \(J_b(P)\) el máximo, entre esos índices del intervalo completo \((P,2P]\) sin exigir que sean primeros testigos, del número de primos distintos \(q\le n^b\) divisores de \(n!+1\).

Sean \(z_b,j_b\) sus exponentes superiores. Entonces
\[
 \boxed{
 \max\left(\frac{z_b}{2b},\frac{j_b}{b}\right)\le\alpha
 \le\max\left(\frac{3}{1+b},\frac{z_b+2j_b}{2}\right).}
 \tag{7}
\]

La desigualdad inferior usa un producto por primer testigo o los productos entre dos primos de la fila máxima. Para la superior, si \(rs<x\) y su primer testigo cumple \(s>n^b\), entonces \(r>n\) da \(n<x^{1/(1+b)}\). Un factorial más uno tiene \(O(n)\) primos distintos porque todos superan a \(n\) y \(\log(n!+1)=O(n\log n)\). Así hay \(O(n^2)\) semiprimos por fila, incluidos cuadrados, y \(O(x^{3/(1+b)})\) en esta parte. Los testigos \(n=0,1\) no dan compuestos.

En el resto \(n<\sqrt{x}\). Cada bloque admite a lo sumo \(Z_b(P)J_b(P)(J_b(P)+1)/2\) semiprimos nuevos. Se suma sobre \(O(\log x)\) bloques y se usa \(e(B)=\alpha\).

Por tanto, el #1073 queda refutado si y solo si para algún \(b>1\) fijo **uno de los dos exponentes \(z_b,j_b\) es positivo**. En particular, si \(\alpha\ge0{,}001\), tomando \(b=3000\) en (7) se obtiene necesariamente \(z_{3000}+2j_{3000}\ge0{,}002\). Esta última condición es necesaria. No se afirma que por sí sola sea suficiente para lograr 0,001.

## 7. Comprobaciones finitas con el corte \(q^2\le p^3\)

El barrido abarcó \(2<p<2^{18}=262\,144\) y primos \(p<q\le p^{3/2}\). La lista `filas.tsv` contiene 9 267 parejas en 7 624 filas. Cada pareja se comprobó directamente volviendo a calcular \((p-1)!\pmod{pq}\) con enteros. El mayor producto \(pq\) es 33 722 589 309 593.

| Valores \(q\) en la fila | Filas ocupadas |
|---:|---:|
| 1 | 6 206 |
| 2 | 1 223 |
| 3 | 168 |
| 4 | 24 |
| 5 | 3 |

Hay 1 901 parejas adicionales \(q_1q_2\) dentro de las filas. En estos datos todas ellas son distintas y ninguna coincide con un producto \(pq\) de la lista. Son **11 168 compuestos distintos en esta muestra**. La ausencia de coincidencias entre filas para \(q_1q_2\) se comprueba por sus valores, sin extrapolarla. No se suman estos recuentos a los de barridos anteriores.

| \(Y\) | Primos en \((Y,2Y]\) | Parejas \(pq\) | Filas con algún \(q\) | Filas con dos o más |
|---:|---:|---:|---:|---:|
| 4 096 | 464 | 196 | 154 | 33 |
| 8 192 | 872 | 377 | 304 | 63 |
| 16 384 | 1 612 | 655 | 524 | 114 |
| 32 768 | 3 030 | 1 219 | 991 | 194 |
| 65 536 | 5 709 | 2 277 | 1 900 | 329 |
| 131 072 | 10 749 | 4 322 | 3 578 | 646 |

### 7.1. Cada ventana real

En **cada** \(4\,096\le Y\le131\,072\), la fracción de primos \(p\in(Y,2Y]\) con los factores exigidos satisface las siguientes cotas inferiores. Se divide por el número real de primos en la ventana, sin aproximarlo con el teorema de los números primos.

| Condición | Mínimo entre los registros | Porcentaje garantizado, truncado |
|---|---:|---:|
| Algún \(p<q\le p^{3/2}\) | \(389/1234\) | 31,52 % |
| Algún \(p<q\le p^{5/4}\) | \(216/1169\) | 18,47 % |
| Algún \(p<q\le p^{11/10}\) | \(16/203\) | 7,88 % |
| Al menos dos \(p<q\le p^{3/2}\) | \(363/6586\) | 5,51 % |

El cociente entre parejas y primos, que permite repetir \(p\), es al menos \(2566/6645\). Una comprobación usa \(t=\lfloor2Y\rfloor\) y sumas acumuladas entre \(\lfloor t/2\rfloor+1\) y \(t\). Otra activa cada primo en \(Y=p/2\) y lo retira en \(Y=p\), comparando fracciones exactas en los puntos de cambio. Los mínimos coinciden.

### 7.2. Cómo reproducir y qué certifican los cálculos

`buscar.cpp` explora los primos \(q\le2^{27}\) y actualiza cada factorial par multiplicando por \(d(d-1)\) para \(d=p-1\). Procesa también índices intermedios que no proceden de primos. Usa instrucciones de multiplicación y suma fusionadas con redondeo al más próximo en doble precisión. Para un representante entero \(f\) con \(|f|<q\), sea \(T=d(d-1)<2^{36}\). El producto exacto tiene módulo \(<2^{63}\). Si \(x\) es su redondeo, el residuo \(e=fT-x\) se recupera exactamente mediante FMA, al ser un entero pequeño. La estimación redondeada al entero más próximo de \(x\) por el recíproco de \(q\) difiere de \(fT/q\) en menos de \(0{,}501\), pues las tres operaciones de redondeo relativo de precisión \(2^{-53}\) se aplican a un cociente de módulo \(<2^{36}\). Para ese entero \(a\), \(x-aq\) tiene módulo menor que \(q+2^{11}\) y es entero, por lo que la segunda FMA y la suma de \(e\) son exactas. Se conserva \(|fT-aq|<q\), y se aceptan los representantes \(-1\) y \(q-1\).

Las cotas inferiores no dependen de la exhaustividad de ese programa. `verificar.cpp` verifica directamente cada pareja mediante primalidad por divisiones y la reducción entera de todos los factores de \((p-1)!\) módulo \(pq\). Cada producto intermedio es inferior a \(2^{63}\). Los otros dos programas realizan los recuentos y los cortes racionales con aritmética entera. Se incluyen las fuentes, registros e instrucciones.

## 8. Paso pendiente

La información de las ventanas favorece estudiar el **total de parejas** antes de exigir un primo nuevo por fila. A escala \(N\) el siguiente objetivo suficiente es demostrar \(T(N)\ge N^{1/400}\) para \(N\) arbitrariamente grande. Bastaría incluso que el exponente superior de \(T\) alcanzase \(1/400\). La estimación sobre potencias perfectas elimina una forma concreta de concentración, pero no descarta que todos los factores útiles estén por encima del corte polinómico. Los datos no prueban una afirmación infinita.

## Referencias

1. [Erdős Problem a Day, informe del #1073](https://erdosproblemaday.com/report/1073). Definición y antecedentes.
2. Rasmus Frigaard Lemvig, [A tour of the Eisenstein integers](https://rasmusfl.github.io/Documents/EI.pdf#page=35), 2024, secciones 4 y 7, en particular la reciprocidad cúbica del teorema 7.11.
3. Kunrui Yu, [Linear forms in p-adic logarithms. III](https://www.numdam.org/article/CM_1994__91_3_241_0.pdf#page=3), *Compositio Mathematica* 91 (1994), 241–276, primera desigualdad de la página 242.
4. [Elements of the analytic theory of L-functions](https://jiahaiwang.github.io/L_function_1%20%281%29.pdf#page=20), página 20, forma uniforme de Siegel–Walfisz. Véase también [Siegel–Walfisz theorem](https://mathworld.wolfram.com/Siegel-WalfiszTheorem.html).
5. Proyecto, nota previa `AUDITORIA_LEAN_850_1073.md`, apartado 3. La fórmula (2) trata la unión completa de los divisores que conservan \(p\). Los módulos previos necesarios se incluyen sin cambios.

