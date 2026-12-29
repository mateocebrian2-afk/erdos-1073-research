# Erdős 1073 · El umbral de los divisores distintos y la reflexión de Wilson

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) desarrolló los argumentos, preparó el texto y ejecutó las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad ni una solución completa.

## 1. Qué se ha demostrado

Para todo primo impar \(p\) ponemos \(F_p=(p-1)!+1\) y \(W_p=F_p/p\). Por Wilson, \(W_p\) es entero. Quitando cualquier potencia de \(p\), sus divisores primos son exactamente los primos \(q>p\) que dividen a \(F_p\). Para \(P\ge3\) sea
\[
 \mathcal Q(P)=\{q\ {\rm primo}:\ \exists\,p\ {\rm primo},\
             P<p\le2P,\ p<q,\ q\mid F_p\},\qquad
 U_4(P)=\sum_{q\in\mathcal Q(P)}(P/q)^4 .
\]
Cada \(q\) figura una sola vez, aunque aparezca en varias filas. Usamos logaritmos naturales. Escribimos
\[
 H(P)=\sqrt P\log P\,U_4(P),\qquad K=\limsup_{P\to\infty}H(P).
\]

El objetivo de esta etapa es \(K>2/9\). Si en todo el bloque faltan divisores \(p<q\le p^{3/2}\), entonces
\[
 U_4(P)\le P^4\sum_{q>P^{3/2},\ q\ {\rm primo}}q^{-4}
 \sim\frac{2}{9\sqrt P\log P}.
\]
La última equivalencia se obtiene por sumación parcial del teorema de los números primos [2]. El objetivo implicaría infinitas filas dentro del corte. Conseguir solo infinitud no basta para refutar el #1073.

**Resultados de esta etapa**

1. Lean verifica \(U_4(P)\ge1/16\) para todo \(P\) real entre \(4096\) y \(2^{35}=34\,359\,738\,368\), ambos incluidos. El argumento usa 24 parejas y las filas auténticas del factorial.
2. Si \(K\) fuera finito, los divisores tendrían que respetar una frontera individual de exponente \(9/8\). Combinando esa frontera con el recuento en bloques obtenemos un criterio de crecimiento para el que no hace falta imponer un techo a \(q\) en la hipótesis.
3. En una familia que mantiene la recurrencia y todas las divisibilidades automáticas de Wilson del bloque, probamos una separación entre el comportamiento de casi todos los parámetros y el de ciertos parámetros excepcionales. El factorial original corresponde al parámetro cero.

**Sigue sin demostrarse** que \(K>2/9\), ni siquiera que el conjunto de filas con \(p<q\le p^{3/2}\) sea infinito. A continuación se separan el certificado finito, las implicaciones para escalas arbitrariamente grandes y la familia auxiliar.

## 2. Un certificado finito para todos los puntos del intervalo

Si \(2<p<q\) son primos, la diferencia \(d=q-p\) es par. Wilson da
\[
 -1\equiv(q-1)!\equiv (p-1)!(-1)^d d!\pmod q,
 \qquad
 q\mid F_p\iff d!\equiv1\pmod q.
 \tag{1}
\]
Cuando esto ocurre, \(pq\mid F_p\). La ventaja es que la segunda comprobación usa únicamente el factorial de la diferencia.

Cada pareja certificada cubre todos los \(P\) de \([q/2,p)\). En efecto, \(P<p<q\le2P\), luego \(U_4(P)\ge(P/q)^4\ge1/16\). Para unir ventanas partimos de \(y_0=4096\) y exigimos en la pareja \(i\)
\[
 y_{i-1}<p_i<q_i\le 2y_{i-1},\qquad y_i=p_i .
\]
Así se cubre sin huecos el intervalo \([4096,y_{24})\). Los datos completos están en `cadena.tsv`. Algunas de las filas son

| \(i\) | \(p_i\) | \(q_i\) | \(q_i-p_i\) |
|---:|---:|---:|---:|
| 1 | 6 803 | 7 333 | 530 |
| 8 | 596 941 | 606 223 | 9 282 |
| 16 | 141 777 577 | 141 807 517 | 29 940 |
| 21 | 4 388 959 583 | 4 389 003 107 | 43 524 |
| 22 | 8 702 722 157 | 8 702 740 967 | 18 810 |
| 23 | 17 283 133 169 | 17 283 139 817 | 6 648 |
| 24 | 34 476 064 531 | 34 476 129 199 | 64 668 |

