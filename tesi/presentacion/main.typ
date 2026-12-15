#import "@preview/polylux:0.4.0": slide, only, uncover, alternatives, alternatives-match, toolbox
#import "@preview/metropolis-polylux:0.1.0" as metropolis
#import "@preview/theorion:0.6.0": show-theorion, caution-block, cosmos
#import cosmos.fancy: definition-box, theorem-box, proposition-box
#import "figuras.typ": triangulo, tangente, suma-mordell, cohomologia-galois

#let titulo = [Cómo construir infinitas curvas elípticas #box[con un rango fijo]]
#let autor = "Pedro Nicolás Peña"

// Cada carátula registra su título para el índice. Motivación se registra
// en su primera diapositiva.
#let capitulos = (
  motivacion: (titulo: [Motivación], subtitulo: [Triángulos y fruta]),
  definiciones: (titulo: [Definiciones], subtitulo: [Puntos racionales y rango]),
  minimo: (titulo: [Superficies elípticas], subtitulo: [Mínimo rango asegurado]),
  maximo: (titulo: [Método de descenso], subtitulo: [Cota superior del rango]),
  primos: (titulo: [Patrones de números primos], subtitulo: [Familias de infinitas curvas]),
)

#set document(title: titulo, author: autor)
#set text(lang: "es")
#show: show-theorion
#show: metropolis.setup.with(
  text-font: "Libertinus Sans",
  math-font: "Libertinus Math",
  code-font: "Libertinus Mono",
  text-size: 22pt,
  footer: toolbox.current-section,
)

#let caratula(titulo, comentario: none) = slide[
  #set page(header: none, fill: white, margin: 1em)
  #toolbox.register-section(titulo)

  #align(center + horizon)[
    #block(width: 70%)[#text(size: 1.7em, weight: "bold", titulo)]
    #v(0.4em)
    #box(width: 4em)[#metropolis.divider]
    #if comentario != none [
      #v(0.65em)
      #block(width: 80%, comentario)
    ]
  ]
]

#slide[
  #set page(header: none, footer: none, margin: 3em)
  #text(size: 1.5em)[*#titulo*]

  Departamento de Matemática · Facultad de Ciencias Exactas y Naturales

  #text[_Universidad de Buenos Aires_]
  
  #v(48pt)

  #text(size: 19pt)[#autor] \
  #text(size: 19pt)[Director: Martín Mereb]
]

#slide[
  = Índice

  // Metropolis aporta los enlaces a los capítulos ya registrados.
  #show enum: lista => {
    let enlaces = lista.children.map(item => item.body)
    let filas = calc.ceil(capitulos.len() / 2)
    let entradas = capitulos.values().enumerate().map(((i, cap)) => {
      let enlace = enlaces.find(it => it.body == cap.titulo)
      grid.cell(x: calc.quo(i, filas), y: calc.rem(i, filas),
        stack(spacing: 0.24em,
          [
            #text(fill: metropolis.bright, numbering("1.", i + 1))
            #text(weight: "bold", if enlace == none { cap.titulo } else { enlace })
          ],
          text(size: 0.86em, cap.subtitulo),
        ),
      )
    })
    grid(
      columns: (1fr, 1fr),
      column-gutter: 1.4em,
      row-gutter: 1.2em,
      align: top + left,
      ..entradas,
    )
  }
  #metropolis.outline
]

