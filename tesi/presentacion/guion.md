# Guion de apoyo

## Ley de grupo y Mordell-Weil

Retomá la tangente de los triángulos para pasar a la secante. Mostrá $P,Q$, el tercer cruce $R$ y su reflejo $P+Q$. En $E(\mathbb Q)$, si la recta es vertical, la suma es $\mathcal O$.

De Mordell-Weil pasá al teorema de estructura. El rango sobre $\mathbb Q$ cuenta los generadores de la parte libre de $E(\mathbb Q)$. Al presentar el objetivo, aplicá la misma definición a $E(\mathbb Q(\omega))$. [Tesis, § 1.2](../tesis.pdf#page=8)

## Isogenias

Leé el grado como el número de puntos de una fibra sobre $\overline{\mathbb Q}$. Para contarlos alcanza con mirar los puntos que van a $\mathcal O$. [Tesis, § 1.3.5](../tesis.pdf#page=12)

## Elegir el parámetro

Seguí las tres curvas de la columna derecha. Con $x=0$ y $d=t^2$ aparece $T_0=(0,t)$, donde la tangente horizontal tiene contacto de orden tres. Con $x=t$ y $t+1=k^2$ aparece $P_k$. Al pasar a $\mathbb Q(\omega)$, multiplicá la primera coordenada por $\omega$ para obtener el otro punto. [Tesis, introducción del capítulo 2](../tesis.pdf#page=19) · [Tesis, § 1.3.6](../tesis.pdf#page=14)

En la proposición, $k=\pm1$ da curvas singulares. Para los demás valores, la clasificación de torsión de $E_t$ deja los órdenes $2,3,6$ para un $P_k$ de torsión. El orden $2$ ocurre en $k=0$. El polinomio $\psi_3(t)=3t^3(k^2+3)$ detecta el orden $3$ en $k=\pm(1+2\omega)$. Si $P_k$ tiene orden $6$, el doble es de orden $3$ y tiene abscisa cero, porque en ese caso la 3-torsión está generada por $T_0$. La fórmula $x(2P_k)=t(k^2-9)/(4k^2)$ da $k=\pm3$. El automorfismo $[\omega]$ conserva el orden. [Tesis, proposiciones 1.3.5 y 1.3.6](../tesis.pdf#page=14) · [Najman, teorema 2](https://arxiv.org/abs/1005.0560)

## De la fibra genérica a las especializaciones

Mordell-Weil da un rango genérico finito. Para aplicar Silverman a la familia, el cero de orden $2$ de $(k^2-1)^2$ en $k=1$ verifica la hipótesis *non-split*. Un cambio de escala modifica ese orden en un múltiplo de $6$. [Tesis, § 2.3](../tesis.pdf#page=23)

La superficie es racional y las fibras en $k=1,-1,\infty$ son de tipo IV, con tres componentes cada una. En el infinito, con $s=1/k$, el coeficiente del modelo local es $s^2(1-s^2)^2$. Shioda-Tate da rango geométrico $10-2-3(3-1)=2$. Sobre $\mathbb Q(\omega)(k)$ el rango es positivo por $P_k$ y par por la acción de $\mathbb Z[\omega]$, así que vale $2$. [Schütt y Shioda, tabla 1 y corolario 6.13](https://arxiv.org/abs/0907.0298)

## De Kummer a Selmer y Sha

Empezá con una isogenia $\phi:E\to E'$ definida sobre $\mathbb Q$ y su sucesión exacta corta sobre $\overline{\mathbb Q}$. Seguí la flecha $\delta$ del zigzag. Su núcleo es $\phi(E(\mathbb Q))$, así que induce la inyección de la sucesión de Kummer en el avance siguiente. [Tesis, § 3.1.1](../tesis.pdf#page=30)

Compará la fila sobre $\mathbb Q$ con la de una completación $\mathbb Q_p$. En el siguiente avance, tomá el producto sobre los primos e incluí $p=\infty$, con $\mathbb Q_\infty=\mathbb R$. El Selmer retiene las clases con puntos en todas las completaciones. La parte de Sha que aparece en la sucesión mide cuáles de las clases que sobreviven siguen sin punto global. La finitud de Selmer permite acotar el cociente de puntos. [Tesis, §§ 3.1.4 y 3.1.5](../tesis.pdf#page=34)

Para identificar el núcleo racional de orden $3$ con $\mu_3$, elegí un generador y mandalo a $\omega$. Sobre $\mathbb Q(\omega)$ ambos son racionales, así que la identificación respeta la acción de Galois y Kummer da las clases módulo cubos de ese cuerpo. [Tesis, § 3.1.1](../tesis.pdf#page=30)

## Acotar la imagen del descenso

Volvé a $E_t$ sobre $K=\mathbb Q(\omega)$. Para la isogenia $\hat\phi:E'_t\to E_t$, la identificación de Kummer permite calcular el morfismo de conexión $\delta$ con la fórmula de $\alpha$ en los puntos de $E_t(K)$. [Tesis, § 3.3.1](../tesis.pdf#page=41)

En $C_u$ solo cambia el representante de la clase. La forma de la diapositiva sale al restar, homogeneizar y cambiar de signo la segunda coordenada. Si $Z\ne0$, recuperás $x=-VW/Z^2$ e $y=t+u(V/Z)^3$. Los casos con alguna coordenada cero representan las clases de $\mathcal O$, $T_0$ o $-T_0$. [Tesis, § 3.2.2](../tesis.pdf#page=39)

## Descarte en un primo inerte

Dejá $t\ne0$ como parámetro. Elegí un primo racional $p\equiv2\pmod3$ donde $2t$ sea una unidad. Por ejemplo, sirve $p=5$ cuando $v_5(2t)=0$. Como $p$ es inerte, $v_p(p)=1$. Al sustituir $W$ por $pW$, el término $p^{-1}W^3$ queda como $p^2W^3$. Las valuaciones de los términos no nulos de $C_p$ dejan restos $1,2,0$ módulo $3$. El término de valuación mínima quedaría solo. Si hubiera una solución, al dividir por ese término y reducir aparecería $1=0$. [Tesis, § 3.2.3](../tesis.pdf#page=39)

## Comentarios sobre nuestra familia

En esta familia las dos isogenias dan grupos de Selmer isomorfos y ambos núcleos son racionales. Por eso la cota toma el doble de una sola dimensión y resta dos. [Tesis, § 3.3.1](../tesis.pdf#page=41)