En particular, en todo el intervalo elegido para la comprobación,
\[
 \boxed{4096\le P\le2^{35}\quad\Longrightarrow\quad
 H(P)\ge\frac{\sqrt P\log P}{16}\ge48\log2>33.}
 \tag{2}
\]
El último extremo certificado es incluso \(34\,476\,064\,531\) sin incluirlo. Como consecuencia para el problema inicial, si \(2^{26}\le x\le2^{72}\) y \(P=\sqrt{x}/2\), alguno de los productos verificados satisface
\[
 x/4<pq<x,\qquad pq\mid(p-1)!+1 .
\]
La desigualdad de la derecha es estricta incluso para \(q=2P\) porque \(p<q\). El resultado garantiza al menos un producto por ventana. No cuenta cuántos productos adicionales hay.

### 2.1. Comprobaciones y alcance formal

- `Cadena1073.lean` demuestra la corrección de un producto modular con acumulador y el paso desde una lista enlazada a todas las ventanas reales. Usa la reflexión de Wilson de `Criterio1073.lean`.
- `Umbral1073.lean` define la suma completa sobre primos distintos. El lema `pertenece` verifica la caracterización del soporte, `un_testigo` obtiene \(1/16\) a partir de un primo de la ventana y `cota_35` da la desigualdad simultánea para todos los reales del intervalo cerrado. La definición recurre a \(\lfloor2P\rfloor!+1\) solo como cota teórica de los divisores. No enumera ese intervalo en el cálculo.
- La evaluación finita de la lista utiliza `native_decide` una sola vez. Por ello el resultado numérico depende de `Lean.ofReduceBool` y `Lean.trustCompiler`, además de los axiomas estándar. El registro `lean.log` muestra las dependencias. Los lemas generales de corrección no precisan la confianza adicional en el compilador.
- `verificar.py` prueba la primalidad por divisiones hasta la raíz cuadrada. Comprueba los residuos con un bucle modular y también calculando el factorial entero de la diferencia. Para las primeras filas con \(p<10^6\) recalcula además \((p-1)!\bmod pq\). Verifica con enteros \(q^8<p^9\) para las 24 parejas y el solapamiento de todos los tramos. La diferencia máxima encontrada fue 64 668.

El buscador vectorizado descubre testigos. La validez del certificado no requiere exhaustividad ni que el buscador encuentre todas las parejas. Los argumentos de las secciones siguientes son demostraciones escritas y no están formalizados en estos archivos.

## 3. Qué impondría el fracaso del umbral

Para un par válido \((p,q)\), tomamos \(P<p\) tendiendo a \(p\) por la izquierda. Mientras \(p/2\le P<p\), la fila contribuye a la suma. Por ello, si \(K<\infty\), para todo \(\varepsilon>0\) y todos los \(p\) suficientemente grandes se cumple
\[
 q\ \ge\ (K+\varepsilon)^{-1/4} p^{9/8}(\log p)^{1/4}.
 \tag{3}
\]
En particular, si \(K\le2/9\), la constante asintótica necesaria es al menos \((9/2)^{1/4}\). Si hubiera infinitas filas con \(q\le p^{9/8}\), se tendría \(K=\infty\). Las 24 filas verificadas cumplen esta desigualdad más estricta, pero son un conjunto finito.

Para la diferencia par \(d=q-p\), la hipótesis \(K<\infty\) da uniformemente, cuando \(d\) crece,
\[
 q=(1+o(1))d,\qquad p\ll d^{8/9}(\log d)^{-2/9}.
 \tag{4}
\]
En efecto, cada \(p\) fijo solo admite un número finito de \(q\). Por (3) se tiene \(p=o(q)\). Para invertir la cota, si \(p\le d^{1/2}\) basta la comparación de potencias, y en otro caso \(\log p\ge(\log d)/2\).