// Motivación. Los tres problemas se enuncian en tesis.pdf, § 1.1, p. 7.
#slide[
  #only(1)[#toolbox.register-section(capitulos.motivacion.titulo)]
  = Triángulos rectángulos de área entera

  #only("1-5")[
    #grid(columns: (205pt, 1fr), column-gutter: 1.15em, align: horizon,
      align(center)[
        #triangulo(unidad: 42pt)

        #block(width: 100%, height: 4em)[
          #only(1)[$ "Área" = (a b)/2 = n $]
          #only("2-5")[$ cases(a^2 + b^2 = c^2, (a b)/2 = n) $]
        ]
      ],
      [
        #set par(spacing: 0.7em)
        Fijemos un número natural $n$. \
        ¿Hay un triángulo rectángulo con lados racionales de área $n$?

        #v(48pt)
        #uncover("2-")[Ejemplo con $n=6$.]

        #uncover("3-", block[
          #set par(leading: 0.9em)
          - $a=3$ y $b=4$, con $c=5$ ✓
            // #only(3)[\ $display((3 dot 4)/2)=6 quad "y" quad 3^2+4^2=5^2$]
        ])
        #uncover("4-", block[
          #set par(leading: 0.9em)
          - Si $a=12$ y $b=1$ entonces queda $c=sqrt(145)$ ✗
            // #only(4)[\ $display((12 dot 1)/2)=6 quad "y" quad 12^2+1^2=145=c^2$]
        ])
        #uncover("5-", block[
          - $a=1437599/168140$, $b=2017680/1437599$ y $c=2094350404801/241717895860$ ✓
        ])
      ],
    )
  ]

  #only("6-9")[
    #set par(spacing: 0.65em)
    #show math.equation.where(block: true): set align(left)
    #grid(columns: (0.85fr, 1.15fr), column-gutter: 1.4em, align: left + top,
      [
        *Triángulos de área $n$*
        $ cases(a^2+b^2=c^2, (a b)/2=n) $

        #uncover("7-")[
          $ (a,b,c) ↦ (x,y) $
          $ x = (-a(c-a))/2 $ 
          $ y = -a x $
        ]
      ],
      [
        #uncover("8-")[
          $ x(x-a^2) = (a^2(c^2-a^2))/4 = ((a b)/2)^2 = n^2 $
        ]

        #uncover("9-")[
          $ y^2 = a^2 x^2 = x(x^2-n^2) $
          $ E_n: y^2 = x^3-n^2 x $
        ]
      ],
    )
  ]
]

#slide[
  #only(1)[
    = Una tangente da otro triángulo
  ]
  #only("2-")[
    = Una tangente da otro triángulo ($n=6$)
  ]

  #show math.equation.where(block: true): set align(left)
  #grid(columns: (0.94fr, 1.06fr), column-gutter: 1em, align: horizon,
    align(center)[
      #only(1)[$ y^2=x^3-n^2 x $]
      #only("2-")[$ y^2=x^3-36x $]

      #only(1)[#tangente(0)]
      #only(2)[#tangente(1)]
      #only("3-5")[#tangente(2)]
      #only("6-")[#tangente(3)]
    ],
    [
      #set align(left)
      #set par(leading: 0.48em, spacing: 0.5em)
      #uncover("2-")[
        La solución $(3,4,5)$ nos da $P=(-3,9)$.
      ]

      #uncover("3-")[
        La tangente en $P$ es $y=(15-x)/2$.
      ]

      #uncover("4-")[
        Sustituimos en la curva y nos queda
      ]

      #alternatives-match((
        "1-3": [],
        "4": $ ((15-x)/2)^2 = x^3-36x. $,
        "5-": $ 4x^3 - x^2 - 114x - 225 = 0. $,
      ), position: left + horizon)

      #uncover("6-")[
        Que tambien es $(x+3)^2 (u x+v) = 0$.
      ]

      #uncover("7-")[
        Despejamos $u x+v = 4 x-25.$
      ]

      #v(0.7em)
      #uncover("8-")[
        $ R=(25/4,35/8) #uncover("9-", $↦ (a,b,c)=(7/10,120/7,1201/70)$) $
      ]

      #uncover("9-")[¡Encontramos una nueva solución!]
    ],
  )
]

// #slide[
//   = Unidades en dos cuerpos cuadráticos

//   #caution-block(title: "Problema")[
//     Si $QQ(sqrt(a))$ y $QQ(sqrt(b))$ son cuerpos cuadráticos distintos,
//     ¿qué unidades comparten sus anillos de enteros?
//   ]

//   Un número es una _unidad_ si él y su inverso pertenecen al anillo. Por ejemplo, en $ZZ[sqrt(3)]$,
//   $ (2+sqrt(3))(2-sqrt(3)) = 4-3 = 1. $

//   #uncover("2-")[
//     Los dos cuerpos solo comparten los números racionales. Una unidad común y su inverso tendrían que estar en $ZZ$. Las únicas posibilidades son $1$ y $-1$.
//   ]
// ]

// // La variante de las ecuaciones de Pell simultáneas da la curva de tesis.pdf, § 1.1.
// // El mapa va de soluciones enteras a puntos racionales. Para la charla tomamos a = 2, b = 6.
// #slide[
//   = Dos unidades con el mismo coeficiente

