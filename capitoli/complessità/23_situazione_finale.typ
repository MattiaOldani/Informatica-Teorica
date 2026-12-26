// Setup

#import "../alias.typ": *
#import "@preview/fletcher:0.5.8": diagram, node, edge, shapes


// Capitolo

= Situazione finale

Dopo tutto ciò che è stato visto in queste dispense, ecco un'illustrazione che mostra qual è la situazione attuale per quanto riguarda la classificazione di problemi.

#v(12pt)

#figure({
  let u = 0.3mm // Unità di misura del disegno
  let classe(x, y, rx, ry, fill, stroke) = node(
    (x * u, -y * u),
    width: 2 * rx * u,
    height: 2 * ry * u,
    shape: shapes.ellipse,
    fill: rgb(fill),
    stroke: 0.8pt + rgb(stroke),
  )
  let etichetta(x, y, body) = node((x * u, -y * u), body)

  diagram(
    spacing: 0pt,
    node-inset: 0pt,

    // Classi, dalla più grande alla più piccola
    classe(260, 192.5, 260, 192.5, "#6e8b65", "#000000"),
    classe(210, 221.25, 190, 141.25, "#8da88a", "#241f31"),
    classe(160, 245, 120, 85, "#a4c2a5", "#6e8b65"),
    classe(140, 260, 90, 50, "#f8cecc", "#b85450"),
    classe(120, 260, 60, 40, "#c3e4c4", "#82b366"),
    classe(220, 125, 40, 25, "#fff2cc", "#d6b656"),
    classe(179, 188, 30, 20, "#ffe6cc", "#d79b00"),

    // Nomi delle classi
    etichetta(392, 92, $exptime$),
    etichetta(290, 145, $NP$),
    etichetta(240, 221, $P$),
    etichetta(201, 260, $italic("NC")$),
    etichetta(120, 260, $L$),
    etichetta(220, 125, $NPC$),
    etichetta(179, 188, $PC$),
  )
})

#v(12pt)

_NC_ è la classe di problemi risolti da *algoritmi paralleli efficienti*, ovvero algoritmi che hanno tempo parallelo _"o piccolo"_ del tempo sequenziale e un buon numero di processori.

L'unica inclusione propria dimostrata e nota è $P subset.neq exptime$, grazie al problema di decidere se una DTM si arresta entro $n$ passi. In tutti gli altri casi è universalmente accettato (_ma non dimostrato_) che le inclusioni siano proprie.
