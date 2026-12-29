# Erdős 1073 · Cómo separar el exceso del sesgo de los pesos

Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026  
OpenAI GPT-6 (Codex) desarrolló los argumentos, redactó la nota y ejecutó las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Dos anchuras cancelan algebraicamente el sesgo de la ecuación (6) de CRUZADOS_1073.md. El error agregado restante es de orden a lo sumo \(N^{-1/6+o(1)}\) para el déficit \(D=\lfloor N^{1/8}\rfloor\). Tres anchuras permiten la recuperación exacta en una familia que contiene al menos el 18,6 % de los primos de cada ventana suficientemente grande. Es una proporción de aplicabilidad de la fórmula. La frecuencia de aciertos sigue abierta.

## 1. Qué se cuenta

Sea \(N=2^k\). Para cada primo \(N/2<q\le N\), sean
\[
 Q=q-1,\qquad s=\prod_{\ell\le N^{1/10},\ \ell\text{ primo}}\ell^{v_\ell(Q)},
 \qquad h=Q/s.
\]
Se conservan los primos con \(s\le q^{1/9}\), que forman \(\mathcal Q_N\). Se usa el grupo \(G=\mathbb F_q^\times\) y su subgrupo H de tamaño h. Tomamos los índices \(n=p-1\), con p primo impar menor que q, y escribimos
\[
 x_n=-n!\bmod q,\quad f(x)=\#\{n:x_n=x\},\quad
 I=\sum_x f(x)=\pi(q)-2,\quad i=\sum_{x\in H} f(x),\quad
 a_q=f(1),\quad C_N=\sum_{q\in\mathcal Q_N}a_q.
\]
Si \(x_n=1\), por Wilson también \(p\mid n!+1\). Los productos \(pq<N^2\) son distintos por factorización única, ya que \(p<q\). Por tanto \(C_N\le A(N^2)\), donde A cuenta los compuestos por debajo del argumento que dividen algún factorial más uno. Para obtener un exponente superior de crecimiento de A mayor que 0,001 basta demostrar \(C_N\ge N^{1/499-o(1)}\) en una sucesión no acotada. Esta condición es suficiente y puede ser más exigente que el objetivo original.

## 2. Identidad exacta para el exceso de un mismo índice

Usamos sólo la parte en que cada índice se empareja consigo mismo. Para \(L\ge0\), definimos
\[
 K_L(z)=\left|\sum_{m=0}^{L-1}z^m\right|^2,\qquad
 P_L(r)=\frac1{\varphi(r)}\sum_{\operatorname{ord}(z)=r}K_L(z).
\]
La suma recorre raíces complejas primitivas. Si \(r_x\) es el orden de x en G, la media de \(K_L(\lambda(x))\) sobre generadores del grupo dual es \(P_L(r_x)\), por sobreyectividad de la reducción de unidades de Q a \(r_x\). Con \(g_n(y)=\mathbf1_{y=x_n}-h^{-1}\mathbf1_{y\in x_nH}\), Parseval aplicado a cada índice da la misma cantidad que en la sección 5 de CRUZADOS_1073.md,
\[
 \overline W_L^{(1)}=\frac1{QL}\sum_n\sum_y g_n(y)^2 P_L(r_y)\qquad (L>0).
\]
En efecto, la transformada normalizada de \(g_n\) vale \(\chi(x_n)/Q\) salvo en los caracteres triviales sobre H, donde vale cero. Sumar L caracteres consecutivos multiplica el término de y por una suma geométrica. La ortogonalidad al sumar sobre los inicios de los intervalos da la expresión indicada.

Para \(0\le j<h\), \(h>2\), ponemos
\[
 \gamma=1-2/h,\quad D_1=(1-1/h)I/Q,\quad
 X_q(j)=\overline W_{Q-j}^{(1)}-i/h^2,\quad
 B_q(j)=\frac{j}{Q-j}(D_1-i/h^2).
\]
El exceso y su normalización son
\[
 E_q(j)=X_q(j)-B_q(j),\qquad T_q(j)=\frac{Q-j}{\gamma}E_q(j).
\]
El subíndice N en X, B o E indicará suma sobre \(\mathcal Q_N\).

