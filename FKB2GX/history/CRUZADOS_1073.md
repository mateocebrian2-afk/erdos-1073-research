# Erdős 1073 · Los términos cruzados entre bloques de caracteres

Proyecto de Mateo Cebrián Fraile · 28 de diciembre de 2026  
OpenAI GPT-6 (Codex) elaboró las pruebas, el texto y las comprobaciones. Borrador sin revisión humana independiente. No se reivindica prioridad.

**Resultado parcial.** Al sumar las contribuciones de cada par de índices sobre los bloques, las que vienen de residuos diferentes tienen un efecto negativo controlado. También se acotan familias de parejas de bloques relacionadas por potencias. Para los demás términos se prueba que unos pesos uniformemente próximos a uno pueden producir una cota inferior de potencia incluso sin un solo acierto. Calculamos el sesgo con error total que tiende a cero para la parte procedente de un índice emparejado consigo mismo. La desigualdad necesaria con pesos exactamente iguales a uno queda abierta.

## 1. Notación e hipótesis ya demostradas

Utilizamos ORDEN_ALTO_1073.md, incluida en el archivo adjunto. Para cada primo \(N/2<q\le N\) escribimos \(Q=q-1\). Sea s el mayor divisor de Q formado por primos menores o iguales a \(N^{1/10}\). Se conserva la familia \(\mathcal Q\) con \(s\le q^{1/9}\). En esta nota usamos su versión principal, sin imponer una progresión adicional. Por las proposiciones 1 y 2 de aquella nota,

\[
 |\mathcal Q|\gg N/\log N,\quad h=Q/s,\quad
 \max_C c_C/h\ll 1/\log N.
\]

Aquí \(x_n=-n!\bmod q\) para los índices pares \(2\le n\le q-3\) con \(n+1\) primo. El número de índices es \(I\sim q/\log q\). Sea G el grupo multiplicativo módulo q y H el subgrupo de potencias s-ésimas, de tamaño h. Escribimos

\[
 f(x)=\#\{n:x_n=x\},\quad c_C=\sum_{x\in C} f(x),\quad
 a=f(1),\quad i=c_H,\quad U=i/h.
\]

C recorre las clases laterales de H. Para cada carácter multiplicativo definimos

\[
 B_\chi=Q^{-1}\sum_x f(x)\chi(x)\quad(\chi^s\ne1),
 \qquad B_\chi=0\quad(\chi^s=1).
\]

Los caracteres que se conservan tienen orden superior a \(N^{1/10}\). En la versión principal cada bloque es un carácter. Las sumas en q se omiten cuando se estudia un único primo. Por ortogonalidad,

\[
 \Delta_q=\sum_\chi|B_\chi|^2,\quad
 R_q=\sum_{\chi\ne\psi}B_\chi\overline{B_\psi},\qquad
 \Delta_q+R_q=(a-U)^2.
\]

El total corregido es \(\sum_q(\Delta_q+R_q-U^2)=\sum_q a(a-2U)\). La nota anterior prueba \(\Delta=\sum_q\Delta_q\gg N/\log^2 N\). Por Wilson cada acierto aporta el producto distinto \((n+1)q<N^2\), que divide \(n!+1\). Si \(A(X)\) cuenta los compuestos menores que X que dividen algún factorial más uno, tenemos \(\sum_q a\le A(N^2)\).

## 2. Qué parejas pueden aportar una cancelación negativa

Se expanden los dos factores de cada término cruzado antes de sumar en los caracteres. Sea \(C(x)=xH\) y \(v(x)=\mathbf{1}_{x=1}-\mathbf{1}_{x\in H}/h\). Para una pareja de índices con residuos x e y, la contribución tras sumar sobre todos los caracteres distintos es exactamente

\[
 K(x,y)=v(x)v(y)-\frac{\mathbf{1}_{x=y}}{Q}
                   +\frac{\mathbf{1}_{C(x)=C(y)}}{Qh}.                   \tag{1}
\]

En efecto, la suma sobre todas las parejas, incluida la diagonal, da el producto de los dos v. La diagonal se obtiene por ortogonalidad completa y sustracción de los s caracteres triviales sobre H. Los recuentos se hacen con pares ordenados.

**Proposición 1.** Sean \(E_H=\sum_{x\in H}f(x)^2\), \(E=\sum_x f(x)^2\) y \(G_2=\sum_C c_C^2\). La parte cruzada de residuos distintos es

\[
 R_{\ne}=\frac{i^2-E_H}{h^2}-\frac{2a(i-a)}h+\frac{G_2-E}{Qh}.
\]