### 3.1. Cómo contar sin imponer una cota superior al divisor

Para cada \(X\ge4\), sea \(B(X)\) la cantidad de **primos distintos** \(q\) tales que existe un entero par \(2\le d\le X\) con
\[
 q\mid d!-1,\qquad q-d\ {\rm primo\ impar}.
\]
Aquí no se exige \(q\le X\) ni \(q\le X^b\). El conjunto es finito porque hay finitos \(d\) y \(d!-1>0\). Por (1) son exactamente los primos \(q\) con una aparición válida de diferencia a lo sumo \(X\). Sea \(A(x)\) el recuento del #1073 [1] y pongamos
\[
 \alpha=\limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x},
 \qquad \beta=\limsup_{X\to\infty}\frac{\log(1+B(X))}{\log X}.
\]

**Teorema 1.** Si \(K<\infty\), para todo \(\alpha<s<1\) se cumple
\[
 B(X)\ll_s
 \frac{X^{17s/(9+2s)}}{(\log X)^{2s/(9+2s)}} .
 \tag{5}
\]
En consecuencia, bajo la misma hipótesis, \(\beta\le1\) y
\[
 \boxed{\alpha\ge\frac{9\beta}{17-2\beta}.}
 \tag{6}
\]

**Prueba.** Por (4), para \(X\) grande todos los \(q\) contados cumplen \(q\le2X\). Las excepciones con \(d\) acotado forman un conjunto fijo y también satisfacen la cota cuando \(X\) crece. Escogemos una representación por cada \(q\). Con \(1<Y<X\), los testigos \(p\le Y\) producen distintos compuestos \(pq\le2XY\), por lo que su número es \(O_s((XY)^s)\).

Para \(p>Y\) dividimos en bloques \((P,2P]\), \(P=2^jY\). Si hay \(N_P\) primos elegidos en el bloque,
\[
 N_P(P/(2X))^4\le U_4(P)\ll P^{-1/2}/\log P.
\]
Al sumar la progresión geométrica resulta
\[
 B(X)\ll_s (XY)^s+\frac{X^4}{Y^{9/2}\log Y}.
\]
Con \(Y=(X^{4-s}/\log X)^{1/(9/2+s)}\) se obtiene (5). Como \(q\le2X\), siempre \(\beta\le1\) en esta rama. Si \(\alpha<1\), hacemos tender \(s\) a \(\alpha\) e invertimos la desigualdad. Si \(\alpha=1\), (6) es inmediata. \(\square\)

**Consecuencia.** Si se alcanzase
\[
 \beta\ge\frac{17}{9002}=0{,}00188846\ldots ,
\]
entonces \(K=\infty\) o \(\alpha\ge1/1000\). Es una disyunción. Cuando \(q\) es enorme respecto de \(d\), la primera rama es posible porque \(p=q-d\) queda muy cerca de \(q\). Ese hecho por sí solo no proporciona un crecimiento polinómico del recuento de compuestos. El umbral \(17/9002\) es una condición suficiente para la disyunción y sigue sin demostrarse.

### 3.2. Una cota inferior disponible y la distancia al objetivo

Si \(\alpha<1/2\), podemos garantizar para todo \(X\) suficientemente grande
\[
 B(X)\gg \frac{\log X\,\log\log\log X}{(\log\log X)^3}. \tag{7}
\]
Esta aplicación del argumento de independencia del proyecto [3] usa los cocientes auténticos. Presentamos la prueba para precisar la distancia entre el resultado y (5).

Tomemos \(Y=\lfloor\log X/(3\log\log X)\rfloor\). Descartamos de \(Y<p\le2Y\) los \(p\) que dividen \(W_p\). Para cada uno de ellos \(p^2\mid F_p\), luego se descartan a lo sumo \(A(4Y^2+1)=o(Y/\log Y)\). Quedan \(m\sim Y/\log Y\) filas, por [2]. Sus factores primos \(q\) son mayores que \(p\), y \(q\le W_p<(2Y)^{2Y}\le X\) para \(X\) grande. Todos se cuentan en \(B(X)\) por (1).

