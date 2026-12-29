# Erdős 1073 · Reflexión de Wilson y asimetría del cuarto momento

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, redactó la nota y ejecutó las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Al usar dos índices reflejados, un único cuarto momento de caracteres ordinarios detecta si uno de los dos factoriales vale \(-1\). Una rotación de \(\pi/8\) elimina exactamente un término que generaba falsos positivos. Cuando ambos índices desplazados en una unidad son primos, cualquier signo da un producto válido. Para esta familia se calcula el término principal y se verifica que al menos el 94,4 % de él sobrevive en cada escala real de \([2^{19},2^{21}]\). Sigue abierta la extensión de una cota inferior de potencia a escalas arbitrariamente grandes.

## 1. La identidad que fija la normalización

Sea \(A(x)\) el número de enteros compuestos \(d<x\) que dividen algún \(n!+1\) [1]. Definimos
\[
 \alpha=\limsup_{x\longrightarrow\infty}
 \frac{\log(1+A(x))}{\log x}.
\]
Queremos probar \(\alpha>0\). Todos los logaritmos son naturales.

Fijamos un primo impar q y dos enteros impares
\[
 3\le u<v<q,\qquad u+v=q+1,\qquad z_j=(j-1)!\pmod q.
\]
Como \(q-u=v-1\) es par, la identidad de Wilson da
\[
 z_u z_v=-1. \tag{1}
\]
En particular, \(z_u^2=1\) equivale a \(\{z_u,z_v\}=\{1,-1\}\). Si ambos u y v son primos, sea p aquel con \(z_p=-1\). Por Wilson también módulo p,
\[
 pq\mid(p-1)!+1. \tag{2}
\]
El ejemplo \(q=23,\ u=5,\ v=19\) da \(4!\equiv1\bmod23\) y \(18!\equiv-1\bmod23\), luego \(437=19\cdot23\) divide \(18!+1\).

La igualdad (1) restringe las posibles renormalizaciones. Multiplicar una columna completa por c conserva todos los cocientes. Para conservar además (1) se exige \(c^2=1\). Quedan dos signos y (2) aprovecha ambos. Conocer sólo los cocientes entre índices de una banda que no incluye la reflexión no da esa igualdad con su signo.

## 2. Un cuarto momento sin términos espurios

Sea \(\chi\) uniforme entre los \(q-1\) caracteres multiplicativos módulo q, incluido el principal. En esta construcción se usa la familia completa. Sea
\[
 T_\chi=e^{-i\pi/8}\chi(z_u)+e^{i\pi/8}\chi(z_v).
\]
**Teorema 1.** La diferencia de cuartos momentos satisface
\[
 \boxed{\quad
 \mathcal D_q(u,v)=
 \mathbb E_\chi\big[(\operatorname{Re}T_\chi)^4
                    -(\operatorname{Im}T_\chi)^4\big]
 =4\sqrt2\,{\bf1}_{z_u^2=1}.
 \quad} \tag{3}
\]

**Prueba.** Para ver el papel de la rotación, usemos primero un ángulo \(\theta\) en lugar de \(\pi/8\). Sean \(w=e^{-i\theta}\chi(z_u)\), \(\epsilon=\chi(-1)\). Por (1), \(T_\chi=w+\epsilon\overline w\). Es real para \(\epsilon=1\) e imaginario puro para \(\epsilon=-1\). Por tanto, la diferencia antes de promediar es
\[
 \epsilon|T_\chi|^4
 =6\epsilon+4(w^2+\overline w^2)+\epsilon(w^4+\overline w^4).
\]
La media de \(\epsilon\) es cero. Por ortogonalidad, la media de la expresión completa es
\[
 8\cos(2\theta){\bf1}_{z_u^2=1}
 +2\cos(4\theta){\bf1}_{z_u^4=-1}.
\]
Para \(\theta=\pi/8\) el segundo término desaparece y queda (3). Sin rotación, el segundo término detectaría también elementos de orden ocho. La comprobación de la sección 7 encuentra ejemplos efectivos.

La operación extrae una condición de orden dos. Esa condición sigue exigiendo información puntual. En particular, el mero hecho de que los sumandos de (3) después de promediar sean no negativos no proporciona aún la cota inferior buscada.

