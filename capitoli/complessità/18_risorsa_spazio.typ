// Setup

#import "../alias.typ": *
#import "@preview/fletcher:0.5.8": diagram, node, edge


// Capitolo

= Spazio di memoria

Veniamo ora alla formalizzazione dell'altra importante risorsa di calcolo, ovvero lo *spazio di memoria*, inteso come quantità di memoria occupata durante la computazione.

== Complessità in spazio (1)

Data la DTM $M = (Q, Sigma, Gamma, delta, q_0, F)$ ed una stringa $x in Sigma^*$, chiamiamo $S(x)$ il numero di celle del nastro occupate (visitate, _sporcate_) durante la computazione di $M$ su $x$. Questo numero potrebbe anche essere _infinito_. La *complessità in spazio* di $M$ (_worst case_) è la funzione $s : NN arrow.long NN$ definita come $ s(n) = max{S(x) bar.v x in Sigma^* and |x| = n}. $

Da questa definizione è chiaro che, in ogni MDT, $s(n) gt.eq n$ in quanto dovrò sempre occupare almeno spazio $n$ lineare per mantenere l'input sul nastro, ma è molto probabile che le celle effettive che _sporco_ sono molte meno delle celle occupate dall'input.

_Come non considerare l'interferenza dovuta all'input?_

Per avere complessità anche sublineari, potremmo modificare leggermente la macchina e separare le operazioni del nastro, ovvero utilizzare due nastri diversi per la lettura e per la computazione:
- il *nastro di lettura* è read-only con testina two-way read-only;
- il *nastro di lavoro* è invece read-write con testina two-way.

#v(12pt)

#figure({
  let lato = 8mm
  let centro = 3.5 * lato // Asse del controllo e dell'interruzione
  let lavoro = -52mm // Altezza del nastro di lavoro
  let corsivo = text.with(font: "New Computer Modern", style: "italic")
  let linea(..punti) = edge(..punti, "-", snap-to: (none, none))

  // Nastro con una cella interrotta, larga il doppio, tra la terza e la quarta
  let nastro(y, simboli) = {
    let (su, giu) = (y + lato / 2, y - lato / 2)

    for (i, simbolo) in simboli.enumerate() {
      let colonna = if i < 3 { i } else { i + 2 }
      (node((colonna * lato, y), simbolo, width: lato, height: lato, stroke: 0.6pt),)
    }

    // Bordi e interruzione
    for (inizio, fine, dx) in ((2.5 * lato, centro, -0.7mm), (4.5 * lato, centro, 0.7mm)) {
      (
        linea((inizio, su), (fine + dx + 1mm, su)),
        linea((inizio, giu), (fine + dx - 1mm, giu)),
        linea(
          (fine + dx + 1mm, su),
          (fine + dx - 1mm, y),
          (fine + dx + 1mm, y),
          (fine + dx - 1mm, giu),
        ),
      )
    }
  }

  diagram(
    spacing: 0pt,
    node-inset: 0pt,
    edge-stroke: 0.6pt,
    edge-corner-radius: none,

    // Nastro di lettura
    ..nastro(0mm, ($cent$, $x_1$, $x_2$, $x_n$, $dollar$)),
    node((6.5 * lato + 24mm, 0mm), corsivo[nastro di sola lettura]),

    // Nastro di lavoro, illimitato a destra
    ..nastro(lavoro, ([],) * 5),
    linea((6.5 * lato, lavoro + lato / 2), (7.8 * lato, lavoro + lato / 2)),
    linea((6.5 * lato, lavoro - lato / 2), (7.8 * lato, lavoro - lato / 2)),
    node((7.15 * lato, lavoro), $dots.c$),
    node((7.8 * lato + 18mm, lavoro), corsivo[nastro di lavoro]),

    // Controllo a stati finiti
    node(
      (centro, lavoro / 2),
      align(center, corsivo[controllo \ a \ stati finiti]),
      width: 26mm,
      height: 16mm,
      stroke: 0.6pt,
    ),

    // Testine
    edge(
      (centro, lavoro / 2 + 8mm),
      (centro, lavoro / 2 + 15mm),
      (lato, lavoro / 2 + 15mm),
      (lato, -lato / 2),
      "-|>",
      snap-to: (none, none),
    ),
    edge(
      (centro, lavoro / 2 - 8mm),
      (centro, lavoro / 2 - 15mm),
      (lato, lavoro / 2 - 15mm),
      (lato, lavoro + lato / 2),
      "-|>",
      snap-to: (none, none),
    ),
    node((centro + 22mm, lavoro / 2 + 13mm), corsivo[testina di sola lettura]),
  )
})

#v(12pt)