Con \(h=\lfloor Y/(2m)\rfloor\), los productos \(\prod W_p^{b_p}\), \(0\le b_p\le h\), son distintos. En efecto, por la identidad exacta \(pW_p\equiv1\bmod Y!\), su inverso módulo \(Y!\) es \(\prod p^{b_p}\le(2Y)^{Y/2}<Y!\). Dos productos iguales obligarían a que esos inversos fuesen el mismo entero y, por factorización única, a que coincidieran los exponentes.

Si se usan \(r\) primos distintos, cada coordenada del vector de valoraciones de un producto es \(\le 2Ymh\le Y^2\), pues \(W_p<p^p\) tiene menos de \(p\) factores con multiplicidad. Así
\[
 (h+1)^m\le (Y^2+1)^r,\qquad
 B(X)\ge r\gg Y\frac{\log\log Y}{\log^2Y}.
\]
Esto prueba (7). La cota es logarítmica y no da \(\beta>0\).

### 3.3. Si la parte exterior llenase por sí sola el umbral

Hay otra posibilidad que conviene separar. Escribamos \(U_{4,>}(P)\) para la suma restringida a aquellos \(q\) que admiten algún testigo de la ventana con \(q>p^{3/2}\), contando cada primo una sola vez. Entonces
\[
 \limsup_{P\to\infty}\sqrt P\log P\, U_{4,>}(P)>0
 \quad\Longrightarrow\quad
 \boxed{\alpha\ge2/3.} \tag{8}
\]
En particular, si \(K>0\), o existen infinitas apariciones dentro del corte o ya se tiene \(\alpha\ge2/3\), incluso sin llegar a la constante \(2/9\).

**Prueba.** Tomemos una sucesión de \(P\) en que el valor normalizado es al menos \(c>0\). Por [2], la contribución normalizada de todos los primos \(q>CP^{3/2}\) es a lo sumo \(2/(9C^3)+o(1)\). Fijemos \(C>1\) bastante grande para que esta parte sea menor que \(c/2\). En la franja restante cada sumando de \(U_{4,>}\) es a lo sumo \(P^{-2}\), de modo que intervienen \(N\gg P^{3/2}/\log P\) primos distintos.

Asignemos cada \(q\) a un único testigo \(p\), y sean \(n_p\) los tamaños de las clases. Cada par dentro de una clase da un producto \(q_1q_2\mid F_p\). Los productos son todos distintos, incluso entre clases, porque la asignación fue disjunta. Por Cauchy, con \(m=\pi(2P)-\pi(P)\),
\[
 A(C^2P^3+1)\ge\sum_p\binom{n_p}{2}
 \ge \tfrac12(N^2/m-N)\gg P^2/\log P .
\]
Esto demuestra (8). \(\square\)

Una versión para valores mucho menores procede de escoger un solo testigo por primo. Para \(s>\alpha\), \(s<4\), en \(Y<q\le2Y\) el número de términos es a lo sumo \(A(4PY+1)\ll_s (PY)^s\). Sumando con peso \((P/Y)^4\) desde \(Y=P^{3/2}\) obtenemos
\[
 U_{4,>}(P)\ll_s P^{-2+5s/2}.
\]
Por tanto, si \(\alpha<1/1000\) y hubiera escape sistemático, necesariamente \(P^{799/400}U_4(P)\to0\). Es otra condición necesaria bajo ambas hipótesis.

## 4. Qué parte de la cota viene de la recurrencia

Para determinar si la recurrencia factorial basta para forzar el resultado comparamos los factoriales con una familia auxiliar. En esta sección \(P\) es entero grande, \(L=\log P\), \(c>11/4\) es fijo y
\[
 m=\lceil cP/L\rceil,\quad
 D=\prod_{\substack{m<r\le2P\\r\ {\rm primo}}}r,\qquad
 T_n(j)=n!+jD\,\frac{n!}{m!}\quad(n\ge m).
\]
El valor exacto es \(j=0\). Para \(0\le j\le J=\lfloor m!/(2D)\rfloor\), se cumple \(n!\le T_n(j)\le3n!/2\), la recurrencia \(T_n(j)=nT_{n-1}(j)\) para \(n>m\) y \(r\mid T_{r-1}(j)+1\) para todos los primos \(m<r\le2P\). Por Stirling y [2], \(\log J=(c-2+o(1))P\).

