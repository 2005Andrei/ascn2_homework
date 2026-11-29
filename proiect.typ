#let header_font = 8pt
#let content_font = 12pt
#let after_title = 2em
#let before_title = 2em
#let before_rect = 1em;

#set text(
    font: "UT Sans",
    size: content_font,
    lang: "ro",
)
#set par(
    justify: true,
    leading: 0.52em,
)


#set page(
    paper: "a4",
    margin: (x: 1.8cm, y: 2cm),
    header: context {
        if counter(page).get().first() > 1 {
            grid(
                columns: (1fr, 1fr),
                [
                    #text(header_font, fill: luma(120))[
                        Departamentul Automatică şi Tehnologia Informației \
                        Automatică şi Informatică Aplicată $dot$ ASCN
                    ]
                ],
                align(right)[
                    #text(header_font, fill: luma(120))[
                        `Scurtu Andrei`
                    ]
                ],
            )
        }
    },
    footer: context {
        if counter(page).get().first() > 1 {
            align(center, counter(page).display())
        }
    },
)



#grid(
    columns: (1fr, 1fr),
    align: (left + horizon, right + horizon),
    gutter: 0pt,
    image("./image2.png", height: 2.2cm),
    [
        #text(size: 10.5pt, weight: "semibold")[Universitatea _Transilvania_ din Brașov] \
        #v(-0.5em)
        #text(size: 10.5pt)[Facultatea de Inginerie Electrică și Știința Calculatoarelor] \
        #v(-0.5em)
        #text(size: 10.5pt)[Departamentul Automatică și Tehnologia Informației]
    ],
)


#v(5pt)
#line(length: 100%, stroke: 0.5pt + rgb("#333333"))


// #v(0pt)
// #line(length: 100%, stroke: 2pt + rgb("#003366"))
#v(1fr)

#align(center)[
    #text(size: 13pt, tracking: 2pt, fill: rgb("#555555"))[Analiza și Sinteza Circuitelor Numerice 2]
    #v(10pt)
    #text(size: 26pt, weight: "bold")[PROIECT DE DISCIPLINĂ]
    #v(10pt)
    #line(length: 40%, stroke: 1pt + rgb("#003366"))
]

#v(1fr)

#align(center)[
    #block(width: 80%)[
        #grid(
            columns: (1fr, 1fr),
            align: (left, right),
            gutter: 8pt,
            [
                #text(size: 9.5pt, fill: rgb("#555555"), tracking: 0.5pt)[TITULAR ACTIVITĂȚI DE PROIECT:] \
                #v(4pt)
                #text(size: 11.5pt, weight: "semibold")[Prof. Dr. Ing. Florin Moldoveanu]
            ],
            [
                #text(size: 9.5pt, fill: rgb("#555555"), tracking: 0.5pt)[STUDENT:] \
                #v(4pt)
                #text(size: 11.5pt, weight: "semibold")[Scurtu Andrei] \
                #text(size: 10pt, style: "italic", fill: rgb("#444444"))[Gr. 4LF443, AIA-III]
            ],
        )
    ]
]

#v(1fr)

#align(center)[
    #text(size: 11pt, weight: "semibold", tracking: 2pt)[BRAȘOV · 2026]
]

#pagebreak();

#image("ASCN II_Tema 23C-2026.pdf", page: 1)
#image("./ASCN II_Tema 23C-2026.pdf", page: 2)

// CURPINSUL ESTE AICI
#outline(title: "Cuprins");

#pagebreak()

#set heading(numbering: "1.1.")

#v(2em)

#align(center)[
    = Descrierea Proiectului
]


Un automat secvential ascinron este ...

Metoda organigramei presupune ...