//   #set par(spacing: 0.65em)
//   En dos cuerpos cuadráticos reales distintos puede repetirse el coeficiente de la raíz.
//   $ (3+bold(2) sqrt(2))(3-bold(2) sqrt(2)) = 1 quad "y" quad
//     (5+bold(2) sqrt(6))(5-bold(2) sqrt(6)) = 1. $

//   #uncover("2-")[
//     Buscamos enteros $u,v,t>0$ para que $u+t sqrt(a)$ y $v+t sqrt(b)$ tengan _norma~1_. Multiplicar cada uno por su conjugado da las ecuaciones de Pell
//     $ u^2-a t^2 = 1 quad "y" quad v^2-b t^2 = 1. $
//   ]

//   #uncover("3-")[
//     Los números $x=1/t^2$, $x+a=(u/t)^2$ y $x+b=(v/t)^2$ son cuadrados. Su producto da
//     $ y^2 = x(x+a)(x+b), quad y=(u v)/t^3. $
//   ]

//   #uncover("4-")[
//     Con $(u,v,t)=(3,5,2)$ obtenemos el punto $(1/4,15/8)$.
//     #h(1fr)#text(size: 0.72em)[#link("https://personal.math.ubc.ca/~bennett/B-Pell-JNT.pdf")[Bennett (1997), p. 246]]
//   ]
// ]

#slide[
  #only("1-5")[
    = El acertijo de las frutas de WhatsApp
  ]

  #let acertijo = image.with(
    "frutas-es.png",
    alt: "¡El 95 % no puede resolverlo! Una manzana dividida por una banana más un ananá, más una banana dividida por una manzana más un ananá, más un ananá dividido por una manzana más una banana. La suma vale cuatro. ¿Podés encontrar valores positivos para las tres frutas?",
  )

  #only(1)[
    #align(center + horizon, acertijo(width: 60%))
  ]
  #only("2-5")[
    #grid(columns: (0.8fr, 1.2fr), column-gutter: 1.3em, align: horizon,
      acertijo(width: 100%),
      [
        #uncover("2-")[
          Quiero $a,b,c$ enteros positivos tales que
          $ a/(b+c) + b/(a+c) + c/(a+b) = 4. $
        ]

        #uncover("3-")[
          #align(center)[$ arrow.b $]
          
          $ y^2 = x^3+109x^2+224x. $
        ]

        #uncover("4-")[
          El punto de la curva más chico es $P=(-4,28)$.

          #only("4")[
            Nos da $a=11 , b=4$ y #text(fill: red)[$c=-1$].
          ]
        ]

        #uncover("5")[
          Si duplicamos tenemos $2P = (676/49 , 55796/343)$. 
          
          Nos da #text(fill: red)[$a=-8784$] , $b=5165$ y $c=9499$.
        ]
      ],
    )
  ]
  #only(6)[
    = La solución positiva más pequeña

    #align(center + horizon)[
      #set par(spacing: 0.55em)
      #acertijo(width: 45%)

      #align(left)[$9P$ nos da:]

      #set text(size: 19pt)
      #grid(
        columns: (auto, auto, auto),
        align: (center + horizon, center + horizon, left + horizon),
        column-gutter: 0.65em,
        row-gutter: 0.32em,
        text(font: "Noto Color Emoji", size: 21pt)[🍎],
        [=],
        [154476802108746166441951315019919837485664325669565431700026634898253202035277999],
        text(font: "Noto Color Emoji", size: 21pt)[🍌],
        [=],
        [36875131794129999827197811565225474825492979968971970996283137471637224634055579],
        text(font: "Noto Color Emoji", size: 21pt)[🍍],
        [=],
        [4373612677928697257861252602371390152816537558161613618621437993378423467772036],
      )
    ]
  ]
]

#caratula(capitulos.definiciones.titulo)

// Definición de tesis.pdf, § 1.2, p. 7.
#slide[
  = Definiciones

  #definition-box(title: "Curva elíptica")[
    $ E: quad y^2 = x^3 + A x + B $
    donde $A,B in QQ$ y $4 A^3 + 27 B^2 != 0$.
  ]

  #uncover("2-")[
    $ E(QQ)=lr({(x,y) in QQ^2 : y^2=x^3+A x+B}) union {cal(O)} $
  ]
]