Definimos \(U_{4,j}(P)\) por la misma fórmula que \(U_4(P)\), con \(F_p\) reemplazado por \(T_{p-1}(j)+1\), siempre exigiendo \(q>p\). Sea \(I(P)\) la contribución al \(U_4\) original de los \(q\le2P\). Como \(q\mid D\) para \(P<q\le2P\), esa parte es idéntica para todos los parámetros.

**Teorema 2.** Se tiene
\[
 \boxed{
 I(P)\ \le\ \min_{1\le j\le J}U_{4,j}(P)
 \ \le\ I(P)+O_c(P^{-1/2}/L^2).}
 \tag{9}
\]
En cambio, para una proporción \(1-o(1)\) de \(1\le j\le J\),
\[
 U_{4,j}(P)-I(P)\gg \sqrt P/L^2 .
 \tag{10}
\]
En (9) la diferencia, multiplicada por \(\sqrt P\log P\), tiende a cero. En (10) crece sin límite tras esa normalización. Ninguna de las dos cotas sitúa al parámetro cero entre los excepcionales o entre los típicos.

### 4.1. Clases prohibidas

Para \(q>2P\) primo y cada fila \(P<p\le2P\), la condición \(q\mid T_{p-1}(j)+1\) selecciona una clase
\[
 j\equiv -m! D^{-1}\left(1+((p-1)!)^{-1}\right)\pmod q.
\]
El número \(\nu_q\) de clases distintas es el de residuos distintos de \((p-1)!\bmod q\) en las filas. Es a lo sumo \(M=\pi(2P)-\pi(P)\sim P/L\). Denotamos por \(X_q(j)\) el indicador de la unión de las clases y por \(g_q=\nu_q/q\) su densidad en un período.

### 4.2. Un parámetro que suprime la parte exterior al bloque

Sea \(Z=P^{11/8}\) y \(\mathcal S=\{q\ {\rm primo}:2P<q\le Z\}\). En un modelo auxiliar tomamos variables independientes \(X_q\) de Bernoulli con medias \(g_q\). Este modelo se usará solo para calcular polinomios finitos, con control del error al volver a los enteros. Definimos
\[
 S=\sum_{\mathcal S}X_q,\quad
 W=\sum_{\mathcal S}X_q\log q,\quad
 \Phi=\prod_{\mathcal S}(1-X_q),\quad
 \rho=\mathbb E\Phi=\prod_{\mathcal S}(1-g_q).
\]
Por [2] y sumación parcial,
\[
 \sum g_q=O(P/L),\qquad \rho\ge e^{-O(P/L)},\qquad
 \mathbb EW\le M\sum_{2P<q\le Z}\frac{\log q}{q}\le(3/8+o(1))P.
 \tag{11}
\]
En la última suma se toman solo primos. Fijemos \(\eta>0\) con \(2(3/8+\eta)<c-2\). Sea \(R=(3/8+\eta)P\). Entonces
\[
 \delta:=\Pr(W>R)\le\exp(-c_\eta P/L)
\]
para cierta constante positiva. En efecto, aplicando Markov a \(\exp(tW/L)\) con \(t>0\) fijo pequeño, el logaritmo de su media es a lo sumo \(t\,\mathbb EW/L+O(t^2P/L)\) porque \(\log q/L\le11/8\). El término lineal sobrante \(-t\eta P/L\) domina para \(t\) suficientemente pequeño.