**Identidad fundamental.**
\[
 T_q(j)=\frac1Q\sum_x f(x)\big(P_{Q-j}(r_x)-j\big)
       =(Q-2j)a_q+\frac1Q\sum_x f(x)\big(P_j(r_x)-j\big). \tag{1}
\]
En particular \(T_q(0)=Qa_q\). Para probarla, se expande
\(g_n(y)^2=\gamma\mathbf1_{y=x_n}+h^{-2}\mathbf1_{y\in x_nH}\).
En cada clase lateral la suma de \(P_j\) vale \(hj\), pues todos los exponentes no nulos del núcleo tienen módulo menor que h. Además \(P_{Q-j}(r)-P_j(r)=Q(Q-2j)\mathbf1_{r=1}\) para \(r\mid Q\), por la suma geométrica completa. Así,
\[
 (Q-j)\overline W_{Q-j}^{(1)}
 =\frac\gamma Q\sum_x f(x)P_{Q-j}(r_x)+\frac{jI}{Qh}+\frac{(Q-2j)i}{h^2}.
\]
Al restar las dos correcciones se obtiene (1).

## 3. Una cota más fuerte para los residuos distintos de uno

Para cada divisor r de Q sea \(M_q(r)=\sum_{x^r=1}f(x)\). Se tiene
\[
 M_q(r)\ll q^{2/3}r^{1/3}. \tag{2}
\]
Ordenamos los índices que contribuyen a \(M_q(r)\). Dos consecutivos separados por t fuerzan al primero a ser raíz de
\[
 \left(\prod_{m=1}^t (Z+m)\right)^r-1
\]
en el cuerpo de q elementos. Es un polinomio mónico de grado tr. Para \(t\le L\) hay en total \(O(rL^2)\) huecos y para \(t>L\) como máximo \(q/L\). Añadiendo el primer índice y eligiendo \(L=\lfloor(q/r)^{1/3}\rfloor\) resulta (2). El argumento cuenta conjuntamente todas las raíces de orden divisor de r.

Para \(r>1\) y \(j\ge1\),
\[
 |P_j(r)-j|\ll j\tau(r)^2\min(1,j/r). \tag{3}
\]
Si \(r\le j\), reducimos j módulo r en la suma geométrica. Al sumar el cuadrado sobre todas las raíces de orden divisor de r obtenemos \(r(j\bmod r)\), de donde \(P_j(r)\le r^2/\varphi(r)\). Si \(r>j\), usamos
\[
 P_j(r)=j+\frac2{\varphi(r)}\sum_{m=1}^{j-1}(j-m)c_r(m),
 \qquad c_r(m)=\sum_{b\mid(r,m)}b\mu(r/b).
\]
La identidad para las sumas de Ramanujan se deduce por inversión de Möbius. Así \(\sum_{1\le m<j}|c_r(m)|\le j\tau(r)\) y \(r/\varphi(r)\le\tau(r)\).

Sea \(E_q^\circ(j)\) el exceso al retirar los aciertos y recalcular I e i. Entonces, uniformemente para \(1\le j<h\) en nuestra familia y N grande,
\[
 E_q(j)=c_q^*(j)a_q+E_q^\circ(j),\qquad
 c_q^*(j)=\gamma\frac{(Q-j)^2-j}{Q(Q-j)},\qquad
 |E_q^\circ(j)|\ll j^{4/3}q^{-4/3+o(1)}. \tag{4}
\]
En efecto, \(P_{Q-j}(1)=(Q-j)^2\). Para el resto se agrupa por orden exacto r y se acota su multiplicidad por (2). Por (3), cada grupo aporta a la suma sin normalizar a lo sumo
\(q^{2/3+o(1)}j r^{1/3}\min(1,j/r)\le q^{2/3+o(1)}j^{4/3}\).
Hay \(q^{o(1)}\) divisores y \(Q-j\gg q\) porque \(s\ge2\).

Por tanto, si \(j\ll N^\theta\) con \(0<\theta<1/4\),
\[
 \sum_q\frac{E_q(j)}{c_q^*(j)}
 = C_N+O\big(N^{(4\theta-1)/3+o(1)}\big). \tag{5}
\]
Aquí y en adelante se suma sobre los primos conservados. Para D el error pasa de la escala \(N^{-1/12+o(1)}\) de la nota previa a \(N^{-1/6+o(1)}\), manteniendo el coeficiente exacto de cada acierto. En particular, el redondeo de (5) es exacto para N suficientemente grande. La cota asintótica no especifica un umbral efectivo.