// Ley de grupo y puntos de la curva y² = x³ + 1 en tesis.pdf, § 1.2 y § 1.4.
#slide[
  = Sumar puntos en una curva

  #align(center)[
    #only(1)[#suma-mordell(1)]
    #only(2)[#suma-mordell(2)]
    #only(3)[#suma-mordell(3)]
  ]
]

// Tesis.pdf, § 1.2, p. 8. Mordell (1922) y la tesis de Weil (1928).
// https://www.numdam.org/item/THESE_1928__95__1_0/
#slide[
  = Mordell-Weil y rango

  Con la suma de puntos, $(E(QQ),+)$ es un grupo abeliano.

  #uncover("2-")[
    #theorem-box(title: "Mordell-Weil, 1922 y 1928")[
      El grupo $E(QQ)$ es finitamente generado.
    ]
  ]
  #uncover("3-")[
    Por el teorema de estructura de grupos abelianos finitamente generados,
    $ E(QQ) ≅ E(QQ)_"tors" ⊕ ZZ^r. $
  ]
  #uncover("4-")[
    #definition-box(title: "Rango")[
      El entero $r=op("rg")(E(QQ))$ es el _rango_ de $E$ sobre $QQ$.
    ]
  ]
]

// Teorema principal de la tesis, capítulo 5.
#let teorema-principal = [
  Existen infinitas curvas elípticas sobre $QQ(omega)$ no isomorfas, con $j=0$ y rango exactamente $2$.
]

#slide[
  = Objetivo
  #uncover("2-")[
    #theorem-box(teorema-principal)
  ]
]

// Tesis.pdf, § 1.3.5, pp. 12–13.
/*
#slide[
  = Isogenias

  #definition-box(title: "Isogenia")[
    Una isogenia es un morfismo $phi: E arrow.r E'$ de curvas elípticas sobre $QQ$
    que satisface #box[$phi(cal(O)_E)=cal(O)_(E')$].
  ]

  Como morfismo de grupos, cumple $phi(P+Q)=phi(P)+phi(Q)$.

  #uncover("2-")[
    #definition-box(title: "Grado")[
      Sea $phi: E arrow.r E'$ una isogenia no constante sobre $QQ$.
      Su grado es el número de puntos de una fibra sobre $overline(QQ)$.
      $ op("gr")(phi)=\# phi^(-1)(P')=\# ker(phi), quad P' in E'(overline(QQ)) $
    ]
  ]
]
*/

#caratula(capitulos.minimo.titulo, comentario: [Dar una cota inferior para el rango.])

// Motivación del capítulo 2 y multiplicación compleja, tesis.pdf, pp. 14 y 19.
#slide[
  = Curvas con parámetros
  #show math.equation.where(block: true): set align(left)
  #set par(spacing: 0.35em)

  #let deduccion = block.with(
    width: 100%,
    inset: (left: 0.65em),
    stroke: (left: 2pt + metropolis.bright),
  )
  #grid(
    columns: (1.55fr, 1fr),
    column-gutter: 2.75em,
    row-gutter: (0.75em, 1.15em, 1.15em),
    align: (top + left, horizon + left),
    deduccion[Trabajamos con curvas de $j=0$.],
    [$ E_B\/QQ: y^2=x^3+B $],
    uncover("2-", deduccion[
      Con $x=0$, queda $y^2=B$. \
      Si $B=t^2$, tenemos $T_0=(0,t)$.
    ]),
    uncover("2-", [$ E_t\/QQ: y^2=x^3+t^2 $]),
    uncover("3-", deduccion[
      Con $x=t$, queda $y^2=t^2(t+1).$ \
      Entonces, si $t=k^2 -1$, tenemos $P=(t,k t)$.
    ]),
    uncover("3-", [$ E_k\/QQ: y^2=x^3+(k^2-1)^2 $]),
    uncover("4-", deduccion[
      Como $(omega t)^3=t^3$, tenemos $P' =(omega t,k t)$.
    ]),
    uncover("4-", [$ E_k\/QQ(omega): y^2=x^3+(k^2-1)^2 $]),
  )
]