En particular
\[
 -2aU\le R_{\ne}\le U^2+G_2/(Qh),\qquad
 |R_{\ne}|\ll\frac{a+I/Q}{\log N}.
\]

Se suman en (1) las parejas con \(x\ne y\). El primer y último términos de la fórmula de \(R_{\ne}\) son no negativos. Para la última cota se usan \(U\ll1/\log N\), \(I/Q\asymp1/\log N\) y \(G_2\le I\max_C c_C\). En particular, si no hay aciertos, esta parte es no negativa. Incluso la suma de los módulos de las contribuciones (1) de residuos distintos admite la misma cota, por la desigualdad triangular. No se afirma que esto valga al tomar módulos antes de sumar en los caracteres.

Para agrupar por bloques de tamaño d como en la nota anterior, se restringe f a \(H_d\), se sustituye Q por \(m=Q/d\) y se conservan h y H cuando \(d\mid s\). La fórmula (1) sigue siendo exacta porque los bloques se identifican con los caracteres de \(H_d\). La cota absoluta con \(I/Q\) en esta nota se usa para d igual a 1.

**Un solo índice en ambos factores.** Denotemos por \(D_1,R_1\) las contribuciones a la diagonal y a los términos cruzados que emparejan cada índice consigo mismo. Entonces

\[
 D_1=(1-1/h)I/Q,\qquad
 D_1+R_1-i/h^2=(1-2/h)a.                                            \tag{2}
\]

Para dos índices diferentes con el mismo residuo x, el término cruzado por pareja es \(v(x)^2-(1-1/h)/Q\). Si x no es 1, este término puede anular casi por completo la diagonal correspondiente. Esto explica por qué no basta acotar las interacciones con residuos distintos.

Por (2) bastaría obtener \(\sum_q(D_1+R_1-i/h^2)\ge N^{1/499-o(1)}\) en infinitas escalas. Es una condición sobre la parte de un mismo índice que da directamente un exponente superior de A de al menos \(1/998\). La identidad por sí sola no prueba esa cota.

## 3. Familias completas de términos cruzados definidas por potencias

Si u es invertible módulo Q y \(\gcd(u-1,h)=1\), ninguna pareja \((\chi,\chi^u)\) con \(\chi^s\ne1\) es diagonal. En efecto la imagen de \(\chi\) en el cociente por los caracteres triviales sobre H tiene orden mayor que uno y divisor de h.

**Proposición 2.** Para cada uno de estos u,

\[
 \sum_{\chi}B_{\chi^u}\overline{B_\chi}
 =\frac1Q\sum_x f(x)f(x^u)-\frac1{Qh}\sum_C c_C c_{C^u}
 \ge -\frac{G_2}{Qh}.
\]

