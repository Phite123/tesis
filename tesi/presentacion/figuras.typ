#import "@preview/cetz:0.5.2" as cetz
#import "@preview/metropolis-polylux:0.1.0" as metropolis

#let tinta = rgb("#23373b")
#let eje = rgb("#738386")
#let naranja = metropolis.bright

#let triangulo(a: $a$, b: $b$, c: $c$, unidad: 57pt) = cetz.canvas(length: unidad, {
  import cetz.draw: *
  line((0, 0), (4, 0), (0, 3), close: true, fill: rgb("#f8efe4"), stroke: 2.4pt + tinta)
  line((0, 0.28), (0.28, 0.28), (0.28, 0), stroke: 1.4pt + tinta)
  content((0, 1.5), a, anchor: "east", padding: 5pt)
  content((2, 0), b, anchor: "north", padding: 5pt)
  content((2, 1.5), c, anchor: "south-west", padding: 3pt)
})

// Los extremos incluyen las raíces de la cúbica. Allí las dos ramas se unen.
#let rama(desde, hasta, signo, radicando, coordenada) = range(101).map(i => {
  let x = desde + (hasta - desde) * (1 - calc.cos(i * 180deg / 100)) / 2
  let y = signo * calc.sqrt(calc.max(0, radicando(x)))
  coordenada(x, y)
})

#let curva-consecutivos = cetz.canvas(length: 64pt, {
  import cetz.draw: *
  let xy(x, y) = (1.38 * x, y)
  let cubica(x) = x*x*x - x
  line(xy(-1.5, 0), xy(2.05, 0), stroke: 1pt + eje)
  line(xy(0, -1.95), xy(0, 1.98), stroke: 1pt + eje)
  content(xy(2.07, 0), $x$, anchor: "west", padding: 2pt)
  content(xy(0, 1.98), $y$, anchor: "west", padding: 4pt)

  for signo in (-1, 1) {
    for (desde, hasta) in ((-1, 0), (1, 1.72)) {
      line(..rama(desde, hasta, signo, cubica, xy), stroke: 2.6pt + tinta)
    }
  }
  for x in (-1, 0, 1) {
    circle(xy(x, 0), radius: 4.3pt, fill: naranja, stroke: 0.8pt + tinta)
  }
  content(xy(-1.04, -0.03), $-1$, anchor: "north-east", padding: 2pt)
  content(xy(0.03, -0.03), $0$, anchor: "north-west", padding: 2pt)
  content(xy(0.97, -0.03), $1$, anchor: "north-east", padding: 2pt)
})

#let tangente(paso) = cetz.canvas(length: 1pt, {
  import cetz.draw: *
  let xy(x, y) = (x * 19.5, y * 8.3)
  let cubica(x) = x*x*x - 36*x
  let recta(x) = (15 - x)/2
  line(xy(-7.3, 0), xy(8.45, 0), stroke: 1pt + eje)
  line(xy(0, -13.4), xy(0, 13.6), stroke: 1pt + eje)
  content(xy(8.45, 0), $x$, anchor: "west", padding: 2pt)
  content(xy(0, 13.6), $y$, anchor: "west", padding: 4pt)
  for signo in (-1, 1) {
    for (desde, hasta) in ((-6, 0), (6, 7.6)) {
      line(..rama(desde, hasta, signo, cubica, xy), stroke: 2.6pt + tinta)
    }
  }

  if paso >= 2 {
    line(xy(-7.25, recta(-7.25)), xy(8.4, recta(8.4)),
      stroke: (paint: naranja, thickness: 2pt, dash: "dashed"))
  }
  if paso >= 3 {
    circle(xy(25/4, 35/8), radius: 3.8pt, fill: white, stroke: 1.5pt + tinta)
    content(xy(25/4, 35/8), $R$, anchor: "south-east", padding: 4pt)
  }
  if paso >= 1 {
    circle(xy(-3, 9), radius: 4.4pt, fill: naranja, stroke: 0.8pt + tinta)
    content(xy(-3, 9), $P$, anchor: "south-west", padding: 5pt)
  }
})