// Las excepciones se deducen de la clasificación de torsión de E_t, tesis.pdf, § 1.3.6.
#slide[
  = Puntos en la familia $E_k$

  #proposition-box(title: "Torsión y puntos libres")[
    Para $k in QQ(omega)$ distinto de $0$, $±1$, $±3$ y $±(1+2omega)$, la curva
    $ E_k: y^2=x^3+(k^2-1)^2 $
    tiene los siguientes puntos.

    #grid(
      columns: (auto, 1fr),
      column-gutter: 1.3em,
      row-gutter: 1.4em,
      align: left + horizon,
      [*De orden $3$*], [$T_0=(0,k^2-1)$],
      grid.cell(align: left + top)[*De orden infinito*], [
        $P=(k^2-1,k(k^2-1))$ \
        $P'=(omega(k^2-1),k(k^2-1))$
      ],
    )
  ]
]

// Modelo polinómico, tesis.pdf, §§ 2.1–2.2, pp. 19–21.
#slide[
  = Superficies elípticas
  #set par(spacing: 0.5em)

  #definition-box(title: "Superficie elíptica")[
    Una superficie elíptica $cal(E)$ sobre $PP^1_QQ$ se describe por un modelo de
    Weierstrass con coeficientes en $QQ[T]$ y discriminante no nulo como polinomio.
    Su fibra genérica $E$ es una curva elíptica sobre $QQ(T)$.
  ]

  #proposition-box(title: "Modelo polinómico")[
    Toda curva elíptica $E$ sobre $QQ(T)$ admite un modelo con $A(T),B(T) in QQ[T]$.
    $ E: y^2=x^3+A(T)x+B(T), quad 4 A(T)^3+27 B(T)^2 != 0. $
  ]

  #uncover("2-")[
    $pi: cal(E) arrow.r PP^1_QQ, quad (x,y,t) ↦ t$ \
    Una sección $sigma$ de $pi$ cumple $pi ∘ sigma=op("id")$ y es el análogo de un punto.
  ]
]

// Tesis.pdf, §§ 2.1 y 2.3. Silverman, Advanced Topics, III.11.4.
// Lang y Néron (1959). https://www.jstor.org/stable/2372851
// Silverman (1983). https://doi.org/10.1515/crll.1983.342.197
#slide[
  = Mordell-Weil y especialización

  #theorem-box(title: "Mordell-Weil para superficies, Lang-Néron 1959")[
    Para una curva elíptica $E\/QQ(T)$, $E(QQ(T))$ es abeliano y finitamente generado.
  ]

  #uncover("2-")[
    #theorem-box(title: "Silverman, 1983")[
      La especialización
      $ sigma_k: E(QQ(T)) arrow.r E_(k)(QQ), quad P ↦ P_k $
      está bien definida y es inyectiva para todos salvo finitos $k in QQ$. 
    ]
  ]
  #uncover("3-")[
    Para todos salvo finitos $k in QQ(omega)$, $E_k: y^2=x^3+(k^2-1)^2$ tiene rango al menos dos.
  ]
]

#caratula(capitulos.maximo.titulo, comentario: [Dar una cota superior para el rango.])

// Tesis.pdf, § 3.1.1, sucesión exacta de Kummer.
#slide[
  = Teoría de Selmer
  #set par(spacing: 0.55em)

  Partimos de una isogenia $phi: E arrow.r E'$ sobre $QQ$ y de su sucesión exacta corta.
  $ 0 arrow.r E[phi] arrow.r E(overline(QQ)) arrow.r^phi E'(overline(QQ)) arrow.r 0 $

  #uncover("2-")[
    La cohomología de Galois da la sucesión exacta larga.
    #align(center, cohomologia-galois)
  ]

  #uncover("3-")[
    Quedándonos con el medio obtenemos la sucesión de Kummer.
    $ 0 arrow.r frac(E'(QQ), phi(E(QQ))) arrow.r^delta H^(1)(G_QQ,E[phi])
      arrow.r^gamma H^(1)(G_QQ,E)[phi] arrow.r 0 $
  ]
]

