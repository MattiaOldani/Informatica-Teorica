// Setup

#import "../alias.typ": *
#import "@preview/fletcher:0.5.8": diagram, node, edge

#import "@local/typst-theorems:1.0.0": *
#show: thmrules.with(qed-symbol: $square.filled$)


// Capitolo

= $dati tilde NN$

Ci serve trovare una legge che:
+ associ biunivocamente dati a numeri e viceversa;
+ consenta di operare direttamente sui numeri per operare sui corrispondenti dati, ovvero abbia delle primitive per lavorare il numero che "riflettano" il risultato sul dato senza ripassare per il dato stesso;
+ ci consenta di dire, senza perdita di generalità, che i nostri programmi lavorano sui numeri.

== Funzione coppia di Cantor

La *funzione coppia di Cantor* è la funzione $ cantor() : NN times NN arrow.long NN^+. $ Questa funzione sfrutta due "sotto-funzioni" $ cantorsin: NN^+ arrow.long NN, quad cantordes: NN^+ arrow.long NN $ tali che: $ cantor(x, y) = n, \ cantorsin (n) = x, \ cantordes (n) = y. $

Vediamo una rappresentazione grafica della funzione di Cantor.

#v(12pt)

#figure({
  let azzurro = rgb("#007fff")
  let passo = 11.5mm
  let lato = 8mm

  // Centro della cella (riga, colonna), con -1 per le intestazioni
  let pos(r, c) = (c * passo, -r * passo)
  let cella(r, c, body) = node(pos(r, c), body, width: lato, height: lato, fill: white, layer: 1)
  let sopra(r, c) = (c * passo, -r * passo + lato / 2)
  let sotto(r, c) = (c * passo, -r * passo - lato / 2)
  let freccia(da, a, ..args) = edge(da, a, "-|>", stroke: azzurro, layer: 0, snap-to: (none, none), ..args)

  let valori = (
    ($1$, $3$, $6$, $10$, []),
    ($2$, $5$, $9$, [], []),
    ($4$, $8$, [], [], []),
    ($7$, [], [], [], []),
    ($11$, [], [], [], []),
  )

  set text(size: 9pt)

  diagram(
    spacing: 0pt,
    node-stroke: 0.6pt,
    node-inset: 0pt,
    edge-stroke: 0.6pt,

    // Intestazioni
    cella(-1, -1, []),
    edge((-passo - lato / 2, passo + lato / 2), (-passo + lato / 2, passo - lato / 2), "-", layer: 2, snap-to: (none, none)),
    node((-passo + 1.7mm, passo + 1.7mm), $y$, stroke: none, layer: 2),
    node((-passo - 1.7mm, passo - 1.7mm), $x$, stroke: none, layer: 2),
    ..range(5).map(i => (cella(-1, i, $#i$), cella(i, -1, $#i$))).flatten(),

    // Valori
    ..valori.enumerate().map(((r, riga)) => riga.enumerate().map(((c, v)) => cella(r, c, v))).flatten(),

    // Puntini
    ..range(-1, 6).map(i => cella(i, 5, $dots$)).flatten(),
    ..range(-1, 5).map(i => cella(5, i, $dots$)).flatten(),

    // Enumerazione delle diagonali
    freccia(sotto(0, 0), sopra(1, 0)),
    ..range(1, 4)
      .map(z => (
        ..range(z).map(y => freccia(sopra(z - y, y), sotto(z - y - 1, y + 1))),
        freccia(sotto(0, z), sopra(z + 1, 0)),
      ))
      .flatten(),
    freccia(sopra(4, 0), sotto(0, 4), dash: "dashed"),
    freccia(sotto(0, 4), sopra(5, 0), dash: "dashed"),
    freccia(sopra(5, 0), sotto(0, 5), dash: "dashed"),
  )
})

#v(12pt)

Come vediamo, $cantor(x, y)$ rappresenta il valore all'incrocio tra la $x$-esima riga e la $y$-esima colonna.

La tabella viene riempita _diagonale per diagonale_ (non principale). Il procedimento è il seguente:
+ sia $x=0$;
+ partendo dalla cella $(x,0)$ si enumerano le celle della diagonale identificata da $(x,0)$ e da $(0,x)$;
+ si incrementa $x$ di $1$ e si ripete dal punto $2$.

La funzione deve essere sia iniettiva sia suriettiva, quindi:
- non posso avere celle con lo stesso numero (iniettività);
- ogni numero in $NN^+$ deve comparire (surriettività).

Entrambe le proprietà sono soddisfatte, in quanto numeriamo in maniera incrementale e ogni numero prima o poi compare in una cella, quindi ho una coppia che lo genera.

=== Forma analitica della funzione coppia

Cerchiamo di formalizzare la costruzione di questi numeri, dato che non è molto comodo costruire ogni volta la tabella. Notiamo che vale la seguente relazione: $ cantor(x, y) = cantor(x+y, 0) + y. $

#v(12pt)

#figure({
  let azzurro = rgb("#007fff")
  let passo = 15mm

  // Centro della cella (riga, colonna), con -1 per le intestazioni
  let pos(r, c) = (c * passo, -r * passo)
  let cella(r, c, body) = node(pos(r, c), body, width: passo, height: passo)
  let freccia(da, a, ..args) = edge(da, a, "<|-|>", stroke: azzurro, snap-to: (none, none), ..args)

  let valori = (
    ([], [], []),
    ([], [], cantor($x$, $y$)),
    ([], [], []),
    (cantor($x + y$, $0$), [], []),
  )

  set text(size: 9pt)

  diagram(
    spacing: 0pt,
    node-stroke: 0.6pt,
    node-inset: 0pt,
    edge-stroke: 0.6pt,

    // Intestazioni
    ..($0$, $dots$, $y$).enumerate().map(((c, v)) => cella(-1, c, v)),
    ..($dots$, $x$, $dots$, $x + y$).enumerate().map(((r, v)) => cella(r, -1, v)),

    // Valori
    ..valori.enumerate().map(((r, riga)) => riga.enumerate().map(((c, v)) => cella(r, c, v))).flatten(),

    // Distanze tra le due celle
    freccia((0mm, 1.75 * passo), (2 * passo, 1.75 * passo), label: $y$, label-side: left),
    freccia((-1.75 * passo, -3 * passo), (-1.75 * passo, -passo), label: $y$, label-side: left),
    freccia((0.5 * passo, -2.5 * passo), (1.5 * passo, -1.5 * passo)),
    freccia((0.5 * passo, -3 * passo), (2 * passo, -1.5 * passo), bend: -45deg, label: $y$, label-side: right),
  )
})