## 4. Dos anchuras eliminan el sesgo

Para \(2D<h\) formemos
\[
 Z_q=\frac{Q\,[2(Q-D)X_q(D)-(Q-2D)X_q(2D)]}{\gamma(Q^2-2D^2)}.
\]
La corrección \(i/h^2\) ya está en X. No hay que evaluar \(B_q\) en esta combinación, pues \((Q-j)B_q(j)\) es lineal en j y pasa por cero. En consecuencia
\[
 Z_q=\frac{Q[2T_q(D)-T_q(2D)]}{Q^2-2D^2},\qquad
 \boxed{\displaystyle\sum_q Z_q=C_N+O(N^{-1/6+o(1)})}. \tag{6}
\]
El coeficiente de \(a_q\) es exactamente uno al sustituir (4). Si se borran los aciertos, la suma restante es precisamente el error de (6). Todos los cálculos emplean déficits positivos.

**Criterio en forma de cociente.** Por la sección 6 hay \(\gg N/\log N\) primos conservados. Como \(I\sim q/\log q\) y \(i/h^2\le I/h^2\ll N^{-7/9}\), obtenemos
\[
 B=B_N(D)\asymp N^{1/8}/\log^2 N,\qquad
 B_N(2D)=(2+O(D/N))B.
\]
Por (4), para \(j=D,2D\) se tiene \(E_N(j)=C_N+O(N^{-7/8} C_N+N^{-1/6+o(1)})\). Aquí se usa \(h\gg N^{8/9}\). Dividiendo, para N grande,
\[
 2-\frac{X_N(2D)}{X_N(D)}
 =\frac{C_N}{C_N+B}+O(N^{-7/24+o(1)}). \tag{7}
\]
En particular, si en infinitas escalas
\[
 2-\frac{X_N(2D)}{X_N(D)}\ge N^{-1/8+1/499-o(1)}, \tag{8}
\]
se sigue \(C_N\ge N^{1/499-o(1)}\). Una separación positiva constante daría incluso un exponente superior de A de al menos \(1/16\). La estimación (7) cuantifica lo que se necesitaría para (8). No prueba que la separación se produzca.

## 5. Reconstrucción exacta sin usar el déficit cero

Sea \(\delta^2T(j)=T(j+1)-2T(j)+T(j-1)\). Por (1) y la expansión en sumas de Ramanujan,
\[
 \delta^2 T_q(j)=\frac2Q\sum_x f(x)\frac{c_{r_x}(j)}{\varphi(r_x)}
 \quad (1\le j<h-1).
\]
Depende sólo de \((j,Q)\), pues \(r_x\mid Q\). Para \(1\le j\le D\) elegimos \(b_j>D\) con \((b_j,Q)=(j,Q)\), repitiendo el representante si el máximo común divisor es el mismo. Podemos exigir \(b_j\ll D\log N\). En efecto, para \(g=(j,Q)\) basta \(b_j=gP\) con P un primo mayor que \(D/g\) que no divida Q. Existe tal primo hasta \(C(D/g+\log N)\) para una constante C grande, pues por el teorema de los números primos la suma de los logaritmos de los primos en ese intervalo excede \(\log Q\). En particular \(b_j+1<h\) para N grande.

Telescopando las segundas diferencias con peso j,
\[
 Qa_q=(D+1)T_q(D)-DT_q(D+1)+\sum_{j=1}^D j\,\delta^2 T_q(b_j). \tag{9}
\]
Se necesitan a lo sumo \(2+3\tau(Q)\) valores con déficits entre D y \(O(D\log N)\). La fórmula no usa el valor en cero. Los datos de entrada contienen, naturalmente, la información del residuo buscado.

## 6. Tres valores exactos en una familia de densidad positiva