// Tesis.pdf, § 3.1.4, diagrama local y global.
#slide[
  = De $QQ$ a las completaciones

  #alternatives(
    position: left + horizon,
    [Reducimos a $QQ_p$ para cada primo $p$, con $G_p=G_(QQ_p)$.],
    [Tomamos el producto sobre los primos e incluimos $p=infinity$, con $QQ_infinity=RR$.],
  )

  #let comparar = alternatives.with(position: center + horizon)
  #let flecha = math.limits(math.stretch(sym.arrow.r, size: 2.2em))
  #let restriccion = $stretch(arrow.b, size: #1.35em)$
  #let restriccion-larga = scale(y: 130%, reflow: true, restriccion)
  #align(center, grid(
    columns: (auto, auto, auto, auto, auto, auto, auto),
    align: center + horizon,
    column-gutter: 0.76em,
    row-gutter: 0.82em,
    $0 flecha$,
    $display(frac(E'(QQ),phi(E(QQ))))$,
    $flecha^delta$,
    $H^(1)(G_QQ,E[phi])$,
    $flecha^gamma$,
    $H^(1)(G_QQ,E)[phi]$,
    $flecha 0$,
    none,
    restriccion,
    none,
    restriccion-larga,
    none,
    restriccion-larga,
    none,
    $0 flecha$,
    comparar(
      $display(frac(E'(QQ_p),phi(E(QQ_p))))$,
      $display(product_p frac(E'(QQ_p),phi(E(QQ_p))))$,
    ),
    comparar($flecha^(delta_p)$, $flecha^(product_p delta_p)$),
    comparar($H^(1)(G_p,E[phi])$, $display(product_p H^(1)(G_p,E[phi]))$),
    comparar($flecha^(gamma_p)$, $flecha^(product_p gamma_p)$),
    comparar($H^(1)(G_p,E)[phi]$, $display(product_p H^(1)(G_p,E)[phi])$),
    $flecha 0$,
  ))
]

#slide[
  = Los grupos de Selmer y Sha
  #set par(spacing: 0.4em)

  #definition-box(title: "Grupo de Selmer")[
    $ S^((phi))(E\/QQ)=ker thin lr({ med H^(1)(G_QQ,E[phi])
      arrow.r product_p H^(1)(G_p,E)[phi] med }). $
  ]
  #uncover("2-")[
    #definition-box(title: "Grupo de Shafarévich-Tate")[
      $ op("Ш")(E\/QQ)=ker thin lr({ med H^(1)(G_QQ,E)
        arrow.r product_p H^(1)(G_p,E) med }). $
    ]
  ]

  #uncover("3-")[
    Nos queda la sucesión exacta
    $ 0 arrow.r frac(E'(QQ),phi(E(QQ))) arrow.r
      S^((phi))(E\/QQ) arrow.r op("Ш")(E\/QQ)[phi] arrow.r 0. $
  ]
]

// Silverman, The Arithmetic of Elliptic Curves, cap. X, teorema 4.2 y lema 4.3.
#slide[
  = Finitud del grupo de Selmer
  #set par(spacing: 0.5em)

  #theorem-box[
    El grupo de Selmer es finito.
  ]

  #uncover("2-")[
    $ S^((phi))(E\/QQ) subset.eq underbrace(H^(1)(G_QQ,E[phi]; S), "finito"). $
  ]

  // Tesis.pdf, § 3.1.1, identificación de Kummer.
  #uncover("3-")[
    #proposition-box(title: "Identificación de Kummer")[
      Si $phi$ tiene grado primo $p$ y $E[phi] ≅ mu_p$ como módulos de $G_QQ$,
      $ H^(1)(G_QQ,E[phi])
        ≅ H^(1)(G_QQ,mu_p) ≅ QQ^times\/(QQ^times)^p. $
    ]
  ]
]

// Tesis.pdf, §§ 3.2.2, 3.3.1 y 5.1.
#slide[
  = Acotar la imagen del descenso

  #only(1)[
    Trabajamos sobre $K=QQ(omega)$ con $E_t: y^2=x^3+t^2$.

    Vía Kummer, $alpha$ es el morfismo de conexión $delta$ y es computable.
    $ alpha: E_t (K) arrow.r K^times\/(K^times)^3, quad
      alpha(P) = cases(
        [y-t] & "si" P=(x,y) != T_0,
        [(2t)^2] & "si" P=T_0=(0,t),
        [1] & "si" P=cal(O),
      ). $
  ]

  #only("2-5")[
    Para una clase $[u] in K^times\/(K^times)^3$ imagen de un punto tenemos que
    $ y-t=u v^3, quad y+t=u^(-1)w^3. $

    #uncover("3-")[
      Restamos y homogeneizamos para obtener
      $ C_u: u V^3+u^(-1) W^3+2t Z^3=0. $
    ]

    #uncover("4-")[
      #proposition-box(title: "Clases representadas")[
        Una clase $[u]$ está en la imagen de $alpha$ si y solo si $C_u$ tiene un punto en $K$.
      ]
    ]

    #uncover("5-")[
      Alcanza encontrar un lugar $v$ con $C_(u)(K_v)=∅$ para descartar la clase $[u]$.
    ]
  ]
]