#v(12pt)

In questo modo il calcolo della funzione coppia si riduce al calcolo di $cantor(x+y, 0)$.

Chiamiamo $x+ y = z$ e con la prossima immagine osserviamo un'altra proprietà.

#v(12pt)

#figure({
  let passo = 9.5mm
  let lato = 5.5mm

  // Centro della cella (riga, colonna), con -1 per le intestazioni
  let cella(r, c, body) = node((c * passo, -r * passo), body, width: lato, height: lato)
  let freccia(da, a, tipo, colore) = edge(da, a, tipo, stroke: colore, snap-to: (none, none))

  let righe = ($0$, $1$, $2$, $3$, $4$, $5$, $dots$)
  let valori = ($1$, $2$, $4$, $7$, $11$, $16$, $dots$)

  set text(size: 8pt)

  diagram(
    spacing: 0pt,
    node-stroke: 0.6pt,
    node-inset: 0pt,
    edge-stroke: 0.6pt,

    // Celle
    cella(-1, 0, $0$),
    cella(-1, 1, $dots$),
    ..range(7).map(r => (cella(r, -1, righe.at(r)), cella(r, 0, valori.at(r)), cella(r, 1, $dots$))).flatten(),

    // Somma di z e del valore precedente
    ..range(1, 7)
      .map(r => (
        freccia(
          (-passo + lato / 2, -r * passo + lato / 2),
          (-lato / 2, -(r - 1) * passo - lato / 2),
          "<|-|>",
          rgb("#007fff"),
        ),
        freccia((-passo + lato / 2, -r * passo), (-lato / 2, -r * passo), "-|>", rgb("#009900")),
      ))
      .flatten(),
  )
})