La stringa in input è delimitata dai caratteri $cent$ e $dollar$ tali che $cent,dollar in.not Sigma$.

La definizione formale di questa nuova macchina è $ M = (Q, Sigma union {cent, dollar}, Gamma, delta, q_0, F), $ in cui tutto è analogo alle macchine di Turing viste finora, tranne per la funzione di transizione $delta$, ora definita come $ delta : Q times (Sigma union {cent, dollar}) times Gamma arrow.long Q times (Gamma without {blank}) times {-1, 0, 1}^2 $ con la quale $M$:
+ legge un simbolo sia dal nastro di input sia dal nastro di lavoro;
+ calcola lo stato prossimo dati i simboli letti e lo stato attuale;
+ modifica il nastro di lavoro;
+ comanda il moto delle due testine.

Anche la definizione di configurazione va leggermente modificata: ora, infatti, una *configurazione* di $M$ è una quadrupla $ C = chevron.l q, i, j, w chevron.r $ in cui:
- $q$ è lo stato corrente;
- $i$ e $j$ sono le posizioni della testina di input e della testina di lavoro;
- $w$ è il contenuto non blank del nastro di lavoro.

Non serve più salvare l'input perché, essendo il nastro read-only, non cambia mai.

Gli altri concetti (_computazione, accettazione, linguaggio accettato, complessità in tempo, eccetera_) rimangono inalterati con questo modello.

== Complessità in spazio (2)

A questo punto possiamo ridefinire la complessità in spazio per queste nuove macchine di Turing.

Per ogni stringa $x in Sigma^*$, il valore $S(x)$ è ora dato dal numero di celle _del solo nastro di lavoro_ visitate da $M$ durante la computazione di $x$. Dunque, la *complessità in spazio deterministica* $s(n)$ di $M$ è da intendersi come il massimo numero di celle visitate nel nastro di lavoro durante la computazione di stringhe di lunghezza $n$, quindi come prima $ s(n) = max{S(x) bar.v x in Sigma^* and abs(x) = n}. $

In questo modo misuriamo solo lo spazio di lavoro, che quindi può essere anche sublineare.

== Linguaggi e funzioni

Il linguaggio $L subset.eq Sigma^*$ è riconosciuto in *spazio deterministico* $f(n)$ se e solo se esiste una DTM $M$ tale che:
+ $L = L_M$;
+ $s(n) lt.eq f(n)$.

Per il caso specifico del *calcolo di funzioni*, solitamente si considera una terza macchina di Turing, in cui è presente un _terzo nastro_ dedicato alla sola scrittura dell'output della funzione da calcolare. Questa aggiunta ci permette di conteggiare effettivamente lo spazio per l'output e di non interferire con il nastro di lavoro.

Una funzione $f : Sigma^* arrow.long Gamma^*$ viene calcolata con *complessità in spazio $s(n)$* dalla DTM $M$ se e solo se _su ogni input x di lunghezza n_ la computazione di $M$ occupa non più di $s(n)$ celle dal nastro di lavoro.

Sfruttando queste definizioni, possiamo ovviamente definire la complessità in spazio per il riconoscimento di insiemi e per la funzione soluzione di problemi di decisione.

== Classi di complessità

Per ogni funzione $f : NN arrow.long NN$ definiamo $ dspace(f(n)) $ la *classe dei linguaggi accettati da DTM in spazio deterministico* $O(f(n))$.

Chiamiamo invece $ fspace(f(n)) $ *classe delle funzioni calcolate da DTM in spazio deterministico* $O(f(n))$.

Notiamo che le classi $dspace$ e $fspace$ *non* cambiano se aggiungiamo alle nostre DTM un _numero costante di nastri di lavoro_. Se può essere comodo possiamo quindi utilizzare DTM con $k$ nastri di lavoro aggiuntivi, separando anche il nastro di input da quello di output.

Ad esempio, riprendiamo la DTM $M$ per il linguaggio $L_"PARI" = 1 {0,1}^* 0 union 0$. Abbiamo già visto che $L_"PARI" in dtime(n)$. _E lo spazio?_

A dire il vero, non viene occupato spazio, in quanto tutto può essere fatto usando solamente gli stati. Infatti, $L_"PARI"$ è un linguaggio *regolare* e si può dimostrare che $ "REG" = dspace(1). $ In poche parole, stiamo buttando via il nastro di lavoro, trasformando la DTM in un *automa a stati finiti*. Per _buttarlo via_ devo però aumentare il numero di stati: infatti, le informazioni che _buttiamo_ dal nastro di lavoro vanno codificate in stati, che quindi aumentano di numero.

Se ad esempio consideriamo la DTM $M$ che dice se una parola è palindroma o no, essa avrà $t(n) = n^2$, _ma lo spazio?_