// Ejemplo del criterio de valuaciones de tesis.pdf, § 3.2.3.
#slide[
  = Descartar una clase en un primo inerte
  #set par(spacing: 0.5em)

  Si $p$ no divide a $2t$, para la clase $[p]$ queda
  $ C_p: p V^3+p^2 W^3+2t Z^3=0. $

  #uncover("2-")[
    Las valuaciones son distintas módulo $3$.
    $ v_(p)(p V^3) equiv 1, quad v_(p)(p^2 W^3) equiv 2, quad v_(p)(2t Z^3) equiv 0 quad (mod 3). $
    Entonces la suma no puede ser cero.
  ]

  #uncover("3-")[
    #proposition-box(title: "Obstrucción local")[
      $C_(p)(K_((p)))=∅$, así que se descarta la clase $[p]$.
    ]
  ]
]

// Tesis.pdf, notación de la introducción y §§ 3.1.5 y 3.3.1.
#slide[
  = Comentarios sobre nuestra familia
  #set par(spacing: 0.5em)

  *1.* Las curvas son isomorfas
  $ E_t: y^2=x^3+t^2, quad E'_t: y^2=x^3-27t^2. $
  Entonces, basta calcular un solo Selmer y tenemos.
  $ op("rg")(E_(t)(K)) <= 2 op("dim")_(FF_3) S^((phi))(E_t\/K)-2. $

  #uncover("2-")[
    #v(0.35em)
    #line(length: 100%, stroke: 0.8pt + metropolis.bright)
    #v(0.35em)
    *2.* En $E_k:y^2=x^3+(k^2-1)^2$ tomamos $k=a/b$ con $a,b in cal(O)_K$ y  obtenemos
    $ E_(a,b): Y^2=X^3+(b(b-a)(b+a))^2. $
  ]

  #uncover("3-")[
    #v(0.35em)
    #line(length: 100%, stroke: 0.8pt + metropolis.bright)
    #v(0.35em)
    *3.* Si $b-a,b,b+a$ son primos, tenemos
    $ S^((phi))(E_(a,b)\/K) subset.eq
      lr({ 2^(e_2) thin (1-omega)^(e_lambda) thin omega^(e_omega)
      thin (b-a)^(e_(-)) thin b^(e_0) thin (b+a)^(e_(+))
      : e_i in {0,1,2} }) subset K^times\/(K^times)^3. $
  ]
]

// Tesis.pdf, teorema 3.3.4 con delta = omega y residuo 1 módulo 3.
#slide[
  = El Selmer de nuestra familia
  #set par(spacing: 0.5em)

  Las condiciones locales permiten descartar clases y calcular el grupo de Selmer.

  #theorem-box[
    Sean $a,b in cal(O)_K$ con $a != 0$ y $b-a,b,b+a$ primos congruentes a
    $4+3omega med (mod 6)$.

    #uncover("2-")[
      Tenemos
      $ S^((phi))(E_(a,b)\/K) = lr(⟨ [(2(b-a)b(b+a))^2], [(b-a)(b+a)^2] ⟩) ≅ FF_3^2. $
      En consecuencia, $op("rg")(E_(a,b)(K))=2$ y $op("Ш")(E_(a,b)\/K)[phi]=0$.
    ]
  ]

  #uncover("3-")[
    Nos falta saber que existen infinitas ternas de primos con estas condiciones.
  ]
]

#caratula(
  capitulos.primos.titulo,
  comentario: [Obtener infinitas curvas de rango $2$ mediante ternas de primos.],
)