#v(12pt)

Ogni cella $cantor(z, 0)$ la si può calcolare come la somma di $z$ e $cantor(z-1, 0)$: $ cantor(z, 0) &= z + cantor(z-1, 0) = \ &= z + (z-1) + cantor(z-2, 0) = \ &= z + (z-1) + dots + 1 + cantor(0, 0) = \ &= z + (z-1) + dots + 1 + 1 = \ &= sum_(i=1)^z i + 1 = frac(z(z+1), 2) + 1. $

Questa forma è molto più compatta ed evita il calcolo di tutti i singoli $cantor(z, 0)$.

Mettiamo insieme le due proprietà per ottenere la formula analitica della funzione coppia: $ cantor(x, y) = cantor(x+y, 0) + y = frac((x+y)(x+y+1), 2) + y + 1. $

=== Forma analitica di sin e des

Vogliamo fare lo stesso per $cantorsin$ e $cantordes$, per poter computare l'inversa della funzione di Cantor dato $n$.

Grazie alle osservazioni precedenti, sappiamo che: $ n = y + cantor(gamma, 0) space & arrow.long.double space y = n - cantor(gamma, 0), \ gamma = x + y space & arrow.long.double space x = gamma - y. $

Trovando il valore $gamma$ possiamo anche trovare i valori di $x$ e $y$.

Notiamo come $gamma$ sia il "punto di attacco" della diagonale che contiene $n$, quindi: $ gamma = max{z in NN bar.v cantor(z, 0) lt.eq n}, $ perché tra tutti i punti di attacco $cantor(z, 0)$ voglio esattamente la diagonale che contiene $n$.

Risolviamo quindi la disequazione: $ cantor(z, 0) lt.eq n & arrow.long.double frac(z(z+1), 2) + 1 lt.eq n \ & arrow.long.double z^2 + z - 2n + 2 lt.eq 0 \ & arrow.long.double z_(1,2) = frac(-1 plus.minus sqrt(1 + 8n - 8), 2) \ & arrow.long.double frac(-1 - sqrt(8n - 7), 2) lt.eq z lt.eq frac(-1 + sqrt(8n - 7), 2). $

Come valore di $gamma$ scegliamo $ gamma = floor(frac(-1 + sqrt(8n - 7), 2)). $

Ora che abbiamo $gamma$, possiamo definire le funzioni $cantorsin$ e $cantordes$ in questo modo: $ cantordes(n) = y = n - cantor(gamma, 0) = n - frac(gamma (gamma + 1), 2) - 1, \ cantorsin(n) = x = gamma - y. $

=== $NN times NN tilde NN$

Grazie alla funzione coppia di Cantor, possiamo dimostrare un risultato importante.

#theorem()[
  $NN times NN tilde NN^+$.
]

#theorem-proof()[
  La funzione di Cantor è una funzione biiettiva tra l'insieme $NN times NN$ e l'insieme $NN^+$, quindi i due insiemi sono isomorfi.
]

Estendiamo adesso il risultato all'interno insieme $NN$, ovvero:

#theorem()[
  $NN times NN tilde NN$.
]

#theorem-proof()[
  Definiamo la funzione $ [,]: NN times NN arrow.long NN $ tale che $ [x,y] = cantor(x, y) - 1. $

  Questa funzione è anch'essa biiettiva, quindi i due insiemi sono isomorfi.
]

Grazie a questi risultati si può dimostrare anche che $QQ tilde NN$, infatti i numeri razionali li possiamo rappresentare come coppie $("num", "den")$ e, in generale, tutte le tuple sono isomorfe a $NN$, basta iterare in qualche modo la funzione coppia di Cantor.

== Dimostrazione $dati tilde NN$

È intuibile come i risultati ottenuti fino a questo punto ci permettono di dire che ogni dato è trasformabile in un numero, che può essere soggetto a trasformazioni e manipolazioni matematiche.