La igualdad se obtiene incluyendo primero todos los caracteres de G y retirando los triviales sobre H. La desigualdad se deduce de Cauchy, ya que las potencias permutan las clases. Si \(\gcd(u-u',h)=1\) para cada par de exponentes elegidos, las familias de parejas son disjuntas. En particular se pueden elegir u congruentes con 1 módulo s y congruentes módulo h con enteros distintos entre 2 y \(\lfloor N^{1/10}\rfloor\), por el teorema chino del resto y la definición de h.

Para cualquier elección de \(k=o(\log N)\) familias disjuntas de este tipo, incluso dependiente de q y de los datos, su contribución negativa total es a lo sumo \(O(kI/(Q\log N))=o(D_1)\) por primo. Cada familia incluye \(Q-s\) parejas. La estimación no cubre todas las parejas de caracteres distintos.

## 4. Qué ocurre si los pesos de todas las parejas se acercan a uno

Esta sección trata el conjunto completo de parejas de la familia principal, con bloques de tamaño 1. Para un carácter generador \(\lambda\) del grupo dual de G y \(1\le L\le Q\), definimos

\[
 W_L(\lambda)=\frac1L\sum_{j\bmod Q}
 \left|\sum_{r=0}^{L-1}B_{\lambda^{j+r}}\right|^2 .
\]

Un término diagonal tiene peso exactamente 1. Una pareja cuya diferencia de exponentes es \(t\bmod Q\), con \(0\le t<Q\), tiene peso

\[
 w_L(t)=\frac{(L-t)_++(L-Q+t)_+}{L}.
\]

En particular \(W_Q=\Delta_q+R_q\). Para \(D=\lfloor N^{1/8}\rfloor\), \(L=Q-D\), \(\beta_q=D/(Q-D)\), todos los pesos se encuentran entre \(1-\beta_q\) y 1, y

\[
 W_{Q-D}=(1-\beta_q)W_Q+\beta_q W_D.                                 \tag{3}
\]

Esto se comprueba directamente en los pesos. La barra sobre W indica el promedio sobre todos los generadores del grupo dual para ese q.

**Proposición 3.** Los pesos se apartan de uno en \(O(N^{-7/8})\), pero se cumple

\[
 \sum_{q\in\mathcal Q}\left(\overline W_{Q-D}-U^2\right)
      \gg \frac{N^{1/8}}{\log^2 N}.
                                                                    \tag{4}
\]

La desigualdad sigue siendo cierta si, después de elegir los primos, retiramos de las listas todos los índices con \(x_n=1\) y recalculamos las cantidades. En esas listas la suma correspondiente con pesos exactamente iguales a uno es cero.

**Demostración.** Sea \(g(x)=f(x)-c_{C(x)}/h\). Sus coeficientes de Fourier normalizados son los B definidos arriba. Por Parseval,

\[
 W_D(\lambda)=\frac1Q\sum_x g(x)^2 F_D(\lambda(x)),\quad
 F_D(z)=\frac1D\left|\sum_{j=0}^{D-1}z^j\right|^2.
\]

El núcleo de Fejér \(F_D\) es no negativo. Para x de orden r, al variar el generador, \(\lambda(x)\) recorre uniformemente las raíces primitivas de orden r. Esto se sigue de la sobreyectividad de la reducción de unidades módulo Q a unidades módulo r, por el teorema chino del resto. Así, con \(c_r(j)\) la suma de Ramanujan,

\[
 \overline{F_D(\lambda(x))}
  =1+2\sum_{j=1}^{D-1}(1-j/D)\frac{c_r(j)}{\varphi(r)}.
\]

Por inversión de Möbius, \(c_r(j)=\sum_{b\mid(r,j)} b\mu(r/b)\). Luego \(\sum_{j<D,j\ge1}|c_r(j)|\le D\tau(r)\), con \(\tau\) el número de divisores. Como \(r/\varphi(r)\le\tau(r)\), la diferencia respecto de uno es a lo sumo \(2D\tau(r)^2/r\).

Para cada residuo x, \(f(x)\ll q^{2/3}\). En efecto, dos índices consecutivos de ese valor con diferencia j obligan al inicial a ser raíz de \(\prod_{k=1}^j(X+k)-1\), con a lo sumo j opciones. Se suman j hasta \(q^{1/3}\) y los huecos mayores se cuentan por longitud. Para cada \(r\mid Q\) hay a lo sumo r residuos de orden r. En consecuencia

\[
 \frac1Q\sum_x f(x)\overline{F_D(\lambda(x))}
       =\frac IQ+O(D q^{-1/3+o(1)}).                                \tag{5}
\]

Aquí se usó \(\tau(Q)=Q^{o(1)}\). El error es \(o(1/\log N)\). La estimación persiste al retirar todos los aciertos porque se quitan a lo sumo \(O(q^{2/3})\) índices y se conserva la cota de multiplicidad. En las listas recortadas I denota su nuevo tamaño.

Como f toma valores enteros no negativos y se dispone de la cota sobre las clases, \(g(x)^2\ge(1-O(1/\log N)) f(x)\). Luego \(\overline W_D-U^2\gg1/\log N\). Por otra parte, \(W_Q-U^2=a(a-2U)\ge0\) para q suficientemente grande, también tras borrar. Sustituimos en (3), usamos \(\beta_q\asymp N^{-7/8}\) y sumamos sobre \(\gg N/\log N\) primos. Esto prueba (4).

## 5. Corrección con error total que tiende a cero

Sea \(W_L^{(1)}\) la parte de \(W_L\) en que cada índice se empareja consigo mismo. No incluye las parejas de índices distintos aunque compartan el mismo residuo. Con \(D<h\), para el núcleo corto la media de \(F_D(\lambda(y))\) en cualquier clase lateral de H es exactamente 1. En efecto, los exponentes no nulos en su expansión tienen módulo menor que h y la restricción de un generador a H tiene orden h. Al aplicar Parseval a cada índice por separado se obtiene

\[
 \overline W_D^{(1)}=(1-2/h)\frac1Q\sum_x f(x)\overline{F_D(\lambda(x))}
                  +\frac I{Qh}=D_1+O(Dq^{-1/3+o(1)}).
\]

Por (2) y (3), se cumple la fórmula

\[
\begin{aligned}
 &\sum_{q\in\mathcal Q}\left(\overline W_{Q-D}^{(1)}-i/h^2\right)
 -\underbrace{\sum_{q\in\mathcal Q}\beta_q(D_1-i/h^2)}_{\mathcal B_N}\\
 &\qquad=\sum_{q\in\mathcal Q}(1-\beta_q)(1-2/h)a
           +O(N^{-1/12+o(1)}).                                     \tag{6}
\end{aligned}
\]

En efecto, el error por primo es \(O(D^2 q^{-4/3+o(1)})\), con \(D^2\le N^{1/4}\). El término \(\mathcal B_N\asymp N^{1/8}/\log^2 N\) es el sesgo introducido por los pesos. Se calcula sólo con I, i, h y Q. Su tamaño supera incluso \(N^{1/499}\) para N suficientemente grande. Si se retiran los aciertos y se vuelve a calcular el sesgo, la diferencia del lado izquierdo tiende a cero.

**Criterio pendiente.** Bastaría probar una cota inferior de \(N^{1/499-o(1)}\) para la diferencia del lado izquierdo de (6) en una sucesión no acotada. Daría \(A(N^2)\ge N^{1/499-o(1)}\). La cota (4) no demuestra ese exceso. La identidad (6) especifica con qué precisión habría que distinguirlo y qué parte se obtiene sin aciertos.

El argumento admite \(D=\lfloor N^\theta\rfloor\) para cualquier \(0<\theta<1/6\), con error total \(O(N^{2\theta-1/3+o(1)})\) y pesos a distancia \(O(N^{\theta-1})\) de uno. Se eligió 1/8 para exponer un caso explícito.

## 6. Pruebas numéricas y alcance

Se reutilizó el fichero bloques.tsv de ORDEN_ALTO_1073. El programa recuento.py verificó las identidades de la partición con aritmética racional sobre las 17 826 filas, que incluyen muestras solapadas. Para las filas que no registran \(E_H\) se calculan límites para la parte de residuos distintos usando \(a^2\le E_H\le i^2\). Se repitió el cálculo por transformada rápida de Fourier en 1764 filas. Se probaron 11 975 identidades de potencias de la sección 3, con error máximo inferior a \(4\cdot10^{-14}\) en el conjunto de contrastes.

En la familia principal, para \(N=2^{18}\), los 2694 primos seleccionados dan \(\Delta=243,0500\), \(R=-15,5528\). La parte de un mismo índice da \(\sum_q D_1=243,0892\) y \(\sum_q R_1=-19,0914\). Se verificó la identidad (2) con 224 índices acertados.

La tabla muestra el control tras retirar todos los aciertos. Se usa el término de un mismo índice de la sección 5, restando \(i/h^2\) y recalculando el sesgo en la lista recortada. En todas las filas la cantidad exacta sin ponderación es cero.

| N | Valor con pesos próximos a uno | Sesgo calculado | Diferencia |
|---:|---:|---:|---:|
| \(2^{11}\) | 0,01521945 | 0,01522432 | −0,00000487 |
| \(2^{12}\) | 0,01236436 | 0,01236747 | −0,00000310 |
| \(2^{13}\) | 0,01549044 | 0,01549677 | −0,00000633 |
| \(2^{14}\) | 0,01352797 | 0,01353017 | −0,00000220 |
| \(2^{15}\) | 0,01144802 | 0,01144920 | −0,00000118 |

Los decimales están redondeados. Las listas recortadas sirven para comprobar qué detectan las desigualdades. No constituyen una sucesión factorial alternativa. El control de pesos de la sección 4 es asintótico y no se extrapola a partir de esta tabla.

**Conclusión.** Las parejas de residuos distintos y las familias de potencias de la sección 3 no pueden explicar por sí solas una cancelación casi completa en ausencia de aciertos. En cambio, la parte en que un índice se empareja consigo mismo sí puede cancelarse en el recuento sin pesos. Probar un exceso real sobre el sesgo en (6) sigue requiriendo información sobre el residuo fijo. No se ha obtenido una desigualdad de ese tipo en infinitas escalas.

## Referencias

La nota ORDEN_ALTO_1073.md contiene la prueba de las dos cotas de partida, con las referencias a Bombieri–Vinogradov y Weil. Para la identidad clásica de las sumas de Ramanujan puede consultarse [Ramanujan’s sums and cyclotomic polynomials, K. Motose](https://www.math.okayama-u.ac.jp/mjou/mjou47/_05_Motose.pdf). La fórmula también se deduce sumando las raíces de unidad de órdenes divisores de r y aplicando inversión de Möbius.