## 3. De la asimetría a productos distintos

Sea \(\mathcal T(Y)\) el conjunto de triples de primos impares \((u,v,q)\) con \(u<v\), \(u+v=q+1\), \(Y<q\le2Y\). Definimos
\[
 B(Y)=\frac{1}{4\sqrt2}\sum_{\mathcal T(Y)}\mathcal D_q(u,v).
\]
Cada término no nulo da (2). El producto determina el mayor primo q y el otro factor p. A su vez p y q determinan el otro extremo \(q+1-p\). Por tanto,
\[
 \boxed{B(Y)\le A(4Y^2).} \tag{4}
\]
No hay que dividir por una multiplicidad máxima. Los factores impares distintos dan un producto estrictamente menor que \(4Y^2\).

### 3.1. Emparejamiento más general sin elegir el signo

Fijado q, consideramos los primos impares \(p<q\) con \(z_p^2=1\). Sean \(a_q^+\) y \(a_q^-\) sus números según que \(z_p=1\) o \(-1\). Se puede certificar una pareja de primos \(p<p'<q\) mediante
\[
 z_p^2=1,\qquad \prod_{j=p}^{p'-1}j\equiv-1\pmod q. \tag{5}
\]
Entonces \(z_{p'}=-z_p\), y exactamente uno de \(pq,p'q\) tiene el testigo de (2). Para q fijo, las parejas posibles forman el grafo bipartito completo entre los dos signos. Tomar parejas sin repetir extremos da como máximo \(\min(a_q^+,a_q^-)\) y se alcanza ese número. Las parejas reflejadas ya forman un emparejamiento, de modo que se pueden incluir todas y completar con las restantes. Así,
\[
 B(Y)\le L(Y):=\sum_{Y<q\le2Y}\min(a_q^+,a_q^-)
       \le\sum_{Y<q\le2Y} a_q^-\le A(4Y^2). \tag{6}
\]
La selección de candidatos puede usar el signo observado. Para verificar la cota a partir de una lista basta comprobar (5) y la disjunción de extremos por q. En particular, cambiar todos los signos de una columna no afecta al valor mínimo certificado. Un ejemplo adicional es \(q=61\), con la pareja \(17,53\) y la pareja reflejada \(19,43\). En ese caso \(17\cdot61\) y \(19\cdot61\) tienen los testigos indicados.

### 3.2. Término principal y cancelación necesaria

La identidad (3) también se escribe por ortogonalidad como
\[
 B(Y)=M(Y)+R(Y),\quad
 M(Y)=\sum_{\mathcal T(Y)}\frac{2}{q-1},\qquad
 R(Y)=\sum_{\mathcal T(Y)}\frac1{q-1}
      \sum_{\chi^2\ne1}\chi^2(z_u). \tag{7}
\]
El término principal procede de los caracteres principal y cuadrático. La suma restante es real por conjugación. Las apariciones del cuadrado del carácter en (7) provienen de evaluar en \(z_u^2\).

**Proposición.** Para \(Y\to\infty\),
\[
 M(Y)\sim\mathfrak S\,\frac{Y}{\log^3Y},\qquad
 \mathfrak S=\prod_{\ell\ \mathrm{primo}}\left(1+\frac1{(\ell-1)^3}\right). \tag{8}
\]

**Prueba.** Aplicamos la fórmula para formas lineales en primos [2] a \(u,v,u+v-1\). Es el caso incondicional de complejidad uno. Para cada forma las otras dos se pueden separar en dos clases unitarias, y los tres vectores de coeficientes son dos a dos no proporcionales. En cada primo \(\ell\) hay \((\ell-1)^2-(\ell-2)\) elecciones de dos residuos no nulos cuya suma no es 1. Dividir la densidad por \((1-1/\ell)^3\) da el factor de (8), positivo y de producto convergente.

En la región \(u<v,\ Y<u+v-1\le 2Y\) primero se puede imponer \(u\ge\varepsilon Y\) con \(\varepsilon>0\) fijo. Los tres logaritmos son entonces \((1+o(1))\log Y\). La fórmula en subregiones convexas y una aproximación por escalones incorporan el peso \(2/(u+v-2)\). La región omitida con \(\sqrt Y\le u<\varepsilon Y\) contribuye \(O(\varepsilon Y/\log^3Y)+o_\varepsilon(Y/\log^3Y)\) por la misma fórmula ponderada con las funciones de von Mangoldt, usando que los tres logaritmos son \(\gg\log Y\). Para \(u<\sqrt Y\) basta la cota trivial \(O(\sqrt Y)\). Las potencias de primos de exponente al menos dos son despreciables por recuento directo. Al dejar tender \(\varepsilon\) a cero, la integral que da el factor de escala es
\[
 \int_Y^{2Y}\frac{2}{s-1}\left(\frac{s+1}{2}+O(1)\right)\,ds
 =Y+O(1),
\]
usando \(s=u+v-1\). Esto prueba (8).

Por (4), para conseguir \(\alpha\ge1/300\) bastaría que en escalas no acotadas
\[
 1+\frac{R(Y)}{M(Y)}\ge Y^{-149/150}. \tag{9}
\]
En efecto, daría \(B(Y)\gg Y^{1/150}/\log^3Y\). Si \(\alpha=0\), necesariamente \(0\le1+R(Y)/M(Y)\le Y^{-1+o(1)}\). La condición (9) es suficiente y aún no está demostrada. El término principal por sí solo no es una cota inferior.

## 4. La condición aritmética exacta en una sola sucesión de enteros

Escribimos
\[
 n=(q-1)/2,\quad h=(v-u)/2,\quad u=n+1-h,\quad v=n+1+h,
 \qquad M_h=\prod_{j=1}^h(2j-1),\qquad D_h=M_h^2+(-4)^h.
\]
El símbolo \(M_h\) designa un producto de impares y \(M(Y)\) la suma de (7). Tenemos \(1\le h<n\), \(h\equiv n\bmod2\). Por Wilson, \(\beta_q=n!\) satisface \(\beta_q^2=(-1)^{n+1}\) módulo q. Al separar los últimos h factores de \(n!\),
\[
 \prod_{j=0}^{h-1}(n-j)\equiv(-1)^h M_h/2^h,\qquad
 z_u\equiv(-1)^h\beta_q\,2^h/M_h\pmod q.
\]
Así,
\[
 \boxed{\quad\frac{\mathcal D_q(u,v)}{4\sqrt2}
      ={\bf1}_{q\mid D_h}.\quad} \tag{10}
\]
En particular, no se necesita calcular ninguno de los dos factoriales completos para verificar una pareja reflejada.

Para cada h formamos el producto \(P_h(Y)\) de los primos \(Y<q\le2Y\), \(q>2h+1\), con \((q+1)/2-h\) y \((q+1)/2+h\) ambos primos impares. El producto vacío vale 1. La identidad resultante es
\[
 \sum_{1\le h<Y}\log\gcd(D_h,P_h(Y))
  =\sum_{\substack{(u,v,q)\in\mathcal T(Y)\\q\mid D_{(v-u)/2}}}\log q.
 \tag{11}
\]
Para Y grande, esta cantidad está entre \(B(Y)\log Y\) y \(B(Y)\log(2Y)\). El nuevo objetivo admite, por tanto, un enunciado entero con diferencias de índices y sin signos. Basta una cota \(\gg Y^\delta\) para (11) en escalas no acotadas con cualquier \(\delta>0\).

## 5. Qué se puede demostrar sobre los divisores sin las dos condiciones de primalidad

**Proposición.** Para H suficientemente grande se cumplen las dos afirmaciones siguientes.

1. Hay \(\gg H/\log H\) primos distintos \(q\equiv1\bmod4\) que dividen algún \(D_h\) con \(H<h\le2H\), h par y \(q>2h+1\).
2. Para cada signo \(\eta\in\{1,-1\}\) hay \(\gg H^{1/3}\) primos distintos \(q\equiv3\bmod4\) que dividen algún \(M_h-\eta2^h\) con \(H<h\le2H\), \(h\equiv3\bmod4\) y \(q>2h+1\).

En ambas partes se obtiene una asimetría estrictamente positiva en (3), con u y v impares. **El tamaño de q puede llegar a \(\exp(O(H\log H))\), y no se garantiza que u y v sean primos.** Las potencias en H no son potencias en la altura de los productos del problema.

**Prueba de la primera parte.** Se consideran los h pares en el intervalo para los que \(2h+1\) es compuesto. Se descartan \(O(H/\log H)\) índices por la cota superior para la función de recuento de primos. Para los restantes, \(D_h=M_h^2+4^h\) es impar. Ningún primo impar hasta \(2h\) lo divide porque divide a \(M_h\). Todo primo divisor q es, pues, mayor que \(2h+1\) y es 1 módulo 4, pues \(-1\) es cuadrado módulo q. Además
\[
 \sum_h\log D_h\gg H^2\log H
\]
por los últimos \(\lfloor h/2\rfloor\) factores de \(M_h\).

Fijemos q y ordenemos en sentido decreciente las valoraciones positivas \(e_1\ge\cdots\ge e_t\) de \(D_h\) en q entre los índices seleccionados. Se tiene \(e_1\log q\ll H\log H\). Para \(2\le j\le t\), entre los j índices de mayor valoración hay dos \(h_1<h_2\) a distancia \(d\le H/(j-1)\). Restando las congruencias después de multiplicar por el producto intermedio se obtiene
\[
 q^{e_j}\mid\left(\prod_{i=h_1+1}^{h_2}(2i-1)\right)^2-(-4)^d .
\]
El entero es positivo para H grande y su logaritmo es \(O(d\log H)\). Por tanto, \(\sum_j e_j\log q\ll H\log^2H\) para cada q. Dividiendo el peso total por esta cota se obtiene la afirmación.

**Prueba de la segunda parte.** Restringimos otra vez a \(2h+1\) compuesto. Para \(h\equiv3\bmod4\) los dos enteros \(M_h\pm2^h\) son 3 módulo 4, pues entre los impares hasta \(2h-1\) hay \((h-1)/2\) números congruentes con 3 módulo 4. Para h grande ambos son positivos. Cada uno tiene un primo divisor 3 módulo 4, necesariamente mayor que \(2h+1\). De nuevo quedan \(\gg H\) índices.

Para un q fijo y el signo fijado, dos índices a distancia d dan
\[
 \prod_{i=1}^{d}(2h+2i-1)\equiv 2^d\pmod q.
\]
Para d fijo hay a lo sumo d inicios, por el grado del polinomio y porque los inicios son distintos módulo \(q>2H\). Ordenando los índices y contando huecos consecutivos, a lo sumo \(H/U\) son mayores que U y a lo sumo \(\sum_{d\le U}d\) son menores o iguales. Con \(U=\lfloor H^{1/3}\rfloor\) se tienen \(O(H^{2/3})\) índices por q, lo que prueba la segunda parte.

Para ambas partes la clase de q implica \(h\equiv(q-1)/2\bmod2\), de modo que los dos extremos son impares. Las condiciones \(q>2h+1\) y (10) garantizan una incidencia genuina fuera de los índices triviales.

## 6. Regreso al objetivo de dos primos para el mismo índice compuesto

Para recuperar el objetivo anterior se consideran
\[
 Y<m\le3Y/2,\quad m\text{ impar compuesto},\qquad
 3Y/2<r<s\le2Y,\quad r,s\text{ primos}.
\]
En cada columna q que puede valer r o s, m es el extremo superior v salvo el posible caso central \(m=(q+1)/2\). En ese caso m impar implica n par y \(\beta_q^2=-1\), por lo que no hay acierto. En lo sucesivo suponemos \(h=m-(q+1)/2>0\). El objetivo anterior \(x_{mq}=(q-m)!=1\) equivale a \(z_u=1\), o a \(z_v=-1\) por (1).

Para \(q\equiv3\bmod4\), h es impar. El valor \(\beta_q\) es uno de los dos signos y se calcula una sola vez por primo. Por el criterio de Euler y la multiplicatividad del símbolo de Legendre se tiene
\[
 \beta_q=(-1)^{\#\{1\le j\le n:\,j\text{ no es cuadrado módulo }q\}}.
\]
En efecto, \(n\) es impar y \((n!)^n=\beta_q\) en el cuerpo. De la sección 4 se sigue la identidad exacta
\[
 \boxed{\quad x_{mq}=1\quad\Longleftrightarrow\quad
 q\mid M_h+\beta_q2^h .\quad} \tag{12}
\]
Cada acierto individual puede escribirse como el producto de \(\mathcal D_q(u,v)/(4\sqrt2)\) y el indicador del signo correcto. El cuarto momento detecta la unión de las dos posibilidades y (12) fija la rama mediante la normalización de Wilson. La sección 5 no garantiza que las ramas correctas de dos columnas coincidan en m.

Sea \(N_3(Y)\) el número de parejas distintas de esta familia con ambos primos 3 módulo 4 que aciertan en una misma fila. El recuento conserva el vínculo \(N_3(Y)\le A(4Y^2)\). La vía de (4) usa un índice primo y la de (12) usa un índice compuesto. No se suman ambas cotas sin comprobar las posibles repeticiones de productos.

## 7. Verificación finita reproducible

El barrido toma todos los primos impares \(q<2^{22}\). Recorre los factoriales de índice par \(d\) con \(2\le d<(q-1)/2\) y registra las coincidencias con \(1\) o \(-1\). Sus extremos son \(u=d+1,\ v=q-d\). El punto medio omitido no puede dar un acierto con u impar, como explica la sección 6. El barrido encontró 147 821 parejas reflejadas entre 116 172 primos con alguna coincidencia. El código de verificación de certificados funciona sin presuponer exhaustividad.

### 7.1. Asimetría y productos

- En las 5 542 parejas admisibles de índices impares para \(q<512\) se desarrollaron los dieciséis términos de \(\operatorname{Re}(T^3\overline T)\) y se comprobó (3) con aritmética exacta. Hubo 35 momentos no nulos. Sin rotación aparecerían 17 términos adicionales por \(z_u^4=-1\).
- Para \(q<2^{22}\), hubo **3 989** parejas reflejadas con ambos extremos primos. Al incluir las de (5) se certificaron **5 084** parejas en total, con 5 030 valores de q. El segundo programa verificó la divisibilidad por \(D_h\), el producto del intervalo cuando hacía falta y la ausencia de repeticiones de extremos por q. Para este control no lee el signo de las columnas.
- Con la orientación real se verificaron directamente **33 922 productos distintos menores que \(2^{44}\)**. Para cada uno se comprobó la primalidad de ambos factores y se calculó \((m-1)!\) módulo ambos por separado. De los testigos retenidos, 22 545 usan el primo menor como m, 2 014 usan otro m primo y 9 363 usan m compuesto. La lista incluye los 5 084 certificados anteriores. No se afirma que contenga todos los productos admisibles bajo el límite.
- Para (12) se comprobaron por separado 237 productos distintos en la familia de índices compuestos y dos primos 3 módulo 4, calculando el signo por recuento de cuadrados y usando los productos de impares. Para todo \(2^{20}\le Y\le2^{21}\) se obtiene
\[
 N_3(Y)\ge8,\qquad N_3(Y)\ge \frac{Y}{800\log^2Y}.
\]
En el extremo \(2^{21}\) se certificaron 23. Para un testigo fijo se trata exactamente de las celdas \(t=\lfloor6Y\rfloor\) con \(\max(4m,3s)\le t<\min(6m,4r)\). El segundo programa comprueba cada celda usando \(\log Y>20\cdot0.693\) y \(Y<(t+1)/6\).

### 7.2. Comparación con el término principal

| Y | Triples candidatos | \(M(Y)\), redondeado | Parejas reflejadas certificadas | Con emparejamiento | Productos directos con \(Y<q\le2Y\) como factor mayor |
|---:|---:|---:|---:|---:|---:|
| \(2^{17}\) | 19 476 827 | 200,142 | 194 | 238 | 1 411 |
| \(2^{18}\) | 65 410 630 | 335,833 | 314 | 395 | 2 547 |
| \(2^{19}\) | 221 577 890 | 568,628 | 581 | 749 | 4 641 |
| \(2^{20}\) | 758 417 282 | 972,626 | 973 | 1 226 | 8 470 |
| \(2^{21}\) | 2 612 709 260 | 1 674,380 | 1 604 | 2 084 | 14 888 |

Para cada Y real se ha certificado
\[
 \frac{B(Y)}{M(Y)}\ \ge\
 \begin{cases}
 0.855 & 2^{14}\le Y\le2^{21},\\
 0.909 & 2^{18}\le Y\le2^{21},\\
 0.944 & 2^{19}\le Y\le2^{21}.
 \end{cases} \tag{13}
\]
Las desigualdades son acumulativas. En particular \(R(Y)\ge-0.056M(Y)\) en el último intervalo. Por recuento directo de las parejas reflejadas también se tiene \(B(Y)\ge 2Y/\log^3Y\) en \([2^{18},2^{21}]\). Ningún cálculo permite inferir estas desigualdades más allá del intervalo indicado.

**Control del denominador.** Se usa el polinomio con coeficiente de índice j igual a \({\bf1}_{2j+1\text{ primo}}\) para \(1\le j<2^{21}\) y cero en los demás. El coeficiente de índice \((q-1)/2\) de su cuadrado cuenta soluciones ordenadas de \(u+v=q+1\). Se quita la diagonal, si existe, y se divide entre dos. La convolución se realiza por una transformada numérica modular de longitud \(2^{22}\) con el primo 998 244 353. No hay solapamiento cíclico y los coeficientes son menores que el módulo. Para \(q<65\,536\) también se cotejan con enumeración directa.

Si w es el número de soluciones ordenadas fuera de la diagonal para q, la contribución a M es \(w/(q-1)\). Se redondea hacia arriba a múltiplos de \(10^{-9}\) para la cota superior. Los prefijos en ambas fronteras usan esos mismos pesos, por lo que su diferencia es la suma de las cotas superiores de los términos de la ventana. Se recorre cada entero \(t=\lfloor2Y\rfloor\). La inclusión de q equivale a \(q\le t<2q\). Los mínimos inferiores por millón de (13) fueron 855 500, 909 356 y 944 093, respectivamente.

Para el control directo de \(B(Y)\log^3 Y/Y\), las ventanas sólo cambian en \(t=q,2q\). Entre dos cambios consecutivos \(a\le t<b\), incluyendo los cortes en potencias de dos, se usa \(Y<b/2\) y \(\log Y\ge0.693\lfloor\log_2(a/2)\rfloor\). El mínimo inferior por millón desde \(2^{18}\) fue 2 034 281.

## 8. Dónde termina la prueba

La reflexión convierte una parte de la pregunta en el recuento (11), en el que desaparece el signo de los factoriales. La sección 5 prueba abundancia de ciertos divisores genuinos en función de h. Para usar (11) faltan dos condiciones simultáneas. El primo q debe tener un tamaño controlado en la escala que se cuenta, y ambos extremos deben ser primos. La alternativa de (5) permite que los dos extremos primos provengan de parejas reflejadas diferentes. La vía de los índices compuestos requiere que dos signos de (12) se alineen en una misma fila.

Una estimación concreta que bastaría sería que, para algún \(\delta>0\) y valores no acotados de Y, la suma de (11) fuera al menos \(Y^\delta\). Una posible forma de intentarlo es separar los factores de \(D_h\) según su tamaño antes de imponer las dos condiciones de primalidad. Las cotas de valoración de la sección 5 admiten que todo el peso se concentre en primos demasiado grandes. El problema no queda resuelto.

## Referencias

1. [Erdős Problem a Day, informe del problema 1073](https://erdosproblemaday.com/report/1073). Definición del problema y antecedentes.
2. Ben Green y Terence Tao, [Linear equations in primes](https://arxiv.org/abs/math/0606088), *Annals of Mathematics* 171 (2010), 1753–1850, caso de complejidad uno del teorema principal y corolario 1.7.
3. Antecedente del proyecto, MOMENTOS_1073.md, sección 4. La identidad (3) de esta nota se prueba directamente y usa un promedio diferente.