Tuttavia, la dimostrazione _formale_ non verrà fatta, anche se verranno fatti esempi di alcune strutture dati che possono essere trasformate in un numero tramite la funzione coppia di Cantor. Vedremo come ogni struttura dati verrà manipolata e trasformata in una coppia $(x,y)$ per poterla applicare alla funzione coppia.

== Applicazione alle strutture dati

Le *liste* sono le strutture dati più utilizzate nei programmi. In generale non ne è nota la grandezza, di conseguenza dobbiamo trovare un modo, soprattutto durante la applicazione di $cantorsin$ e $cantordes$, per capire quando abbiamo esaurito gli elementi della lista.

Codifichiamo la lista $[x_1, dots, x_n]$ con: $ cantor(x_1, dots, x_n) = cantor(x_1, cantor(x_2, cantor(dots cantor(x_n, 0) dots))) . $

Ad esempio, la codifica della lista $M = [1,2,5]$ risulta essere: $ cantor(1, 2, 5) &= cantor(1, cantor(2, cantor(5, 0))) \ &= cantor(1, cantor(2, 16)) \ &= cantor(1, 188) \ &= 18144. $

Per decodificare la lista $M$, applichiamo le funzioni $cantorsin$ e $cantordes$ al risultato precedente. Alla prima iterazione otterremo il primo elemento della lista e la restante parte ancora da decodificare.

_Quando ci fermiamo?_ Durante la creazione della codifica di $M$ abbiamo inserito un _"tappo"_, ovvero la prima iterazione della funzione coppia $cantor(x_n, 0)$. Questo ci indica che quando $cantordes(M)$ sarà uguale a $0$, ci dovremo fermare.

_Cosa succede se abbiamo uno $0$ nella lista?_ Non ci sono problemi: il controllo avviene sulla funzione $cantordes$, che restituisce la _somma parziale_ e non sulla funzione $cantorsin$, che restituisce i valori della lista.

Possiamo anche pensare delle implementazioni di queste funzioni. Assumiamo che:
- $0$ codifichi la lista nulla;
- esistano delle routine per $cantor()$, $cantorsin$ e $cantordes$.

#v(12pt)

#grid(
  columns: (1fr, 1fr),
  align(center)[
    Codifica
    ```python
    def encode(numbers: list[int]) -> int:
      k = 0
      for i in range(n,0,-1):
        xi = numbers[i]
        k = <xi,k>
      return k
    ```
  ],
  align(center)[
    Decodifica
    ```python
    def decode(n: int) -> list[int]:
      numbers = []
      while True:
        left, n = sin(n), des(n)
        numbers.append(left)
        if n == 0:
          break
      return numbers
    ```
  ],
)

#v(12pt)

Un metodo molto utile delle liste è quello che ritorna la sua *lunghezza*:

#align(center)[
  ```python
  def length(n: int) -> int:
    return 0 if n == 0 else 1 + length(des(n))
  ```
]

Infine, definiamo la funzione *proiezione* come: $ op(pi)(t,n) = cases(-1 quad & text("se") t > op("length")(n) or t lt.eq 0, x_t & text("altrimenti")) $

e la sua implementazione:

#align(center)[
  ```python
  def proj(t: int, n: int) -> int:
    if t <= 0 or t > length(n):
      return -1
    else:
      if t == 1:
        return sin(n)
      else:
        return proj(t-1, des(n))
  ```
]

Per gli *array* il discorso è più semplice, in quanto la dimensione è nota a priori. Di conseguenza, non necessitiamo di un carattere di fine sequenza. Dunque avremo che l'array ${x_1, dots, x_n}$ viene codificato con: $ {x_1, dots, x_n} = cantor(x_1, cantor(dots, cantor(x_(n-1), x_n)) dots). $

Per quanto riguarda *matrici* l'approccio utilizzato codifica singolarmente le righe e successivamente codifica i risultati ottenuti come se fossero un array di dimensione uguale al numero di righe.

#set math.mat(delim: "[")

Ad esempio, la matrice: $ mat(x_11, x_12, x_13; x_21, x_22, x_23; x_31, x_32, x_33) $ viene codificata in: $ mat(x_11, x_12, x_13; x_21, x_22, x_23; x_31, x_32, x_33) = cantor(cantor(x_11, x_12, x_13), cantor(x_21, x_22, x_23), cantor(x_31, x_32, x_33)). $