Expandimos \(\Phi=\prod[(1-g_q)+(g_q-X_q)]\) y conservamos los términos
\[
 T=\sum_{\substack{A\subseteq\mathcal S\\\sum_{q\in A}\log q\le R}}
 \prod_{q\in A}(g_q-X_q)\prod_{q\notin A}(1-g_q).
\]
Por independencia, los términos son ortogonales dos a dos. La norma al cuadrado del término de soporte \(A\) es \(\rho\prod_{q\in A}g_q\prod_{q\notin A}(1-g_q)\). Así
\[
 \mathbb E(\Phi-T)^2=\rho\delta,\qquad T(0)=1-\delta .
\]
Con \(B^+=T^2/(1-\delta)^2\) y \(B^-=(1-S)B^+\), se cumple \(B^-\le\Phi\le B^+\) en cada punto booleano. En el origen se da igualdad. Fuera de él, \(S\ge1\) y \(\Phi=0\). Además
\[
 \mathbb E(B^+-B^-)=\mathbb E(SB^+)
 \le |\mathcal S|\rho\delta/(1-\delta)^2=o(\rho).
\]
Se ha usado que \(S=0\) si \(\Phi=1\). Por tanto ambos polinomios tienen media \((1+o(1))\rho\).

**Paso a los enteros.** Reducimos \(X_q^2=X_q\). Todo monomio que aparece en \(B^\pm\) tiene soporte \(A\) con \(\prod_{q\in A}q\le Z e^{2R}\), luego \(|A|=O(P/L)\). Sus coeficientes tienen módulo \(\exp(O(P/L))\) como máximo. En efecto, en \(T\) el coeficiente de \(\prod_{q\in A}X_q\) tiene módulo a lo sumo uno, al sumar probabilidades de subconjuntos del complemento. Al elevar al cuadrado hay a lo sumo \(3^{|A|}\) descomposiciones de un soporte como unión de dos conjuntos. El factor \(1-S\) añade a lo sumo \(1+2|A|\) posibilidades.

Por el teorema chino del resto, al evaluar un monomio mediante los indicadores reales \(X_q(j)\) y promediar en \(1\le j\le J\), el error frente a la esperanza independiente es a lo sumo \(J^{-1}\prod_{q\in A}\nu_q\). Al sumar se usa
\[
 \sum_{\prod_{q\in A}q\le Ze^{2R}}\ \prod_{q\in A}\nu_q
 \le Ze^{2R}\prod_{\mathcal S}(1+g_q)
 \le \exp(2R+o(P)).
\]
Por nuestra elección de \(\eta\), el error total es \(O(e^{-\gamma P})\) con \(\gamma>0\). De este modo hay \((1+o(1))\rho J\) enteros que evitan todos los primos de \(\mathcal S\).

