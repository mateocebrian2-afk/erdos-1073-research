# Erdős 1073 · El residuo exacto a partir de caracteres de orden elevado

Proyecto de Mateo Cebrián Fraile · 28 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, el texto y las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** En una familia que contiene al menos una fracción \(1/10-o(1)\) de los primos de cada ventana suficientemente grande, los signos de dos sumas formadas sólo por caracteres de orden mayor que \(N^{1/10}\) detectan exactamente los dos tipos de acierto. La misma construcción admite la familia de progresiones de CORRELACION_FIJA_1073, con la proporción referida entonces a esa progresión. Probamos una cota inferior para la suma de cuadrados de los bloques de caracteres. Queda abierta la cota inferior para el cuadrado de su suma, que incluye los productos cruzados. No se ha refutado la conjetura.

## 1. Los dos recuentos y la normalización

Para \(N/2<q\le N\) primo sea \(Q=q-1\). Usamos los índices pares entre 2 y \(q-3\), ambos incluidos. El conjunto P exige que \(n+1\) sea primo y C que sea compuesto. Sus tamaños son I y K. Escribimos \(x_n=-n!\bmod q\), siempre no nulo, y

\[
 a=\#\{n\in P:x_n=1\},\qquad b=\#\{n\in C:x_n=1\}.
\]

Se sobreentiende la dependencia en q. En esta nota se divide por Q para que la suma completa recupere un recuento entero. Para cada carácter multiplicativo módulo q definimos

\[
 u_\chi=Q^{-1}\sum_{n\in P}\chi(x_n),\qquad
 v_\chi=Q^{-1}\sum_{n\in C}\chi(x_n).
\]

Por ortogonalidad \(\sum_\chi u_\chi=a\) y \(\sum_\chi v_\chi=b\). Para \(d\mid Q\), sean \(L_d=\{\chi:\chi^d=1\}\) y \(H_d=(\mathbb F_q^*)^d\). El primero tiene d caracteres y el segundo Q/d elementos. Escribimos \(i_d,k_d\) para los recuentos de P y C en \(H_d\). La suma sobre \(L_d\) da \(d i_d/Q\) y \(d k_d/Q\).

## 2. Separar órdenes con un factor primo grande

Sea \(Y=N^{1/10}\) y sea

\[
 s=s_q=\prod_{p\le Y,\ p\ \mathrm{primo}}p^{v_p(Q)}.
\]

Conservamos los primos con \(s\le q^{1/9}\). Todo carácter fuera de \(L_s\) tiene en su orden algún factor primo mayor que Y. En particular el orden supera Y. No se asegura la recíproca. Las sumas reales que estudiaremos son

\[
 V_q=\sum_{\chi\notin L_s}u_\chi,\quad T_q=\sum_{\chi\notin L_s}v_\chi,
 \quad U_q=s i_s/Q,\quad Z_q=s k_s/Q.
\]
\[
 V_q=a-U_q,\qquad T_q=b-Z_q.                                      \tag{1}
\]

Las sumas son reales por estabilidad bajo conjugación.

**Proposición 1.** La fracción de primos conservados es al menos \(1/10-o(1)\) en cada ventana. Es válida también la misma cota relativa dentro de \(q\equiv1\pmod W\), donde W vale 1 o es el producto de los primos hasta \(\sqrt{\log\log N}\).

**Prueba.** Llamemos \(\mathcal P\) al conjunto de primos de la ventana en esa progresión antes del corte. Se tiene \(W=(\log N)^{o(1)}\). Por Bombieri–Vinogradov [1] en su versión para la cuenta de primos, \(|\mathcal P|\sim (\mathrm{Li}(N)-\mathrm{Li}(N/2))/\varphi(W)\). Demostraremos que

\[
\frac1{|\mathcal P|}\sum_{q\in\mathcal P}\log s_q=(1/10+o(1))\log N.
\]