Sea \(d=s\lfloor D/s\rfloor\), de modo que \(d\sim D\) uniformemente en la familia. Suponemos \(d\ge1\) y que el menor factor primo de h supera \(3d\). Entonces
\[
 \boxed{Qa_q=3T_q(d)-3T_q(2d)+T_q(3d)}. \tag{10}
\]
En efecto, para cualquier \(r\mid Q\) escribimos \(r=et\) con \(e\mid s\), \(t\mid h\). Son coprimos. Para \(j=d,2d,3d\) y \(1\le m<j\), \((m,t)=1\), por lo que \(c_r(m)=c_e(m)\mu(t)\) por multiplicatividad. Así
\[
 P_j(r)-j=\frac{\mu(t)}{\varphi(t)}(P_j(e)-j)
 =\frac{\mu(t)}{\varphi(t)}\big(j^2\mathbf1_{e=1}-j\big).
\]
La última igualdad usa \(e\mid j\). Por (1), los valores de T en \(0,d,2d,3d\) coinciden con los de un mismo polinomio de grado a lo sumo dos cuyo término constante es \(Qa_q\). Su tercera diferencia se anula y da (10). También se puede reemplazar \(T_q(j)\) en (10) por \((Q-j)X_q(j)/\gamma\), porque la corrección lineal desaparece.

**Proporción demostrable.** Elegimos q al azar, uniformemente entre todos los primos de la ventana, antes del corte. Definimos
\[
 y=N^{1/15},\quad z=3N^{1/8},\quad
 M=\#\{\ell\text{ primo}:y<\ell\le z,\ \ell\mid Q\},\qquad
 S=\sum_{\ell\le y,\ \ell\text{ primo}}\frac{v_\ell(Q)\log\ell}{\log N},
 \quad b=\frac{\log(N/2)}{9\log N}.
\]
Si \(M=0\) y \(S\le b\), entonces \(s\le (N/2)^{1/9}\), y todos los primos que dividen h son mayores que \(3D\). Por tanto (10) se aplica para N grande. Ponemos \(u=\log(15/8)\). Se tiene
\[
 \mathbb E\binom Mj=\frac{u^j}{j!}+o(1)\quad(0\le j\le3),\qquad
 \mathbb E\left[S\binom Mj\right]=\frac1{15}\frac{u^j}{j!}+o(1)\quad(0\le j\le2). \tag{11}
\]
Detallamos la justificación para evitar una hipótesis de independencia. Expandimos S como suma sobre potencias \(\ell^v\mid Q\), con peso \(\log\ell/\log N\) por potencia. Las que superan \(N^{1/6}\) aportan en media \(O(yN^{-1/6}\log N)=o(1)\), pues basta contar los múltiplos enteros de cada potencia y sumar una cola geométrica. Además M está acotado por 15. Los productos de hasta tres primos diferentes de \((y,z]\) dan módulos de tamaño a lo sumo \(27N^{3/8}\). Para los momentos mixtos el módulo es una potencia truncada por hasta dos primos de dicho intervalo y vale a lo sumo \(9N^{5/12}\). Cada módulo tiene descomposición única en la suma correspondiente. Los pesos son acotados.

El teorema de Bombieri–Vinogradov, aplicado en los dos extremos de la ventana a la clase 1, permite reemplazar la probabilidad de divisibilidad por cada módulo m por \(1/\varphi(m)\) con error agregado \(o(1)\), usando como normalización principal \(\mathrm{Li}(N)-\mathrm{Li}(N/2)\). Los términos principales se separan por coprimalidad. Por el teorema de los números primos y sumación parcial,
\[
 \sum_{y<\ell\le z}\frac1{\ell-1}=u+o(1),\qquad
 \sum_{\ell\le y}\frac{\log\ell}{(\ell-1)\log N}=\frac1{15}+o(1)
\]
con sumas sobre primos. En la primera suma las repeticiones en potencias de la suma cuestan \(o(1)\) porque \(\sum_{\ell>y}(\ell-1)^{-2}=o(1)\). En la segunda, añadir las potencias de exponente al menos dos con peso \((\log\ell)/(\varphi(\ell^v)\log N)\) cuesta \(O(1/\log N)\). Se obtiene (11).