Para cada primo \(Z<r\le P^2\) podemos multiplicar \(B^+\) por el indicador \(X_r\). El coste de la discrepancia aumenta a lo sumo en el factor \(\nu_r\le M\). La probabilidad condicional de aparición de \(r\) entre quienes evitan la franja es por tanto \(\le (1+o(1))M/r+O(e^{-\gamma'P})\), uniformemente, con otra constante positiva. El promedio de \(U_{4,j}(P)-I(P)\) entre esos enteros es
\[
 \ll MP^4\sum_{\substack{r>Z\\r\ {\rm primo}}}r^{-5}
       +P^4\sum_{n>P^2}n^{-4}+O(e^{-\gamma''P})
 \ll \frac{MP^4}{Z^4\log Z}+P^{-2}
 \ll P^{-1/2}/L^2.
\]
Esto da (9) al elegir un parámetro cuya contribución no supere la media.

### 4.3. Comportamiento de casi todos los parámetros

Nos basta la franja \(\mathcal R=\{q\ {\rm primo}:2P<q\le3P\}\), de cardinalidad \(N\sim P/L\). Probaremos
\[
 \mu=\sum_{q\in\mathcal R}\nu_q/q\gg\sqrt P/L^2 .
 \tag{12}
\]
Fijado \(q\), agrupamos las filas por el residuo de \((p-1)!\bmod q\) y las ordenamos dentro de cada grupo. Las primeras posiciones y las que siguen a un hueco mayor que \(h\) suman a lo sumo \(\nu_q(1+P/h)\). Cada hueco corto de \(p\) hasta \(r\) con \(g=r-p\le h\) exige
\[
 q\mid p(p+1)\cdots(r-1)-1 .
\]
Cada entero de la derecha es positivo, menor que \((2P)^g\), y tiene a lo sumo \(h\) divisores primos mayores que \(2P\). Por Brun–Titchmarsh [4], para cada \(p\) hay \(O(h/\log h)\) primos \(r\) posibles. Sumando sobre \(q\) obtenemos
\[
 MN\le(1+P/h)\sum_{q\in\mathcal R}\nu_q+O(Mh^2/\log h).
\]
Con \(h=\lfloor a\sqrt P\rfloor\) y \(a>0\) constante suficientemente pequeña, el error no supera \(MN/2\). Esto da \(\sum\nu_q\gg MN/\sqrt P\), que prueba (12).

Sea \(B_j=\sum_{\mathcal R} X_q(j)\). Por el teorema chino del resto, al promediar en \(1\le j\le J\), el error en la media de un indicador respecto a \(g_q\) es \(\le M/J\) y en la de un producto de dos indicadores de primos distintos es \(\le M^2/J\). Por tanto
\[
 \frac1J\sum_{j=1}^J(B_j-\mu)^2\le\mu+O(P^4/J).
\]
Por (12) y el tamaño exponencial de \(J\), la proporción con \(B_j<\mu/2\) es \(O(L^2/\sqrt P)\). Cada primo de la franja aporta al menos \(1/81\), lo que prueba (10).

### 4.4. Una equivalencia y el límite de esta vía

Para \(c>11/4\) fijo, (9) muestra que
\[
 \limsup_{\substack{P\to\infty\\P\ {\rm entero}}}
   \sqrt P\log P\min_{1\le j\le J}U_{4,j}(P)
\]
solo puede valer cero o infinito. Vale infinito si y solo si hay infinitas parejas auténticas con \(p<q<2p\) y \(q\mid W_p\). Para verificar la dirección directa, \(I(P)>0\) implica una pareja con \(p>P\) y \(q\le 2P<2p\). Recíprocamente, para \(q<2p\) primo impar, si \(q\le2p-2\), tomamos \(P=p-1\). El único caso restante sería \(q=2p-1\). Es imposible, pues Wilson daría
\[
 -1\equiv(q-1)!\equiv(-1)^{p-1}((p-1)!)^2\equiv1\pmod q .
\]
Así siempre hay un \(P\) entero con \(I(P)\ge1/16\) por cada pareja de este tipo. Si solo hay finitas parejas, para \(P\) grande \(I(P)=0\) y (9) hace tender la expresión a cero.

Por consiguiente, un argumento válido para todos esos valores iniciales debe forzar las apariciones internas. Para aprovechar solo \(j=0\) hay que usar información que distinga ese valor de los demás. El hecho de que los casos excepcionales sean escasos no permite excluir al cero.

## 5. Conclusión y siguiente objetivo

La cadena certifica una desigualdad explícita en un intervalo finito y permite comprobar directamente la condición \(q<p^{9/8}\) en cada una de sus 24 filas. Más allá de ese intervalo, una vía suficiente para lograr \(K=\infty\) sería demostrar que hay infinitos primos \(q\) con alguna diferencia par \(d<q/2\) tal que \(q\mid d!-1\) y \(q-d\) es primo. Otra vía, que admite \(d\) más próximos a \(q\), es superar el crecimiento de (5). En esta segunda vía el obstáculo es probar una cota inferior para \(B(X)\) de exponente positivo. El simple hecho de encontrar muchos divisores primos de \(d!-1\) no asegura que el extremo \(q-d\) sea primo.

En particular, no se ha deducido la refutación del #1073.

## Referencias

1. [Erdős Problem a Day, informe del #1073](https://www.erdosproblemaday.com/report/1073). Definición del recuento y antecedentes.
2. [NIST, Digital Library of Mathematical Functions, §27.12](https://dlmf.nist.gov/27.12). Teorema de los números primos. También se usa su consecuencia \(\sum_{q\le x}\log q\sim x\) sobre los primos.
3. Notas anteriores del proyecto, `IDENTIDAD_EXACTA_1073.md` y `ESCAPE_1073.md`. Se reutilizan el argumento de independencia y la definición de la suma sobre primos distintos.
4. [Sieve theory and gaps between primes, diapositiva 4](https://math.mit.edu/~drew/PrimeGapsOberwolfach3.pdf#page=4). Desigualdad de Brun–Titchmarsh para un intervalo de longitud \(h\).