Desarrollamos \(\log s_q\) en potencias \(p^j\mid q-1\) con \(p\le Y\), cada una con peso \(\log p\). Para \(p^j\le N^{1/3}\) el módulo es \([W,p^j]\le W N^{1/3}\), por debajo del nivel de Bombieri–Vinogradov. Para W libre de cuadrados, al formar estos mínimos comunes múltiplos sólo se repite el módulo W, a lo sumo \(1+\log_2 W\) veces. Los pesos están acotados por \(\log N\). Por tanto el error total tras promediar es \(o(1)\), tomando por ejemplo potencia de ahorro 6 en [1]. Para las potencias mayores, contamos todos los enteros \(q-1\) divisibles por ellas. La suma es \(O(N^{2/3}Y\log N)\), sumando una serie geométrica por primo. Es despreciable tras dividir por \(|\mathcal P|\).

El término principal medio es así la suma de \((\log p)\varphi(W)/\varphi([W,p^j])\). Se puede prolongar hasta todos los j porque la cola cuesta \(O(\varphi(W)Y N^{-1/3}\log N)\). Para \(p\nmid W\) la suma de los cocientes en j es \(p/(p-1)^2\) y para \(p\mid W\) es \(p/(p-1)\). El cambio en los primos de W cuesta \(O(\log W)\). Por el teorema de los números primos y sumación parcial, \(\sum_{p\le Y}(\log p)/p\sim\log Y\). Esto da la media afirmada.

Cada primo descartado cuesta más que \(\log(N/2)/9\). La proporción descartada es a lo sumo \(9/10+o(1)\), lo que prueba la proposición. Se pueden usar exponentes \(0<\eta<\gamma<1/8\) en lugar de \(1/10,1/9\), con fracción \(1-\eta/\gamma-o(1)\) y ajustando la criba siguiente.

## 3. La contribución que se ha quitado

**Proposición 2.** Uniformemente en los primos conservados y en toda clase lateral B de \(H_s\),

\[
 \frac sQ\#\{n\in P:x_n\in B\}\ll \frac1{\log q},\qquad
 \frac sQ\#\{n\in C:x_n\in B\}=\frac12+O(1/\log q).
                                                                  \tag{2}
\]

**Prueba.** Para todo carácter no principal y todo módulo impar \(r\le q^{1/64}\), tenemos

\[
\left|\sum_{2\le n\le q-3,\ 2\mid n,\ r\mid n+1}\chi(-n!)\right|\ll q^{7/8}.
\]

Recordamos la prueba. Se promedian desplazamientos de \(2rh\) con \(1\le h\le H=\lfloor q^{1/4}/\sqrt r\rfloor\), incurriendo en \(O(H)\) en los bordes. Los productos de los factores desplazados son \(B_h(x)=\prod_{i=1}^{2rh}(x+i)\). Se usa Cauchy sobre la progresión de longitud \(O(q/r)\), extendiendo a todo el cuerpo la suma de cuadrados de \(\sum_h\chi(B_h(x))\). La diagonal cuesta a lo sumo Hq. Para \(h>k\) se cancelan los factores de \(B_k\), con error a lo sumo \(2rk\) por sus ceros. Sobre el producto restante de factores lineales distintos la cota de Weil [2] da \(O(rH\sqrt q)\). Se obtiene \(O(H+\sqrt{(q/r)(q/H+rH\sqrt q)})\), suficiente.

Por ortogonalidad en \(L_s\), el número de índices pares con \(x_n\in B\) y \(r\mid n+1\) es, pues,

\[
 \frac{q}{2rs}+O(q^{7/8}).
\]

El error es uniforme porque el indicador de la clase lateral usa s coeficientes de módulo \(1/s\). Para r igual a 1, tras multiplicar por \(s/Q\) el error es \(O(q^{-1/72})\).

Para el grupo P usamos una criba superior. Sean \(z=\lfloor q^{1/512}\rfloor\), D los impares libres de cuadrados hasta z, y \(G=\sum_{m\in D}1/\varphi(m)\gg\log z\). La última cota se obtiene escribiendo los enteros impares como un número libre de cuadrados multiplicado por un cuadrado y comparando la suma armónica con \((\sum j^{-2})\sum_{m\in D}1/m\). Ponemos