// En y² = x³ + 1, la secante y = x + 1 pasa por (-1, 0), (0, 1) y (2, 3).
#let suma-mordell(paso) = cetz.canvas(length: 1pt, {
  import cetz.draw: *
  let xy(x, y) = (104 * x, 40 * y)
  let cubica(x) = x*x*x + 1
  line(xy(-1.42, 0), xy(2.55, 0), stroke: 1pt + eje)
  line(xy(0, -3.9), xy(0, 3.9), stroke: 1pt + eje)
  content(xy(2.55, 0), $x$, anchor: "west", padding: 2pt)
  content(xy(0, 3.9), $y$, anchor: "south-west", padding: 3pt)
  for signo in (-1, 1) {
    line(..rama(-1, 2.35, signo, cubica, xy), stroke: 2.6pt + tinta)
  }

  if paso >= 2 {
    line(xy(-1.4, -0.4), xy(2.45, 3.45),
      stroke: (paint: naranja, thickness: 2pt, dash: "dashed"))
  }
  if paso >= 3 {
    line(xy(2, 3), xy(2, -3), stroke: (paint: eje, thickness: 1.6pt, dash: "dotted"))
    circle(xy(2, -3), radius: 4.4pt, fill: naranja, stroke: 0.8pt + tinta)
    content(xy(2, -3), $P+Q$, anchor: "north-east", padding: 5pt)
  }
  if paso >= 2 {
    circle(xy(2, 3), radius: 3.8pt, fill: white, stroke: 1.5pt + tinta)
    content(xy(2, 3), $R$, anchor: "south-east", padding: 5pt)
  }
  for punto in ((-1, 0), (0, 1)) {
    circle(xy(..punto), radius: 4.4pt, fill: naranja, stroke: 0.8pt + tinta)
  }
  content(xy(-1, 0), $P$, anchor: "north-east", padding: 5pt)
  content(xy(0, 1), $Q$, anchor: "north-west", padding: 5pt)
})

// Las dos primeras filas de la sucesión en tesis.pdf, § 3.1.1.
#let cohomologia-galois = cetz.canvas(length: 1pt, {
  import cetz.draw: *
  let alto = 77
  let conexion = naranja.darken(18%)
  set-style(
    content: (padding: 5pt),
    line: (stroke: 1.15pt + tinta, mark: (end: ">")),
  )

  content((0, alto), $0$, name: "cero")
  content((150, alto), $E(QQ)[phi]$, name: "nucleo")
  content((357, alto), $E(QQ)$, name: "origen")
  content((552, alto), $E'(QQ)$, name: "destino")

  content((150, 0), $H^(1)(G_QQ,E[phi])$, name: "coh-nucleo")
  content((357, 0), $H^(1)(G_QQ,E)$, name: "coh-origen")
  content((552, 0), $H^(1)(G_QQ,E')$, name: "coh-destino")
  content((675, 0), $dots$, name: "continua")

  line("cero.east", "nucleo.west")
  line("nucleo.east", "origen.west")
  line("origen.east", "destino.west")
  content(("origen.east", 50%, "destino.west"), $phi$, anchor: "south", padding: 3pt)

  line("coh-nucleo.east", "coh-origen.west")
  line("coh-origen.east", "coh-destino.west")
  line("coh-destino.east", "continua.west")
  content(("coh-nucleo.east", 50%, "coh-origen.west"), $gamma$, anchor: "south", padding: 3pt)
  content(("coh-origen.east", 50%, "coh-destino.west"), $phi_*$, anchor: "south", padding: 3pt)

  let radio = alto / 4
  let salida = (rel: (9, 0), to: "destino.east")
  let entrada = (rel: (-9, 0), to: "coh-nucleo.west")
  let derecha = (horizontal: salida, vertical: (0, alto/2))
  let izquierda = (horizontal: entrada, vertical: (0, alto/2))
  merge-path(stroke: 1.4pt + conexion, mark: (end: ">"), {
    line("destino.east", salida, mark: none)
    arc(salida, start: 90deg, stop: -90deg, radius: radio)
    line(derecha, izquierda, mark: none)
    arc(izquierda, start: 90deg, stop: 270deg, radius: radio)
    line(entrada, "coh-nucleo.west", mark: none)
  })
  content((derecha, 50%, izquierda), text(fill: conexion, $delta$),
    anchor: "south", padding: 3pt)
})