Por las desigualdades truncadas de inclusión y exclusión,
\[
 1-M+\binom M2-\binom M3\le\mathbf1_{M=0}\le1-M+\binom M2.
\]
Restando una cota superior para la probabilidad de \(M=0,S>b\) mediante Markov,
\[
 \begin{aligned}
 \Pr(M=0,S\le b)
 &\ge \mathbb E\left[1-M+\binom M2-\binom M3\right]
 -b^{-1}\mathbb E\left[S\left(1-M+\binom M2\right)\right]\\
 &\ge 1-u+u^2/2-u^3/6-\tfrac35(1-u+u^2/2)-o(1)\\
 &=0{,}1861873077\ldots-o(1).
 \end{aligned}
\]
Esto da el 18,6 % anunciado. La selección usa sólo la factorización de \(q-1\). No impone que \(a_q\) sea positivo.

## 7. Comprobaciones y límite del resultado

Se recalcularon los órdenes de \(-n!\) en la familia principal con ordenes.cpp. Los valores de I, i y a derivados de las multiplicidades se contrastaron con bloques.tsv. Las evaluaciones de los núcleos usan la expansión en divisores para la longitud larga \(Q-j\). La fórmula (9) se verificó con aritmética racional sobre 6569 primos de ocho ventanas y recuperó 630 aciertos. Se necesitaron a lo sumo nueve valores de T por primo. La fórmula (10) se aplicó a 3366 de esos primos con 323 aciertos. Tras retirar los aciertos las dos reconstrucciones exactas dieron cero en todos sus casos. Para los 1677 primos contrastados con la transformada rápida de Fourier anterior, el máximo error absoluto entre X y la referencia, incluyendo el control recortado, fue inferior a \(2{,}3\cdot10^{-16}\).

Además, nucleos_fft.py evaluó directamente los núcleos largos de ambas anchuras mediante transformada rápida de Fourier y sumó sobre las clases laterales. El error absoluto máximo frente al cálculo racional en 6708 comparaciones, con y sin recorte, fue inferior a \(10^{-15}\). Esta segunda evaluación evita la fórmula del núcleo corto y emplea los mismos histogramas de órdenes.

| N | Primos seleccionados | Aciertos | Suma de Z | Suma de Z tras retirar aciertos | Cociente de (7) antes de restarlo de 2 | Cociente tras retirar aciertos |
|---:|---:|---:|---:|---:|---:|---:|
| \(2^{11}\) | 71 | 12 | 12,000040707 | 0,000040707 | 0,999997454 | 2,000171273 |
| \(2^{14}\) | 440 | 61 | 61,000007549 | 0,000007549 | 0,999967632 | 1,999975335 |
| \(2^{16}\) | 769 | 73 | 73,000001216 | 0,000001216 | 1,000007625 | 1,999998577 |
| \(2^{18}\) | 2694 | 224 | 224,000000218 | 0,000000218 | 1,000001729 | 2,000002023 |

En la última ventana, \(X_N(D)=223{,}995607899\), \(B_N(D)=0{,}005166463\) y \(E_N(D)=223{,}990441436\). Recalculando tras retirar todos los aciertos el exceso es \(-0{,}000000082\). Los decimales están redondeados y los datos completos figuran en los TSV.

Las mediciones proceden de los mismos factoriales, incluido el orden uno cuando aparece. La verificación comprueba las identidades y el tratamiento del sesgo. No representa una segunda fuente de aciertos. El control recortado tampoco constituye una sucesión alternativa de factoriales.

**Obstáculo preciso.** La positividad de las medias cuadráticas por separado es compatible con el control recortado. El signo de la combinación de dos anchuras necesita información aritmética adicional. El objetivo aún abierto es probar (8), o una cota de potencia para el exceso de (5), en infinitas ventanas. Ninguno de los límites de error ni la densidad de la sección 6 prueban esa afirmación.

## Referencias

- CRUZADOS_1073.md, sección 5, y ORDEN_ALTO_1073.md, del proyecto. Se incluyen en el paquete reproducible.
- [Encyclopedia of Mathematics, Bombieri prime number theorem](https://encyclopediaofmath.org/wiki/Bombieri_prime_number_theorem). Se usa el teorema de distribución media en progresiones, en la forma para la cuenta de primos.
- [Sumas de Ramanujan e inversión de Möbius](https://ltoth.ttk.pte.hu/Ramanujan07.pdf). La identidad usada en (3) se obtiene también directamente por ortogonalidad.