\[
 y_m=\mu(m)/(G\varphi(m)),\qquad
 \lambda_d=d\sum_{m\in D,\ d\mid m}\mu(m/d)y_m.
\]

Aquí \(\mu\) denota la función de Möbius. Por inversión, \(\lambda_1=1\), \(|\lambda_d|\le d\) y
\(\sum_{d,e\in D}\lambda_d\lambda_e/[d,e]=\sum_{m\in D}\varphi(m)y_m^2=1/G\), usando \(\sum_{m\mid n}\varphi(m)=n\) para el máximo común divisor de d y e. El peso \((\sum_{d\mid n+1,\ d\in D}\lambda_d)^2\) vale uno en los primos mayores que z. Al expandirlo dentro de B, con \([d,e]\le z^2\), queda la cota

\[
 \#\{n\in P:x_n\in B\}\le z+\frac{q}{2sG}+O(z^4q^{7/8}).
\]

Como \(7/8+4/512+1/9<1\), esto da la primera desigualdad de (2). Restando del total se obtiene la segunda.

**Corolario que usa el valor exacto.** Para todo q conservado suficientemente grande,

\[
 a>0\iff V_q>0,\qquad b>0\iff T_q>0,\qquad
 a=\lfloor V_q+1/2\rfloor,\quad b=\lceil T_q\rceil .
\]

En efecto, \(0\le U_q<1/2\) y \(0< Z_q<1\). Con \(x_+=\max(x,0)\) se tiene uniformemente

\[
 (1/2-o(1))ab\le (V_q)_+(T_q)_+\le ab.                            \tag{3}
\]

Si ambos recuentos son positivos, se usa \(a-U_q\ge(1-o(1))a\) y \(b-Z_q\ge(1/2-o(1))b\). Si alguno es cero, el producto de las partes positivas es cero. Este paso recupera el valor exacto usando sólo el conjunto de caracteres de orden elevado indicado. No proporciona todavía abundancia de signos positivos.

## 4. Qué falta para controlar el resto anterior

Llamemos \(\mathcal Q\) a la familia conservada en la progresión con W producto de primos de la sección 2. Para N suficientemente grande todos los divisores primos de W dividen s. Podemos volver a seleccionar en esta familia un primo común \(d=d_N\mid W\) con \(d\to\infty\) para el que

\[
 D^*=\sum_{q\in\mathcal Q}\frac{d^2i_d k_d}{Q^2}
 \sim \sum_{q\in\mathcal Q}\frac{IK}{Q^2}
 \asymp\frac{|\mathcal Q|}{\log N}=N^{1-o(1)},\qquad
 \sum_{q\in\mathcal Q}d i_d/Q\sim\sum_{q\in\mathcal Q}I/Q.             \tag{4}
\]

El primo d se elige tras el corte y puede diferir del elegido en la nota anterior. Para justificarlo, por (2) la distribución de los índices de P entre las s clases de \(H_s\) asigna a cada una masa \(O(1/s)\) al normalizar por I. Lo mismo vale para C al normalizar por K. Por Parseval en el cociente, la suma de cuadrados de los coeficientes normalizados \(Q u_\chi/I\) en \(L_s\) es \(O(1)\), y análogamente para C. Para primos distintos \(p\mid W\) los conjuntos \(L_p\) sin el carácter principal son disjuntos. Por Cauchy,

\[
 \sum_{p\mid W,\ p\ \mathrm{primo}}\frac{1}{p}
 \left(\left|\frac{p i_p}{I}-1\right|^2+
       \left|\frac{p k_p}{K}-1\right|^2\right)\ll1 .
\]

Se promedia en q. De los primos de W se retira el tramo inicial hasta alcanzar la mitad de la suma de sus recíprocos. La suma restante diverge al crecer N y el menor primo restante tiende a infinito. Eligiendo d por promedio ponderado en ese tramo, ambas desviaciones cuadráticas medias tienden a cero. Cauchy aplicado al producto de ambas desviaciones y los tamaños uniformes de I y K dan (4).

Sea \(R^*=\sum_{q\in\mathcal Q}ab-D^*\). Por (3),