// Tesis.pdf, § 4.1. Green y Tao, teorema 1.2.
// https://annals.math.princeton.edu/2008/167-2/p03
#slide[
  = Patrones lineales sobre $ZZ$
  #set par(spacing: 0.55em)

  #theorem-box(title: "Green-Tao, 2008")[
    Todo subconjunto de los primos con densidad relativa superior positiva
    contiene infinitas progresiones aritméticas de longitud arbitraria.
  ]

  // Green, Tao y Ziegler, versión de existencia.
  // https://annals.math.princeton.edu/2010/171-3/p08
  // https://annals.math.princeton.edu/2012/176-2/p11
  #uncover("2-")[
    #theorem-box(title: "Green-Tao-Ziegler, 2012")[
      Sean $psi_(i)(x)=a_i dot x+c_i$ formas afines sobre $ZZ$, para $i=1,dots,r$, con
      $a_i in ZZ^d$ no nulos y no proporcionales dos a dos.

      - Existe $v in RR^d$ con $a_i dot v>0$ para todo $i$.
      - Para cada primo $p$, existe $x in (ZZ\/p ZZ)^d$ con $psi_(i)(x)!=0$ para todo $i$.

      Entonces, para infinitos $x in ZZ^d$, todos los $psi_(i)(x)$ son primos positivos.
    ]
  ]
]

// Tesis.pdf, § 4.1. Kai (2023, revisión de 2026), teorema 1.1 y proposición 13.2.
// https://arxiv.org/html/2306.16983v5
#slide[
  = Patrones lineales en cuerpos de números
  #set par(spacing: 0.55em)

  #only(1)[
    #theorem-box(title: "Kai, 2023")[
      Sea $K$ un cuerpo de números. Sean $psi_1,dots,psi_r$ formas afines sobre $cal(O)_K$
      con partes lineales no nulas e independientes dos a dos sobre $K$.

      Si para cada ideal primo $frak(p)!=0$ hay $x in (cal(O)_K\/frak(p))^d$
      con $psi_(i)(x)!=0$ para todo $i$, existen infinitos $x in cal(O)_K^d$
      para los que todos los $psi_(i)(x)$ son elementos primos de $cal(O)_K$.
    ]
  ]

  #only(2)[
    #proposition-box(title: "Kai, 13.2")[
      Sea $K$ un cuerpo de números y $S$ un conjunto finito de ideales primos no nulos de $cal(O)_K$.
      Tomamos $e_1,dots,e_r$ distintos en $R=cal(O)_(K)[S^(-1)]$.

      Dados abiertos no vacíos $U_(frak(p)) subset.eq K_(frak(p))^2$ para cada $frak(p) in S$
      y $V_v subset.eq K_v$ para cada lugar arquimediano $v$, existen $lambda,mu in R$
      no nulos tales que

      - $(lambda,mu) in U_(frak(p))$ para cada $frak(p) in S$.
      - $lambda\/mu in V_v$ para cada $v$ arquimediano, con el signo de $mu$ prescrito si $v$ es real.
      - $lambda-e_1 mu,dots,lambda-e_r mu$ son primos de $R$ no asociados dos a dos.
    ]

    Para nuestra terna, $(lambda,mu)=(b,a)$ y $(e_1,e_2,e_3)=(1,0,-1)$. \
    Con los $U_(frak(p))$ imponemos $lambda equiv 4+3omega$ y $mu equiv 0$ módulo $6$.
  ]
]

// Tesis.pdf, § 4.1 y capítulo 5, aplicación de la proposición de Kai.
#slide[
  = Infinitas curvas de rango $2$
  #set par(spacing: 0.5em)

  #theorem-box(title: "Rango de la familia")[
    Para $a,b in cal(O)_K$ con $a != 0$ y primos
    $b-a,b,b+a equiv 4+3omega med (mod 6)$, se cumple
    $ S^((phi))(E_(a,b)\/K) ≅ FF_3^2, quad op("rg")(E_(a,b)(K))=2. $
  ]

  #uncover("2-")[
    Kai nos proporciona infinitos ejemplos distintos.
  ]

  #uncover("3-")[
    #theorem-box(teorema-principal)
  ]
]

#slide[
  #set page(header: none, footer: none, fill: white, margin: 1em)
  #align(center + horizon, text(size: 1.8em, weight: "bold")[¡Muchas gracias!])
]