Consideriamo il seguente grafo.

#v(12pt)

#figure(
  diagram(
    spacing: 0pt,
    node-stroke: 0.6pt,
    node-shape: circle,
    edge-stroke: 1.2pt,

    // Vertici
    node((-16mm, 0mm), $1$, radius: 4mm, name: <v1>),
    node((0mm, 16mm), $2$, radius: 4mm, name: <v2>),
    node((0mm, -16mm), $3$, radius: 4mm, name: <v3>),
    node((16mm, 0mm), $4$, radius: 4mm, name: <v4>),

    // Archi
    edge(<v1>, <v2>, "-"),
    edge(<v1>, <v3>, "-"),
    edge(<v1>, <v4>, "-"),
    edge(<v2>, <v3>, "-"),
    edge(<v3>, <v4>, "-"),
  ),
)

#v(12pt)

I *grafi* sono rappresentati principalmente in due modi:
- *liste di adiacenza dei vertici*: per ogni vertice si ha una lista che contiene gli identificatori dei vertici collegati direttamente con esso. Il grafo precedente ha $ {1:[2,3,4], 2:[1,3], 3:[1,2,4], 4:[1,3]} $ come lista di adiacenza, e la sua codifica si calcola come: $ cantor(cantor(2, 3, 4), cantor(1, 3), cantor(1, 2, 4), cantor(1, 3)). $ Questa soluzione esegue prima la codifica di ogni lista di adiacenza e poi la codifica dei risultati del passo precedente.
- *matrice di adiacenza*: per ogni cella $m_(i j)$ della matrice $|V| times |V|$, dove $V$ è l'insieme dei vertici, si ha: $ m_(i,j) = cases(1 & quad "se esiste un arco dal vertice " i " al vertice " j, 0 & quad "altrimenti"). $
  Essendo questa una matrice, la andiamo a codificare come già descritto.

== Applicazione ai dati reali

Una volta visto come codificare le principali strutture dati, è facile trovare delle vie per codificare qualsiasi tipo di dato in un numero. Vediamo alcuni esempi.

Dato un *testo*, possiamo ottenere la sua codifica nel seguente modo:
+ trasformiamo il testo in una lista di numeri tramite la codifica ASCII dei singoli caratteri;
+ sfruttiamo l'idea dietro la codifica delle liste per codificare quanto ottenuto.

Per esempio: $ "ciao" = [99, 105, 97, 111] = cantor(99, cantor(105, cantor(97, cantor(111, 0)))). $

Potremmo chiederci:
- _Il codificatore proposto è un buon compressore?_ \ No, si vede facilmente che il numero ottenuto tramite la funzione coppia (o la sua concatenazione) sia generalmente molto grande, e che i bit necessari a rappresentarlo crescano esponenzialmente sulla lunghezza dell'input. Ne segue che questo è un *pessimo modo per comprimere messaggi*.
- _Il codificatore proposto è un buon sistema crittografico?_ \ La natura stessa del processo garantisce la possibilità di trovare un modo per decifrare in modo analitico, di conseguenza chiunque potrebbe, in poco tempo, decifrare il mio messaggio. Inoltre, questo metodo è molto sensibile agli errori.

Dato un *suono*, possiamo _campionare_ il suo segnale elettrico a intervalli di tempo regolari e codificare la sequenza dei valori campionati tramite liste o array.

Per codificare le *immagini* esistono diverse tecniche, ma la più usata è la *bitmap*: ogni pixel contiene la codifica numerica di un colore, quindi posso codificare separatamente ogni pixel e poi codificare i singoli risultati insieme tramite liste o array.

Abbiamo mostrato come i dati possano essere sostituiti da delle codifiche numeriche ad essi associate.\
Di conseguenza, possiamo sostituire tutte le funzioni $f: dati arrow.long dati_bot$ con delle funzioni $f': NN arrow NN_bot$. In altre parole, l'universo dei problemi per i quali cerchiamo una soluzione automatica è rappresentabile dall'insieme $NN_bot^NN.$