\[
 (1/2-o(1))(D^*+R^*)\le
 \sum_{q\in\mathcal Q}(V_q)_+(T_q)_+\le D^*+R^*.
\]

Una cota inferior de orden \(D^*\) para el centro impediría la cancelación casi total. El criterio sólo usa signos y tamaños de sumas de orden alto. Aún es una condición pendiente.

## 5. Otra vía para refutar sin necesitar el segundo grupo

Cuando W vale 1 tomamos d igual a 1. Para la progresión de la sección 4 usamos el d seleccionado allí. En ambos casos \(d\mid s\). Agrupamos los caracteres fuera de \(L_s\) en clases laterales B de \(L_d\) dentro del grupo de caracteres. Ponemos

\[
 B_q(B)=\sum_{\chi\in B}u_\chi,\quad
 \Delta_q=\sum_B |B_q(B)|^2,\quad
 R_q^{\rm cruz}=\sum_{B\ne B'}B_q(B)\overline{B_q(B')}.
\]

La última suma se toma sobre pares ordenados y es real. Se tiene \(V_q^2=\Delta_q+R_q^{\rm cruz}\). El término cruzado de esta sección es distinto del resto mixto anterior.

Sea \(f(x)=\#\{n\in P:x_n=x\}\). Para una clase lateral C de \(H_s\) contenida en \(H_d\) sea \(c_C=\sum_{x\in C}f(x)\). Por ortogonalidad,

\[
 \Delta_q=\frac dQ\sum_{x\in H_d}f(x)^2
            -\frac{ds}{Q^2}\sum_{C\subset H_d}c_C^2.                 \tag{5}
\]

En efecto, para cada representante \(\chi\) de una clase de \(L_d\), su suma de bloque es \((d/Q)\sum_{x\in H_d} f(x)\chi(x)\). Los representantes de todas las clases dan una vez cada carácter de \(H_d\). El primer término es su energía por Parseval. Los bloques excluidos, dentro de \(L_s\), son los caracteres del cociente \(H_d/H_s\), lo que da el segundo término.

Como \(f(x)^2\ge f(x)\), \(\sum c_C=i_d\) y \(\max c_C\ll Q/(s\log q)\) por (2), obtenemos la cota incondicional

\[
 \Delta_q\ge(1-O(1/\log q))\frac{d i_d}{Q},\qquad
 \Delta=\sum_{q\in\mathcal Q}\Delta_q\gg\frac{|\mathcal Q|}{\log N}. \tag{6}
\]

Para W igual a 1 se entiende por \(\mathcal Q\) toda la familia conservada. La prueba de (6) usa entonces \(i_1=I\). En la otra familia usa (4).

**Una corrección que detecta el borrado.** Sean \(R=\sum_q R_q^{\rm cruz}\) y \(B_0=\sum_q U_q^2\), con las mismas restricciones. Entonces

\[
 B_0\ll\Delta/\log N,\quad
 \boxed{\Delta+R-B_0=\sum_q a(a-2U_q)=(1+O(1/\log N))\sum_q a^2.}    \tag{7}
\]

Se sigue de (1), (2) y de que cada a es un entero no negativo. Si se borran todos los índices de P con valor 1 de \(x_n\) y se recalculan las cantidades, el lado izquierdo de (7) pasa a ser exactamente cero. La diagonal sola puede seguir siendo grande.

Sea \(A(x)\) el número de compuestos menores que x divisores de algún factorial más uno. Por Wilson cada acierto de P produce \((n+1)q\mid n!+1\), con \(n+1<q\). Son productos distintos al variar el índice o el primo mayor. En particular

\[
 \Delta+R-B_0\le \sum_q a^2\le\left(\sum_q a\right)^2\le A(N^2)^2.
\]

Bastaría probar \(\Delta+R-B_0\ge N^{2/499-o(1)}\) en una sucesión ilimitada para que el exponente superior de A fuera al menos \(1/998>0{,}001\). Si \(R\ge-(1-\delta)\Delta\) para alguna constante \(\delta>0\) en infinitas escalas, (6) y (7) darían un exponente al menos \(1/4\). A la inversa, si ese exponente fuera menor que \(1/998\), necesariamente existiría \(\varepsilon>0\) tal que

\[
 R=-\Delta+B_0+O(N^{2/499-\varepsilon})
\]

para todo N grande. La prueba de (6) no impide esta última cancelación. El criterio (7) permitiría refutar directamente sin demostrar una cota para \(D^*+R^*\).

## 6. Comprobaciones finitas

Se calcularon las sumas por las identidades enteras (1) y (5). En una submuestra de 338 filas también se evaluaron todos los caracteres mediante la transformada discreta de Fourier. La discrepancia absoluta máxima en V, T y la diagonal fue inferior a \(7\cdot10^{-15}\). Las comprobaciones de signos usan los numeradores enteros en los casos certificados por los límites de U y Z.

**Familia principal.** En las ocho ventanas desde \(2^{10}<q\le2^{11}\) hasta \(2^{17}<q\le2^{18}\) se aplicaron literalmente \(Y=N^{1/10}\), \(s\le q^{1/9}\), con W y d iguales a 1. En los 6569 primos conservados se verificó \(2s i_s<Q\) y \(0<s k_s<Q\). Se encontraron 206 primos mixtos y 264 parejas. En estas escalas Y es pequeño y el ensayo siguiente permite aislar órdenes mucho mayores.

**Dos órdenes elevados.** Sólo para este experimento se seleccionan primos \(q=2p+1\) con p primo, \(2^{10}<q\le2^{21}\), y se usa \(s=d=2\). Los únicos órdenes que quedan son p y \(2p\). No se supone que haya infinitos primos de esta forma. Hubo 8025 primos en la muestra, 199 mixtos y 260 parejas. Los signos recuperaron todos los casos, sin falsos positivos. No se suman los recuentos de muestras que se solapan.

| N | Primos en la ventana | \(\Delta\) | R | \(B_0\) | \(\Delta+R-B_0\) | R tras borrar aciertos de P |
|---:|---:|---:|---:|---:|---:|---:|
| \(2^{18}\) | 630 | 56,879 | 5,077 | 5,139 | 56,816 | −51,739 |
| \(2^{19}\) | 1091 | 92,706 | −10,894 | 7,879 | 73,932 | −84,826 |
| \(2^{20}\) | 1938 | 155,502 | 13,355 | 12,478 | 156,379 | −143,023 |
| \(2^{21}\) | 3558 | 270,360 | 1,554 | 20,548 | 251,365 | −249,812 |

En la última fila la diagonal tras borrar es 270,359 y la corrección pasa a 20,548 aproximadamente. La diferencia corregida se anula exactamente por (7). Este control usa listas recortadas, no otra sucesión de factoriales.

**Contraste con la progresión anterior.** Se tomaron además los 3232 primos \(q\equiv1\pmod{210}\) del intervalo \((2^{10},2^{21}]\), con d igual a 210 y s la parte de Q formada por potencias de 2, 3, 5 y 7. Esta prueba adicional no exige \(s\le q^{1/9}\). En tres filas falló la detección conjunta por signos, para los primos 29 401, 864 361 y 1 720 321. En los tres casos \(s=Q\), por lo que la suma de caracteres restantes está vacía aunque \(a=b=1\). En la última ventana, al imponer el corte experimental \(s^2\le q\), los 847 primos aceptados verificaron las dos desigualdades sobre U y Z. Se detectaron 20 primos mixtos. No se atribuye al corte experimental una garantía asintótica.

## Referencias

1. [Bombieri prime number theorem, Encyclopedia of Mathematics](https://encyclopediaofmath.org/wiki/Bombieri_prime_number_theorem). Estimación media para la cuenta de primos en progresiones, fórmula (1).
2. [Cota de Weil para caracteres multiplicativos, teorema 5](https://page.mi.fu-berlin.de/szabo/PDF/SubgraphsPNG.pdf#page=35). Se emplea con un producto de factores lineales distintos.

El paquete ORDEN_ALTO_1073_sources.zip contiene los programas, los recuentos y las instrucciones. Las pruebas asintóticas no dependen de las tablas experimentales.