Dobbiamo cercare di capire che valori possono assumere i numeri che scriviamo durante la computazione. Tra $i$ e $j$, il numero più grande è sempre $j$, che al massimo vale $n$, di conseguenza $ s(n) = O(n). $ Possiamo fare meglio: questa rappresentazione scelta è *unaria*, perché _sporco_ un numero di celle esattamente uguale a $n$. Usando una rappresentazione *binaria*, il numero di celle di cui abbiamo bisogno è il numero di bit necessari a rappresentare $n$, ovvero $ s(n) = O(log(n)). $

_Possiamo usare una base del logaritmo più alta per abbassare la complessità_?

No, perché qualsiasi logaritmo può essere trasformato in un altro a meno di una costante moltiplicativa, quindi è indifferente la base utilizzata.

Ad esempio, $ O(log_2(n)) = O(frac(log_(100)(n), log_(100)(2))) = O(log_(100)(n)). $

Quindi, $ L_"PAL" in dtime(n^2) $ e $ L_"PAL" in dspace(log(n)). $

_Possiamo essere più veloci?_

Un algoritmo più "veloce" di quello che abbiamo visto, è il seguente.

#align(center)[
  #table(
    columns: (60%, 20%, 20%),
    inset: 10pt,
    align: horizon,
    [*Istruzione*], [*Tempo*], [*Spazio*],
    [Copia la stringa di input sul nastro di lavoro], [$n$], [$n$],
    [Sposta la testina del nastro di input in prima posizione (quella del nastro di lavoro sarà alla fine)], [$n$], [-],
    [Confronta i due caratteri, avanzando al testina di input e retrocedendo quella di lavoro], [$n$], [-],
    [Accetta se tutti i confronti tornano, altrimenti rifiuta], [$t(n) = O(n)$], [$s(n) = O(n)$],
  )
]

Questo ci mostra come abbiamo avuto un gran miglioramento per la risorsa tempo, a discapito della risorsa spazio. Spesso (_ma non sempre_) migliorare una risorsa porta al peggioramento di un'altra.

Esistono quindi diversi algoritmi per un dato problema che ottimizzano solo una delle due risorse a disposizione. Per il linguaggio $L_"PAL"$ si dimostra che $ t(n) dot s(n) = Omega(n^2). $

== Efficienza in termini di spazio

Definiamo:
- $L = dspace(log(n))$ classe dei linguaggi accettati in spazio deterministico $O(log(n))$;
- $fl = fspace(log(n))$ classe delle funzioni calcolate in spazio deterministico $O(log(n))$.

L e FL sono universalmente considerati i *problemi risolti efficientemente in termini di spazio*.

Finora, abbiamo stabilito due sinonimie:
- efficiente _in tempo_ se e solo se il _tempo è polinomiale_;
- efficiente _in spazio_ se e solo se lo _spazio è logaritmico_.

Entrambe le affermazioni trovano ragioni di carattere pratico, composizionale e di robustezza, come visto nella lezione scorsa per la risorsa tempo.

Per lo spazio, le motivazioni sono le seguenti:
- *pratico*: operare in spazio logaritmico (_sublineare_) significa saper gestire grandi moli di dati senza doverle copiare totalmente in memoria centrale (che potrebbe anche non riuscire a contenerli tutti) usando algoritmi sofisticati che si servono, ad esempio, di tecniche per fissare posizioni sull'input o contare parti dell'input (in generale procedure che siano logaritmiche in spazio).\
  I dati diventano facilmente grandi e bisogna avere algoritmi che utilizzino poca memoria.
- *composizionale*: i programmi efficienti in spazio che richiamano routine efficienti in spazio, rimangono efficienti in spazio;
- *robustezza*: le classi L e FL rimangono invariate, a prescindere dai modelli di calcolo utilizzati, ad esempio DTM multi-nastro, RAM, WHILE, etc.

== Tesi di Church-Turing estesa

Come per il tempo, la *tesi di Church-Turing estesa per lo spazio* afferma che la classe dei problemi efficientemente risolubili in spazio coincide con la classe dei problemi risolti in spazio logaritmico su DTM.

Vediamo alcuni esempi di problemi risolti efficientemente in spazio:
- in L:
  - testare la raggiungibilità tra due nodi di un grafo non diretto;
  - parsing dei linguaggi regolari;
  - parsing dei linguaggi context-free (quasi: attualmente è $s(n) = O(log^2 n)$;
- in FL:
  - operazioni aritmetiche;
  - permanenti di matrici booleane;
  - aritmetica modulare;

Se un problema è in L o FL è anche efficientemente *parallelizzabile*. Al momento non esistono compilatori perfettamente parallelizzabili.
