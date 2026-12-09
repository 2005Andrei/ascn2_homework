#import "@preview/cetz:0.4.2"

#let q3 = $y_3$
#let q2 = $y_2$
#let q1 = $y_1$
#let q0 = $y_0$
#let xn = $overline(x)$
#let cu = $"CU"$
#let cd = $"CD"$

// secventa de numarare = valoarea iesirilor Z3Z2Z1Z0 in starea S_k (numarul afisat)
#let seq = (0, 5, 3, 11, 7, 14, 1, 9, 2, 12, 6, 13, 15, 10, 4, 8)
// codul starii S_k (variabilele de stare y3y2y1y0): cod Gray reflectat, Gray(k) = k xor (k >> 1)
// doua stari consecutive (si S15 -> S0) difera printr-un singur bit => toate tranzitiile sunt adiacente
#let cod = (0, 1, 3, 2, 6, 7, 5, 4, 12, 13, 15, 14, 10, 11, 9, 8)
#let nxt(k) = calc.rem(k + 1, 16)
#let prv(k) = calc.rem(k + 15, 16)
#let pos-of(v) = seq.position(x => x == v)
// indicele starii care are codul c
#let st-of(c) = cod.position(v => v == c)
#let bit(n, i) = calc.rem(calc.quo(n, calc.pow(2, i)), 2)
#let bits(n, w) = range(w - 1, -1, step: -1).map(i => str(bit(n, i))).join()

#let header_font = 8pt
#let content_font = 12pt
#let after_title = 2em
#let before_title = 2em
#let before_rect = 1em;


#set heading(numbering: "1.1.")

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
    image("./uni-logo.png", height: 2.2cm),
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

// cerinta

#image("ASCN II_Tema 23C-2026.pdf", page: 1)
#image("./ASCN II_Tema 23C-2026.pdf", page: 2)

#outline(title: "Cuprins");

#pagebreak()

#set heading(numbering: "1.1.")

#let cerinta(body) = rect(
    fill: luma(220),
    inset: 12pt,
    radius: 4pt,
    width: 100%,
)[
    #text(weight: "bold")[`Cerinta Rezolvata in aceasta Sectiune:`]
    #body
]

#let cols2(body1, body2) = grid(
    columns: (1fr, 1.3fr),
    gutter: 2em,
    align: horizon,
    [
        #body1
    ],
    [
        #body2
    ],
)

#let gray2 = (0, 1, 3, 2)

// diagrama Karnaugh 4 x 4: coloane y3y2, linii y1y0 (ordinea 00, 01, 11, 10);
// cell(s) da continutul celulei cu codul s, fill-fn(s) culoarea ei (optional); plain: fara figure
#let kmap(cell, caption: none, w: 3.4em, h: 2.6em, fill-fn: none, plain: false) = {
    let t = table(
        columns: (auto, w, w, w, w),
        rows: (auto, h, h, h, h),
        align: center + horizon,
        stroke: 0.5pt + luma(150),
        fill: (col, row) => if fill-fn == none or col == 0 or row == 0 { none } else {
            fill-fn(gray2.at(col - 1) * 4 + gray2.at(row - 1))
        },
        table.header(box[#text(size: 0.9em)[*#q1#q0 \\ #q3#q2*]], ..gray2.map(c => [*#bits(c, 2)*])),
        ..for r in gray2 {
            (
                [*#bits(r, 2)*],
                ..for c in gray2 {
                    let s = c * 4 + r
                    (
                        [
                            #place(top + right, dx: 3pt, dy: -3pt)[#text(size: 0.55em, fill: luma(120))[#s]]
                            #cell(s)
                        ],
                    )
                },
            )
        },
    )
    if plain { t } else { figure(t, kind: image, caption: caption) }
}

// valoarea bitului b al starii urmatoare pentru starea cu codul s, ca simbol: "0", "1", "x" sau "xn" (x negat)
#let sym-next(s, b) = {
    let k = st-of(s)
    let u = bit(cod.at(nxt(k)), b)
    let d = bit(cod.at(prv(k)), b)
    if u == d { str(u) } else if u == 1 { "x" } else { "xn" }
}
// afisarea unui simbol intr-o celula: "*" = 1 considerat indiferent (pasul II), "-" = combinatie indiferenta
#let sym-show(v) = if v == "x" { $x$ } else if v == "xn" { $overline(x)$ } else if v == "*" { $*$ } else if (
    v == "-"
) { [--] } else { v }
#let next-bit(s, b) = sym-show(sym-next(s, b))
#let sym-not(v) = ("0": "1", "1": "0", "x": "xn", "xn": "x").at(v)

// diagramele VID ale functiilor de excitatie
// D:  D_i = y_i (t+1)
// JK: y_i = 0 -> J_i = y_i (t+1), K_i = indiferent;  y_i = 1 -> J_i = indiferent, K_i = negatul lui y_i (t+1)
#let sym-D(i) = s => sym-next(s, i)
#let sym-J(i) = s => if bit(s, i) == 0 { sym-next(s, i) } else { "-" }
#let sym-K(i) = s => if bit(s, i) == 1 { sym-not(sym-next(s, i)) } else { "-" }

// un termen dat ca text, de exemplu "y3 ~y1 ~y0" (~ = negat), scris in sintaxa math
#let tm-str(t) = {
    t
        .split(" ")
        .map(tok => {
            let v = tok.trim("~")
            let m = if v == "x" { "x" } else { "y_" + v.slice(1) }
            if tok.starts-with("~") { "overline(" + m + ")" } else { m }
        })
        .join(" thin ")
}
#let mth(str) = eval("$" + str + "$")
// valoarea unui termen pentru celula s si valoarea xv a variabilei x
#let tm-val(t, s, xv) = {
    t
        .split(" ")
        .all(tok => {
            let v = tok.trim("~")
            let val = if v == "x" { xv } else { bit(s, int(v.slice(1))) }
            if tok.starts-with("~") { val == 0 } else { val == 1 }
        })
}
#let var-str(v) = if v == "x" { "x thin " } else if v == "xn" { "overline(x) thin " } else { "" }

// verificare: gruparile reproduc exact diagrama (in afara combinatiilor indiferente),
// iar fiecare grupare contine exact celulele subcubului descris de termenul ei
#let verifica(f, groups) = {
    for g in groups {
        let cub = range(16).filter(s => tm-val(g.t, s, 0))
        assert(cub == g.c.sorted(), message: "grupare gresita: " + g.t)
    }
    for s in range(16) {
        for xv in (0, 1) {
            let v = f(s)
            if v != "-" {
                let tinta = v == "1" or (v == "x" and xv == 1) or (v == "xn" and xv == 0)
                let e = groups.any(g => (
                    (g.v == "1" or (g.v == "x" and xv == 1) or (g.v == "xn" and xv == 0)) and tm-val(g.t, s, xv)
                ))
                assert(e == tinta, message: "functie gresita in celula " + str(s))
            }
        }
    }
}

// expresia finala: termenii fara x, apoi x(...) si x negat(...)
// lung: expresia se rupe pe doua randuri inaintea termenului cu x negat (pentru ecuatii aliniate cu &)
#let expr-str(groups, lung: false) = {
    let parts = groups.filter(g => g.v == "1").map(g => tm-str(g.t))
    let factorizat = false
    for v in ("x", "xn") {
        let gs = groups.filter(g => g.v == v)
        if gs.len() == 1 { parts.push(var-str(v) + tm-str(gs.at(0).t)) } else if gs.len() > 1 {
            factorizat = true
            parts.push(var-str(v) + "(" + gs.map(g => tm-str(g.t)).join(" + ") + ")")
        }
    }
    if lung and factorizat and parts.len() > 1 {
        parts.slice(0, -1).join(" + ") + " \\ & quad + med " + parts.last()
    } else { parts.join(" + ") }
}
#let mth-bloc(str) = eval("$ " + str + " $")

#let c-unu = rgb("#d4edda")
#let c-x = rgb("#d6e4f5")
#let c-xn = rgb("#f6d5d5")
#let culoare(groups, s, pas) = {
    let g = groups.find(g => g.c.contains(s) and (if pas == 1 { g.v == "1" } else { g.v != "1" }))
    if g == none { none } else if g.v == "1" { c-unu } else if g.v == "x" { c-x } else { c-xn }
}

// textul pasilor I - IV
#let pasi(groups) = {
    let g1 = groups.filter(g => g.v == "1")
    let gx = groups.filter(g => g.v == "x")
    let gn = groups.filter(g => g.v == "xn")
    let lista(gs, pre) = gs.map(g => mth(pre + tm-str(g.t))).join([; ])
    set par(justify: false)
    [*Pasul I:* #if g1.len() == 0 [nu există celule cu valoarea 1, deci nu se formează subcuburi.] else {
            lista(g1, "")
        } \ ]
    [*Pasul II:* #if gx.len() > 0 [pentru $x$: #lista(gx, "")] #if gx.len() > 0 and gn.len() > 0 [; ]
        #if gn.len() > 0 [pentru $overline(x)$: #lista(gn, "")] \ ]
    [*Pasul III:* #(lista(gx, "x thin ") + if gx.len() > 0 and gn.len() > 0 [; ] + lista(gn, "overline(x) thin ")) \ ]
}

// minimizarea unei functii de excitatie: diagrama VID, diagrama pasului I, diagrama pasului II
#let minimizare(nume, f, groups, w: 2.25em, h: 1.9em) = {
    verifica(f, groups)
    let m(cell, fl) = kmap(cell, w: w, h: h, fill-fn: fl, plain: true)
    let titlu(t) = align(center, text(size: 9pt)[#t])
    figure(
        {
            set text(size: 9.5pt)
            grid(
                columns: 3,
                column-gutter: 0.8em,
                row-gutter: 0.4em,
                titlu[Diagrama VID #mth(nume)], titlu[Pasul I], titlu[Pasul II],
                m(s => sym-show(f(s)), none),
                m(s => sym-show(if f(s) in ("x", "xn") { "0" } else { f(s) }), s => culoare(groups, s, 1)),
                m(s => sym-show(if f(s) == "1" { "*" } else { f(s) }), s => culoare(groups, s, 2)),
            )
        },
        kind: image,
        caption: [Minimizarea funcției de excitație #mth(nume).],
    )
    pasi(groups)
    [*Pasul IV:*]
    mth-bloc(nume + " &= " + expr-str(groups, lung: true))
}

// minimizare JK: o singura diagrama (gruparile pasului II), alaturi de textul pasilor
#let minimizare-jk(nume, f, groups) = {
    verifica(f, groups)
    block(breakable: false, {
        set text(size: 10pt)
        align(center, kmap(
            s => sym-show(f(s)),
            w: 2.3em,
            h: 1.9em,
            fill-fn: s => culoare(groups, s, 2),
            caption: [Diagrama VID a funcției #mth(nume).],
        ))
        pasi(groups)
        [*Pasul IV:*]
        mth-bloc(nume + " &= " + expr-str(groups, lung: true))
    })
}

// gruparile alese (v: "1" = subcub de 1, "x" / "xn" = subcub pentru variabila introdusa; t = termenul; c = celulele)
#let g(v, t, ..c) = (v: v, t: t, c: c.pos())
#let grup-D = (
    (
        g("1", "y3 y1", 10, 11, 14, 15),
        g("1", "y3 y0", 9, 11, 13, 15),
        g("x", "y2 ~y1 ~y0", 4, 12),
        g("xn", "~y2 ~y1 ~y0", 0, 8),
    ),
    (
        g("1", "y2 ~y1", 4, 5, 12, 13),
        g("1", "y2 y0", 5, 7, 13, 15),
        g("x", "~y3 y1 ~y0", 2, 6),
        g("xn", "y3 y1 ~y0", 10, 14),
    ),
    (
        g("1", "y1 ~y0", 2, 6, 10, 14),
        g("x", "~y3 ~y2 y0", 1, 3),
        g("x", "y3 y2 y0", 13, 15),
        g("xn", "~y3 y2 y0", 5, 7),
        g("xn", "y3 ~y2 y0", 9, 11),
    ),
    (
        g("x", "~y3 ~y2 ~y1", 0, 1),
        g("x", "~y3 y2 y1", 6, 7),
        g("x", "y3 y2 ~y1", 12, 13),
        g("x", "y3 ~y2 y1", 10, 11),
        g("xn", "~y3 ~y2 y1", 2, 3),
        g("xn", "~y3 y2 ~y1", 4, 5),
        g("xn", "y3 y2 y1", 14, 15),
        g("xn", "y3 ~y2 ~y1", 8, 9),
    ),
)
// pentru JK: J_i contine termenii lui D_i care depind de x, iar K_i aceiasi termeni cu x si x negat schimbate
#let grup-J = grup-D.map(gs => gs.filter(g => g.v != "1"))
#let grup-K = grup-J.map(gs => gs.map(g => (..g, v: if g.v == "x" { "xn" } else { "x" })))

// FUNCTIILE DE IESIRE: Z_j = bitul j al numarului afisat in starea cu codul c
#let z-sym(j) = c => str(bit(seq.at(st-of(c)), j))
// gruparile pentru diagramele Karnaugh ale iesirilor (l = eticheta subcubului, red = termen redundant anti-hazard)
#let gz(l, t, ..c, red: false) = (l: l, t: t, c: c.pos(), red: red)
#let grup-Z = (
    (
        gz("a", "y3 ~y2 y1", 10, 11),
        gz("b", "y3 ~y2 ~y0", 8, 10),
        gz("c", "y3 y1 ~y0", 10, 14),
        gz("d", "~y2 y1 ~y0", 2, 10),
        gz("e", "~y3 y2 ~y1 ~y0", 4),
        gz("f", "~y3 y2 y1 y0", 7),
        gz("g", "y3 y2 ~y1 y0", 13),
    ),
    (
        gz("a", "y2 y1", 6, 7, 14, 15),
        gz("b", "~y2 ~y1 y0", 1, 9),
        gz("c", "y3 y1 ~y0", 10, 14),
        gz("d", "y3 y2 y0", 13, 15),
    ),
    (
        gz("a", "~y3 y1", 2, 3, 6, 7),
        gz("b", "~y2 y1", 2, 3, 10, 11),
        gz("c", "y1 y0", 3, 7, 11, 15),
        gz("d", "y3 y2 ~y1 ~y0", 12),
    ),
    (
        gz("a", "y1 ~y0", 2, 6, 10, 14),
        gz("b", "~y3 ~y2 y0", 1, 3),
        gz("c", "~y3 y2 ~y1", 4, 5),
        gz("d", "~y3 ~y2 y1", 2, 3, red: true),
    ),
)

// verificare: fiecare grupare contine exact subcubul termenului si numai celule cu 1;
// gruparile neredundante acopera exact celulele cu 1 (forma minima), iar cu termenul redundant functia nu se schimba
#let verifica-z(j, groups) = {
    let f = z-sym(j)
    for g in groups {
        let cub = range(16).filter(c => tm-val(g.t, c, 0))
        assert(cub == g.c.sorted(), message: "grupare gresita Z" + str(j) + ": " + g.t)
        assert(g.c.all(c => f(c) == "1"), message: "subcub cu 0 in Z" + str(j) + ": " + g.t)
    }
    for c in range(16) {
        let e = groups.filter(g => not g.red).any(g => tm-val(g.t, c, 0))
        assert(e == (f(c) == "1"), message: "Z" + str(j) + " gresit in celula " + str(c))
    }
}

// expresia: termenii separati prin +, rupta pe doua randuri dupa al patrulea termen
#let expr-z(groups, cu-red: false) = {
    let ts = groups.filter(g => cu-red or not g.red).map(g => tm-str(g.t))
    if ts.len() > 4 { ts.slice(0, 4).join(" + ") + " \\ & quad + med " + ts.slice(4).join(" + ") } else {
        ts.join(" + ")
    }
}

#let c-red = rgb("#b8312f")
// diagrama Karnaugh a iesirii Z_j: celulele cu 1 colorate, etichetele subcuburilor in coltul din stanga jos
#let kmap-z(j, groups) = kmap(
    c => {
        z-sym(j)(c)
        let et = groups.filter(g => g.c.contains(c))
        if et.len() > 0 {
            place(bottom + left, dx: -3pt, dy: 3pt, text(size: 0.6em, {
                for (n, g) in et.enumerate() {
                    if n > 0 { h(1.5pt) }
                    text(fill: if g.red { c-red } else { rgb("#1f5fa8") }, g.l)
                }
            }))
        }
    },
    w: 3.3em,
    h: 2.7em,
    fill-fn: c => if z-sym(j)(c) == "1" { c-unu } else { none },
    caption: [Diagrama Karnaugh a funcției de ieșire #mth("Z_" + str(j)).],
)

// tabelul subcuburilor unei iesiri
#let tabel-z(groups) = table(
    columns: 3,
    align: (center, left, center),
    stroke: 0.5pt + luma(150),
    inset: (x: 7pt, y: 4pt),
    table.header([*Subcub*], [*Celulele*], [*Termenul*]),
    ..groups
        .map(g => (
            text(fill: if g.red { c-red } else { rgb("#1f5fa8") }, g.l),
            [#g.c.map(str).join(", ")#if g.red [ (redundant)]],
            mth(tm-str(g.t)),
        ))
        .flatten(),
)

#let bloc-z(j) = {
    let gs = grup-Z.at(3 - j)
    verifica-z(j, gs)
    grid(
        columns: (auto, 1fr),
        column-gutter: 1.5em,
        align: horizon,
        kmap-z(j, gs), align(center, tabel-z(gs.filter(g => not g.red))),
    )
    mth-bloc("Z_" + str(j) + " &= " + expr-z(gs))
}

// DESCRIEREA PROIECTULUI

#v(2em)

#align(center)[
    = Descrierea Proiectului
]

#v(after_title)


== Circuite logice secventiale

// trebuie si definitie aici
// Un circuit logics secvential este un circuit de prelucrare a informatiei discrete, la care se pun in evidenta: \
Circuitele logice secventiale sunt circuite de comutare la care starea externa (iesirea) depinde, la un moment $t(n)$ si
de starea intrarilor la $t(n)$, dar si la momentele anterioare $t(k), k <= n$. In acest sens, circuitele logice
secventiale poseda memorie pentru stocarea starilor precedente, secvente ale valorilor de intrare aplicate anterior.
Astfel, circuitul poate fi descris ca automat de:

// NOTA: aici iesirile sunt notate cu S, dar in cvintuplul de mai jos S noteaza starile, iar iesirile sunt Z -- de unificat
#align(center)[
    (1) un set al variabilelor de intrare $X = {x_1, x_2, x_3 ... x_n}$ \
    (2) un set al variabilelor de iesire $S = {s_1, s_2, s_3 ... s_m}$ \
    (3) un set al variabilelor de stare $Y = {y_1, y_2, y_3 ... y_k}$ \
]

// schema bloc + cele doua categorii de functii
Funcționarea unui circuit logic secvențial poate fi urmărită pe schema bloc din @fig_schema_bloc. Secțiunea
combinațională primește la intrare atât variabilele de intrare $x_1, ..., x_n$, cât și variabilele de stare
$y_1, ..., y_k$ furnizate de memorie, și generează două categorii de funcții logice:


- *funcțiile de ieșire* $Z_j = g_j (x_1, ..., x_n, y_1, ..., y_k)$, $j = 1, ..., m$, transmise în exterior;
- *funcțiile de excitație* $Y_i = f_i (x_1, ..., x_n, y_1, ..., y_k)$, $i = 1, ..., k$, aplicate pe intrările
    elementelor de memorie.


#grid(
    columns: (1fr, 1fr),
    gutter: 2em,
    align: horizon,
    [
        Ambele categorii de funcții, de iesire si de excitatie sunt realizate de același bloc combinațional și depind de
        aceleași variabile; ele se deosebesc numai prin destinație: funcțiile de ieșire ajung în exterior, iar funcțiile
        de excitație închid bucla de reacție prin intermediul memoriei. Din acest motiv, la proiectare, cele două seturi
        de funcții pot fi minimizate și implementate împreună, cu termeni comuni.

    ],
    [
        #figure(
            image("circuit-secvential.svg", height: 20%),
            caption: "Schema bloc a unui circuit logic secvential",
        ) <fig_schema_bloc>
    ],
)

// forma dezvoltata a functiilor de iesire (stanga) si de excitatie (dreapta)
Orice automat, ce urmeaza a fi implementat de un circuit logic, poate fi descris de functiile:

#grid(
    columns: (1fr, 1fr),
    gutter: 2em,
    align: horizon,
    [
        $
            z_1 = g_1(x_1, x_2, ... x_n, y_1, y_2, ... y_k) \
            z_2 = g_2(x_1, x_2, ... x_n, y_1, y_2, ... y_k) \
            z_3 = g_3(x_1, x_2, ... x_n, y_1, y_2, ... y_k) \
            ... \
            z_m = g_m (x_1, x_2, ... x_n, y_1, y_2, ... y_k) \
        $
    ],
    [

        $
            Y_1 = f_1(x_1, x_2, ... x_n, y_1, y_2, ... y_k) \
            Y_2 = f_2(x_1, x_2, ... x_n, y_1, y_2, ... y_k) \
            Y_3 = f_3(x_1, x_2, ... x_n, y_1, y_2, ... y_k) \
            ... \
            Y_k = f_k (x_1, x_2, ... x_n, y_1, y_2, ... y_k) \
        $
    ],
)


Cu ajutorul acestor functii circuitul logic poate fi descris cu cvintuplul:

$
    C = (X, Z, S, f, g)
$

$X = {x_1, x_2, x_3 ... x_n} - "multimea variabilelor de intrare"$ \
$Z = {z_1, z_2, z_3 ... z_m} - "multimea variabilelor de iesire"$ \
$S = {s_1, s_2, s_3 ... s_k} - "multimea variabilelor de stari"$ \

// mai trb adaugat
// nu cred ca e cazul sa am memorie si starile circuitului ca si titlu

// ce retine memoria
Memoria reține exclusiv rezultatul funcțiilor de excitație, care devine starea circuitului la momentul următor. În cazul
cel mai simplu, al elementelor de întârziere sau al bistabililor de tip D, această relație este directă:

$
    y_i (t + 1) = Y_i (t), quad i = 1, ..., k.
$

Astfel, intrările aplicate anterior influențează comportamentul circuitului numai în mod indirect: ele au contribuit la
calculul funcțiilor de excitație, iar starea rezultată rezumă întreaga istorie relevantă a intrărilor printr-un număr
finit de valori. Un circuit cu $k$ variabile de stare poate distinge astfel cel mult $2^k$ situații diferite, indiferent
de lungimea secvenței de intrare aplicate.

// am considerat sa le sterg pentru ca este prea detaliat si nu isi au locul aici aceste paragrafe as zice eu
// cand se actualizeaza memoria (sincron / asincron)
// Ieșirile memoriei, $y_1, ..., y_k$, sunt permanent disponibile la intrările blocului combinațional, iar actualizarea
// conținutului său are loc la momente bine determinate: la frontul activ al semnalului de tact, în cazul circuitelor
// sincrone, sau după timpul de propagare prin bucla de reacție, în cazul circuitelor asincrone.

// functii de excitatie in functie de tipul bistabilului (D vs JK, T, RS)
// Legătura dintre funcțiile de excitație și starea următoare depinde de tipul elementului de memorie. Atunci când memoria
// este realizată cu elemente de întârziere sau cu bistabili de tip D, funcțiile de excitație coincid cu variabilele de
// stare ale momentului următor, motiv pentru care $Y_i$ sunt numite frecvent și variabile de stare. Atunci când se
// folosesc bistabili de tip JK, T sau RS, funcțiile de excitație sunt semnalele aplicate pe intrările acestora (de exemplu
// $J_i$ și $K_i$), iar starea următoare rezultă din ecuația caracteristică a bistabilului, care combină excitația cu
// starea curentă. Pentru bistabilul JK, de exemplu:
//
// $
//     Q_i (t + 1) = J_i overline(Q_i (t)) + overline(K_i) Q_i (t).
// $
//
// Și în acest caz bistabilul prelucrează numai propria stare și semnalele de excitație, nu variabilele de intrare ale
// circuitului.


// adaugat fara verificare
Timpul nu mai conteaza atat de mult ce defineste evolutia circuitului sunt intregul/multimea de tranzitii de la o stare
la alta, ce poate corespunde unui moment in timp, insa acest lucru este secundar.



// aici trebuie imagine


== Automate secventiale
// definitia unui automat - trebuie removed daca ma repet
Automatul secvențial are deci „memorie”: istoria evoluției sale este rezumată într-o informație internă numită _starea
automatului_, păstrată într-un registru de stare format din automate elementare (bistabili) @moldo @wakerly2002.
Structural, automatul este alcătuit dintr-o secțiune combinațională și o secțiune de memorie legate printr-o buclă de
reacție, comportamentul său fiind descris de funcția de tranziție și de funcția de ieșire:

// Q - denota starile, trebuie clarificat si mentionat
// (rezolvat: variabilele de stare sunt notate cu y, ca in introducere; Q ramane doar numele iesirii bistabilului)
$
    y(t+1) = f(X(t), y(t)),
$

$
    Z(t) = g(y(t)) " (automat Moore)"
$

$
    Z(t) = g(X(t), y(t)) " (automat Mealy)"
$

unde $X$ reprezintă vectorul variabilelor de intrare, $y$ vectorul variabilelor de stare, iar $Z$ vectorul variabilelor
de ieșire @mano2002.

// numaratorul -- cazul particular din tema
Un numarator este un automat ale carui stari sunt numere, iar la fiecare tranzitie de numarare se trece la urmatorul
numar. Observand secventa data $0, 5, 3, 11, 7, 14, 1, 9, 2, 12, 6, 13, 15, 10, 4, 8,
0, 5, 3, …$, deducem 16 stari.

// automat asincron
// trebuie aici elaborat de asincron vs sincron, plus o schema sau un graf, graf de tranzitii, tabela de tranzitii

Un automat secvențial *asincron* nu dispune de un semnal de tact global care să stabilească momentele în care se produc
tranzițiile. Trecerea dintr-o stare în alta este declanșată direct de modificările variabilelor de intrare, iar
automatul rămâne într-o stare _stabilă_ atât timp cât intrările nu se modifică @stefan2000. În cazul temei de față,
evenimentele care provoacă evoluția automatului sunt fronturile pozitive ($0 arrow.t 1$) ale semnalelor de numărare #cu
(Count Up) și #cd (Count Down), aplicate din exterior și notate în continuare $x_1$, respectiv $x_2$; nu există un ceas
propriu al sistemului.

// profesorul defineste un algoritm de analiza al circuitelor logice secventiale asincrone
//
// 1. cunoscand schema logica a circuuitului, se stabilesc partile combinationale si de memorie si se definesc semnalele de intrare, iesire si semnalele secundare (de excitatie a memoriei si respectiv de stare)
// 2. Se stabilesc functiile booleene de iesire din partea combinationala, denumite functii de control. Functiile stabilite se dezvolta in forma canonica.
// 3. Corespunzator combinatiilor valorilor variabilelor secundare de stare (variabile secundare) se realizaeaza asignarea starilor si se definesc starile circuitului
// 4. Se construieste tabelul tranzitiilor sau graful atasat circuitului (graful tranzitiilor) sau organigrama
// 5. Pentru evolutia semnalelor de intrare (secventa) si starea intiaila impuse, folosind graful sau tabelul tranzitiilor (sau organigrama), se stabileste evolutia semnalelor de iesire.


// analiza circuitelor secventiale asincrone
// TODO: paragraf neterminat -- de completat cu algoritmul de mai sus sau de sters

// Pentru circuitele asincrone

// dezavantajul in circuitele asincrone este ca pot aparea decalaje in timp intre semnalele secundare care trebuie sa se
// apeleze => fenomenul de concurs


#cols2(
    [

        La circuitele secvențiale sincrone, starea se schimbă numai la fronturile active ale semnalului de tact (CLK).
        Semnalul este generat de un oscilator și aplicat simultan tuturor bistabililor din registrul de stare.
        Funcționarea se descrie astfel în timp discret: momentele $t$ și $t+1$ corespund la două fronturi active
        consecutive, separate de perioada $T$ a tactului.
    ],
    [
        #figure(
            image("./generator-tact.svg"),
            caption: "Generator tact",
        )

    ],
)

La circuitele secvențiale asincrone nu există semnal de tact. Tranzițiile sunt declanșate direct de modificările
intrărilor, iar noua stare se stabilește după timpul de propagare prin bucla de reacție. Aceste circuite răspund mai
repede, dar proiectarea lor trebuie să evite cursele critice, care apar când mai multe variabile de stare se modifică
simultan. Automatul proiectat în această lucrare este asincron: rolul fronturilor de tact îl preiau fronturile pozitive
ale semnalelor externe #cu și #cd ($x_1$ și $x_2$).

// trebuie parcurs tabelul de tranzitii, care e diferenta intre tabela de tranzitii si caietul de sarcini
//
// trebuie facut si tabela de tranzitii

// ar mai fi si tabelul de unda -- nu cred ca trebuie adaugat



#pagebreak()

#v(before_title)

#align(center)[
    = Proiect de disciplina
]

#v(after_title - 10pt)

Prima etapă a proiectului are ca obiectiv determinarea expresiilor funcțiilor de ieșire ale automatului pentru
implementarea circuitului. Pornind de la diagrama stărilor, se realizează organigrama funcțională, se analizează
tranzițiile dintre stările de la momentul t și cele de la momentul t+1, si se obtin expresiile funcțiilor de excitație
necesare implementării circuitului.

== Caietul de sarcini

Se cere sinteza unui automat secvențial asincron care funcționează ca numărător binar neliniar, parcurgând secvența:

#align(center)[
    $0, 5, 3, 11, 7, 14, 1, 9, 2, 12, 6, 13, 15, 10, 4, 8, 0, 5, 3, 11, ...$
]

Automatul este reversibil, putând parcurge aceeași secvență și în sens invers. Cele două regimuri de funcționare sunt
determinate de combinațiile semnalelor de intrare #cu și #cd din tabelul de mai jos. În continuare, cele două intrări
fizice ale automatului se notează cu $x_1 = #cu$ și $x_2 = #cd$, mulțimea variabilelor de intrare fiind $X = {x_1,
x_2}$.

#align(center)[
    #figure(
        table(
            columns: (6em, 6em, 10em),
            align: center + horizon,
            stroke: 0.5pt + luma(150),
            table.header([*$x_1$ (#cu)*], [*$x_2$ (#cd)*], [*Modul*]),
            [$0 arrow.t 1$], [$1$], [Numără direct],
            [$1$], [$0 arrow.t 1$], [Numără invers],
        ),
        caption: [Regimurile de funcționare ale automatului.],
    ) <tab_regimuri>
]

Secvența conține toate cele $16$ numere reprezentabile pe 4 biți, fiecare apărând o singură dată, deci automatul are
$N = 16$ stări distincte, notate în continuare $S_0, S_1, ..., S_15$ în ordinea în care apar în secvență. Numărul afișat
în fiecare stare este furnizat pe cele patru ieșiri ale automatului, $Z_3 Z_2 Z_1 Z_0$ ($Z_3$ -- bitul cel mai
semnificativ); de exemplu, în starea $S_1$ ieșirile au valoarea $Z_3 Z_2 Z_1 Z_0 = 0101$ (numărul 5). Corespondența
dintre stări și numerele afișate este dată în @tab_stari: starea $S_k$ este starea în care se afișează al $k$-lea număr
din secvență.

#grid(
    columns: (1fr, 1.3fr),
    gutter: 2em,
    align: horizon,
    [
        #figure(
            table(
                columns: 6,
                align: center + horizon,
                stroke: 0.5pt + luma(150),
                inset: (x: 7pt, y: 4pt),
                table.header([*Starea*], [*N*], [*$Z_3$*], [*$Z_2$*], [*$Z_1$*], [*$Z_0$*]),
                ..for k in range(16) {
                    let v = seq.at(k)
                    ([$S_#k$], [#v], ..range(3, -1, step: -1).map(i => [#bit(v, i)]))
                },
            ),
            caption: [Stările automatului și numărul afișat în fiecare stare.],
        ) <tab_stari>
    ],
    [
        // comportamentul pentru celelalte combinatii ale intrarilor
        Tabelul precizează ce trebuie să afișeze automatul în fiecare stare, adică funcția de ieșire. El nu reprezintă
        codificarea stărilor: valorile variabilelor de stare #q3#q2#q1#q0 se aleg ulterior, în @sec_codificare, după
        criteriul adiacenței tranzițiilor.

        În repaus, ambele intrări se află la nivelul logic 1. Pe lângă cele două regimuri active, trebuie precizat
        comportamentul automatului pentru celelalte situații posibile ale intrărilor:

        - dacă $x_1$ și $x_2$ sunt stabile (nu apare niciun front pozitiv), automatul rămâne în starea curentă, care
            este o stare stabilă;
        - un front $0 arrow.t 1$ pe $x_1$ în timp ce $x_2 = 0$, respectiv pe $x_2$ în timp ce $x_1 = 0$, nu
            corespunde niciunui regim din caietul de sarcini și nu produce tranziție;
        - aplicarea simultană a fronturilor pe ambele intrări este considerată o combinație interzisă (nu apare în
            funcționarea normală).
    ],
)

// variabila de sens x (litera mica, ca in exemplul din curs)
La apariția unui impuls de numărare, starea următoare depinde numai de sensul numărării. Din acest motiv se introduce
variabila de sens $x$, definită pe baza celor două rânduri din @tab_regimuri:

$
    x = cases(
        1 #h(1em) #text(font: "UT Sans")[numărare directă: front $0 arrow.t 1$ pe $x_1$, în timp ce $x_2 = 1$;],
        0 #h(1em) #text(font: "UT Sans")[numărare inversă: front $0 arrow.t 1$ pe $x_2$, în timp ce $x_1 = 1$.],
    )
$

Frontul impulsului stabilește momentul tranziției, iar $x$ precizează sensul ei. Valoarea lui $x$ se poate stabili din
nivelurile intrărilor înaintea frontului activ: înaintea unei numărări directe $x_1 = 0$ și $x_2 = 1$, iar înaintea unei
numărări inverse $x_1 = 1$ și $x_2 = 0$; prin urmare, $x$ coincide cu nivelul intrării $x_2$ dinaintea frontului.
== Diagrama starilor.

#rect(
    fill: luma(220),
    inset: 12pt,
    radius: 4pt,
    width: 100%,
)[
    #text(weight: "bold")[`Cerinta Rezolvata in aceasta Sectiune:`]
    Transpunerea caietului de sarcini al automatului într-o diagramă a stărilor.
]

// circuite secventiale asincrone si sincrone
// circuitele asincrone = comutarile de la stare la stare au loc la momente arbitrare de timp
// circuitele sincrone = comutarile de la stare la stare au loc la momente bine determinate de un semnal de tact

#v(after_title - 20pt)


// stari stabile / instabile -> trebuie mutat la organigrama/graf de tranzitie etc
// Starile circuitului la momentul $t$ in timp sunt definite prin multimea variabilelor secundare (semnale secundare de
// stare), la momentul $(t+1)$ de iesirea functiilor de excitatie a memoriilor. Exista doua tipuri de stari interne: stari
// stabile si stari instabile. O stare este stabila daca pentru o secventa de intrari date si nemodificate, starea
// urmatoare este identica cu starea prezenta, adica $Y_i = y_i (i = 1, 2 ... k)$. O stare este instabila daca pentru o
// secventa de intrari de date starea urmatoare difere de starea prezenta $Y_i != y_i (i = 1, 2 ... k)$. Pentru ca un
// circuit sa se comporte determinist, trebuie ca pentru fiecare stare posibila a intrarilor sa existe cel putin o stare
// interna stabila.

Proiectarea urmărește etapele metodei organigramei: transpunerea caietului de sarcini într-o diagramă a stărilor,
construirea organigramei funcționale, codificarea stărilor (diagrama stărilor la momentul $t$) și obținerea diagramelor
stărilor următoare (momentul $t+1$), pe baza cărora se vor determina ulterior funcțiile de excitație ale bistabililor.

Diagrama stărilor (graful de tranziție) reprezintă fiecare stare printr-un nod, iar fiecare tranziție printr-un arc
orientat, etichetat cu condiția care o provoacă @moldo. Pentru automatul proiectat, din fiecare stare $S_k$ pleacă trei
arce:

- spre starea $S_(k+1)$, la apariția unui impuls de numărare directă ($x = 1$, front pe $x_1$);
- spre starea $S_(k-1)$, la apariția unui impuls de numărare inversă ($x = 0$, front pe $x_2$);
- spre ea însăși (buclă), cât timp nu apare niciun impuls de numărare (starea este stabilă).

Indicii se consideră modulo 16, astfel încât succesorul stării $S_15$ (în care se afișează numărul 8) este $S_0$ (în
care se afișează numărul 0), iar predecesorul stării $S_0$ este $S_15$, secvența fiind circulară în ambele sensuri. Sub
fiecare stare este trecută valoarea ieșirilor $Z_3 Z_2 Z_1 Z_0$, adică numărul afișat; codurile binare ale stărilor
(valorile variabilelor de stare) nu sunt încă stabilite în această etapă, ele fiind alese ulterior, în
@sec_codificare.


#figure(
    cetz.canvas(length: 0.62cm, {
        import cetz.draw: *
        let R = 8
        let r = 0.85
        let pt(rad, a) = (rad * calc.cos(a), rad * calc.sin(a))
        let add(p, q) = (p.at(0) + q.at(0), p.at(1) + q.at(1))
        let ang(k) = 90deg - k * 22.5deg
        let delta = (0.62 / R) * 1rad
        let blue = rgb("#1f5fa8")
        let red = rgb("#b8312f")

        for k in range(16) {
            let a = ang(k)
            let a2 = ang(k + 1)
            let c = pt(R, a)
            // bucla (stare stabila)
            bezier(
                add(c, pt(r, a + 32deg)),
                add(c, pt(r, a - 32deg)),
                add(c, pt(2.1, a + 38deg)),
                add(c, pt(2.1, a - 38deg)),
                stroke: 0.6pt + luma(140),
                mark: (end: "stealth", fill: luma(140), scale: 0.6),
            )
            // numarare directa (exterior)
            bezier(
                pt(R + 0.42, a - delta),
                pt(R + 0.42, a2 + delta),
                pt(R + 1.15, a - 11.25deg),
                stroke: 0.9pt + blue,
                mark: (end: "stealth", fill: blue, scale: 0.7),
            )
            // numarare inversa (interior)
            bezier(
                pt(R - 0.42, a2 + delta),
                pt(R - 0.42, a - delta),
                pt(R - 1.15, a - 11.25deg),
                stroke: 0.9pt + red,
                mark: (end: "stealth", fill: red, scale: 0.7),
            )
        }
        for k in range(16) {
            let c = pt(R, ang(k))
            circle(c, radius: r, fill: rgb("#e8eef6"), stroke: 0.8pt)
            content(c, align(center)[
                #text(size: 8.5pt)[$S_#k$] \
                #v(-9pt)
                #text(size: 6.5pt)[#raw(bits(seq.at(k), 4))]
            ])
        }
        // legenda
        content((0, 0), block(width: 8.2cm)[
            #set text(size: 8.5pt)
            #set par(justify: false)
            #std.line(length: 1.1cm, stroke: 1pt + blue) #v(-8pt) #h(1.3cm) numărare directă: $x = 1$ (front pe $x_1$) \
            #std.line(length: 1.1cm, stroke: 1pt + red) #v(-8pt) #h(1.3cm) numărare inversă: $x = 0$ (front pe $x_2$) \
            #std.line(length: 1.1cm, stroke: 1pt + luma(140)) #v(-8pt) #h(1.3cm) stare stabilă: niciun impuls
        ])
    }),
    caption: [Diagrama stărilor automatului (sub fiecare stare este trecută ieșirea $Z_3 Z_2 Z_1 Z_0$).],
) <fig_diag_stari>

// tabelul automatului Moore, in forma din curs: stari pe linii, sensul numararii pe coloane, iesirea g
Diagrama stărilor se poate scrie și sub forma tabelului automatului Moore (@tab_moore). Pe linii se află starea prezentă
$S$, pe coloanele $x = 1$ și $x = 0$ starea următoare la apariția unui impuls de numărare directă, respectiv inversă,
iar ultima coloană conține funcția de ieșire $g$, care depinde numai de starea prezentă: $Z_3 Z_2 Z_1 Z_0 = g(S)$, adică
numărul afișat în starea respectivă.

#figure(
    table(
        columns: 8,
        align: center + horizon,
        stroke: 0.5pt + luma(150),
        inset: (x: 7pt, y: 4pt),
        table.header(..range(2).map(_ => ([*$S$ \\ $x$*], [*$1$*], [*$0$*], [*$g$*])).flatten()),
        ..for i in range(8) {
            for k in (i, i + 8) {
                ([$S_#k$], [$S_#nxt(k)$], [$S_#prv(k)$], raw(bits(seq.at(k), 4)))
            }
        },
    ),
    caption: [Tabelul automatului Moore ($x = 1$: numărare directă, $x = 0$: numărare inversă).],
) <tab_moore>

#pagebreak()

== Metoda organigramei

#cerinta[
    Întocmirea organigramei funcționale a automatului secvențial descris mai sus.
]


Metoda organigramei este o metodă grafică ce permite transpunerea directă, rapidă și intuitivă a condițiilor de
funcționare pe care trebuie să le îndeplinească circuitul secvențial, sub forma unei scheme logice asemănătoare unui
program, alcătuită din intrări, stări și decizii. Elementele de bază ale organigramei de funcționare a oricărui circuit
secvențial, reprezentate în @fig_simboluri, sunt @moldo @mano2002:

- *blocul de stare* (dreptunghi) -- conține numele stării, codul binar alocat acesteia și ieșirile necondiționate (de
    tip Moore) active în starea respectivă;
- *blocul de decizie* (romb) -- testează o condiție logică asupra variabilelor de intrare și are două ieșiri, marcate cu
    1 (condiție adevărată) și 0 (condiție falsă);
- *blocul de ieșire condiționată* (dreptunghi cu colțuri rotunjite) -- conține ieșirile de tip Mealy, activate numai pe
    o anumită cale de decizie.

Un bloc de stare împreună cu blocurile de decizie care îi urmează formează un _bloc ASM_ și descrie complet toate
tranzițiile posibile care pleacă din starea respectivă. Pornind de la organigramă se construiesc diagrama stărilor la
momentul $t$ (harta de alocare a codurilor) și diagramele stărilor următoare, de la momentul $t+1$, din care se obțin
apoi funcțiile de excitație ale bistabililor și funcțiile de ieșire. #figure(
    image("./simboluri-organigrama.svg"),
    caption: "Elementele fundamentale ale organigramei",
) <fig_simboluri>

- *elementul de intrare* (a) -- un romb în care se înscrie variabila de intrare care exercită controlul; are o cale de
    intrare și două căi de ieșire, marcate cu 0 (NU, fals) și 1 (DA, adevărat), după valoarea variabilei testate;
- *elementul de stare* (b) -- un cerc în care se înscrie denumirea stării stabile; are o cale de intrare în stare și o
    cale de ieșire din stare;
- *elementul de ieșire* (c) -- un dreptunghi în care se înscrie denumirea variabilei de ieșire activate.

Așadar, în cercuri se notează stările circuitului, în dreptunghiuri ieșirile, iar intrările, testate în vederea
stabilirii evoluției circuitului, sunt plasate în romburi. Un drum care pleacă dintr-un element de stare, trece prin
elementele de intrare și ajunge la un alt element de stare descrie o tranziție a circuitului.



#v(1em)

// organigrama in notatia din curs: cerc = stare, dreptunghi = iesire, romb = variabila de intrare testata (x)
Organigrama funcțională se obține direct din diagrama stărilor, folosind elementele din @fig_simboluri. Fiecare stare
$S_k$ este reprezentată printr-un element de stare (cerc), urmat de un element de ieșire (dreptunghi) în care se înscrie
valoarea ieșirilor $Z_3 Z_2 Z_1 Z_0$ în starea respectivă, adică numărul afișat. Deoarece automatul este de tip Moore,
elementul de ieșire urmează imediat elementului de stare și nu depinde de nicio decizie. Lângă fiecare cerc este trecut
codul stării, #q3#q2#q1#q0, stabilit în @sec_codificare; codul și ieșirea sunt, în general, diferite. Din fiecare stare
pleacă un singur element de intrare, care testează variabila de sens $x$:

+ pe ieșirea 1 ($x = 1$, front pe $x_1$), automatul trece în starea $S_(k+1)$ (numărare directă);
+ pe ieșirea 0 ($x = 0$, front pe $x_2$), automatul trece în starea $S_(k-1)$ (numărare inversă).

Elementul de intrare este parcurs la fiecare impuls de numărare; între două impulsuri automatul rămâne în starea
curentă, care este o stare stabilă. Organigrama corespunde astfel direct tabelului automatului Moore (@tab_moore),
tabelului de tranziție și diagramelor stărilor următoare, toate organizate după cele două valori ale variabilei $x$.

Cele 16 stări formează o buclă închisă în ambele sensuri. Pentru claritate, organigrama a fost desenată pe două coloane.
Tranzițiile de numărare directă ($x = 1$) coboară de la o stare la următoarea, iar cele de numărare inversă ($x = 0$)
sunt desenate ca bucle de reacție, care urcă înapoi spre intrarea stării precedente. Pentru a evita intersectarea
liniilor, buclele de reacție sunt trasate alternativ în dreapta și în stânga coloanei. Singurele tranziții care trec de
la o coloană la alta ($S_7 arrow.l.r S_8$ și $S_15 arrow.l.r S_0$) au fost reprezentate prin conectori, adică cercuri
mici care conțin numele stării destinație. Săgeata care ajunge într-un conector continuă din conectorul cu același nume
aflat la intrarea stării respective. Astfel, conectorul $S_0$ de sub starea $S_15$ închide ciclul de numărare directă,
iar conectorul $S_15$ de lângă starea $S_0$ închide ciclul de numărare inversă.

Între două impulsuri de numărare automatul rămâne în starea curentă (stare stabilă), deoarece starea este memorată de
bistabilii registrului de stare, iar elementul de intrare $x$ este evaluat numai la apariția unui front activ pe $x_1$
sau pe $x_2$. Din acest motiv, bucla de așteptare a fiecărei stări (întoarcerea în aceeași stare în lipsa unui
impuls), prezentă în diagrama stărilor, nu a mai fost desenată în organigramă.


#let organigrama = cetz.canvas(length: 0.47cm, {
    import cetz.draw: *
    let dy = 5.9
    let arr = (end: "stealth", fill: black, scale: 0.55)
    let lbl(p, t) = content(p, text(size: 7.5pt)[#t])
    let conector(p, k) = {
        circle(p, radius: 0.6, stroke: 0.6pt, fill: white)
        content(p, text(size: 7.5pt)[$S_#k$])
    }
    let romb(c, body) = {
        let (x, y) = c
        line((x - 1.2, y), (x, y + 0.7), (x + 1.2, y), (x, y - 0.7), close: true, stroke: 0.6pt, fill: rgb("#fdf6e3"))
        content(c, text(size: 9pt)[#body])
    }
    // i = pozitia starii in coloana (0..7); k = indicele starii
    let stare(k, i, x0, y0) = {
        let r = 0.75
        let jy = y0 + 1.35
        let ultima = i == 7
        // nod de jonctiune deasupra starii (aici intra toate sagetile catre S_k)
        circle((x0, jy), radius: 0.09, fill: black, stroke: none)
        line((x0, jy), (x0, y0 + r), stroke: 0.6pt, mark: arr)
        // conector de intrare, numai pentru starile in care se intra din cealalta coloana
        if i == 0 or ultima {
            conector((x0 - 3.0, jy), k)
            line((x0 - 2.4, jy), (x0, jy), stroke: 0.6pt)
        }
        if k == 0 {
            rect((x0 - 1.3, jy + 0.9), (x0 + 1.3, jy + 1.9), radius: 0.45, stroke: 0.6pt)
            content((x0, jy + 1.4), text(size: 7.5pt)[START])
            line((x0, jy + 0.9), (x0, jy), stroke: 0.6pt)
        }
        // elementul de stare (cerc) + codul starii y3y2y1y0
        circle((x0, y0), radius: r, stroke: 0.8pt, fill: rgb("#e8eef6"))
        content((x0, y0), text(size: 8.5pt)[$S_#k$])
        content((x0 + r + 0.25, y0 + 0.3), anchor: "west", text(size: 7pt)[#raw(bits(cod.at(k), 4))])
        // elementul de iesire (dreptunghi): Z3Z2Z1Z0 = numarul afisat
        line((x0, y0 - r), (x0, y0 - 1.25), stroke: 0.6pt, mark: arr)
        rect((x0 - 1.55, y0 - 1.25), (x0 + 1.55, y0 - 2.15), stroke: 0.6pt, fill: white)
        content((x0, y0 - 1.7), text(size: 7.5pt)[$Z = $ #raw(bits(seq.at(k), 4))])
        // elementul de intrare: variabila de sens x
        line((x0, y0 - 2.15), (x0, y0 - 2.6), stroke: 0.6pt, mark: arr)
        let yd = y0 - 3.3
        romb((x0, yd), [$x$])
        // x = 0 -> S_(k-1): bucla inapoi spre jonctiunea starii de deasupra,
        // pe dreapta pentru pozitiile impare si pe stanga pentru cele pare (fara intersectii)
        let sgn = if calc.odd(i) { 1 } else { -1 }
        lbl((x0 + sgn * 1.55, yd + 0.3), [0])
        if i == 0 {
            line((x0 + sgn * 1.2, yd), (x0 + sgn * 2.15, yd), stroke: 0.6pt, mark: arr)
            conector((x0 + sgn * 2.75, yd), prv(k))
        } else {
            let xr = x0 + sgn * 3.0
            line((x0 + sgn * 1.2, yd), (xr, yd), (xr, y0 + dy + 1.35), (x0 + sgn * 0.12, y0 + dy + 1.35),
                stroke: 0.6pt, mark: arr)
        }
        // x = 1 -> S_(k+1)
        lbl((x0 + 0.3, yd - 1.0), [1])
        if ultima {
            line((x0, yd - 0.7), (x0, yd - 1.45), stroke: 0.6pt, mark: arr)
            conector((x0, yd - 2.05), nxt(k))
        } else {
            line((x0, yd - 0.7), (x0, y0 - dy + 1.35), stroke: 0.6pt)
        }
    }
    for i in range(8) {
        stare(i, i, 0, -i * dy)
        stare(8 + i, i, 11.5, -i * dy)
    }
})

#figure(
    organigrama,
    caption: [Organigrama funcțională a automatului secvențial asincron. Buclele de așteptare (menținerea stării în
        lipsa unui impuls de numărare) nu au fost desenate, pentru a nu aglomera figura.],
) <fig_organigrama>

#pagebreak()

== Codificarea stărilor <sec_codificare>

// alocarea codurilor: numarul variabilelor de stare
Codificarea stărilor (asignarea stărilor) constă în atribuirea unei combinații unice a variabilelor secundare de stare
fiecărei stări a automatului. Această etapă creează premisele obținerii funcțiilor de excitație @moldo. Pentru $N$
stări sunt necesare $n$ variabile de stare, unde $n$ este cel mai mic număr natural pentru care $2^n >= N$:

$
    2^n >= N = 16 quad arrow.r.double quad n = ceil(log_2 16) = 4.
$

Registrul de stare va conține, așadar, patru automate elementare (bistabili), notate cu indicii $i = 0, ..., 3$. Ieșirea
$Q_i$ a bistabilului $i$ reprezintă variabila de stare $y_i$, iar starea automatului este dată de combinația
#q3#q2#q1#q0.

// de ce nu codul binar natural
Alegerea cea mai la îndemână ar fi ca fiecare stare să primească drept cod chiar numărul afișat în starea respectivă.
Cu o astfel de alocare, însă, doar 4 dintre cele 16 tranziții ale ciclului ar avea loc între coduri adiacente (care
diferă printr-un singur bit); restul ar impune modificarea simultană a 2, 3 sau chiar 4 variabile de stare (de exemplu,
trecerea $S_5 arrow.r S_6$ ar însemna `1110` $arrow.r$ `0001`). Într-un circuit asincron, variabilele de stare nu comută
exact în același moment, din cauza întârzierilor diferite de pe căile de propagare. Dacă la o tranziție se modifică
mai multe variabile, circuitul poate trece pentru scurt timp prin stări intermediare nedorite, iar dacă una dintre
acestea este interpretată ca stare validă, automatul ajunge într-o stare greșită (_cursă critică_). Pentru a evita
apariția hazardului de tranziție, este necesar ca la fiecare tranziție să se modifice o singură variabilă de stare,
adică tranzițiile să aibă loc numai între stări codificate adiacent @moldo @stefan2000.

// codul binar reflectat
Pentru automatul proiectat, această condiție poate fi îndeplinită fără introducerea unor stări suplimentare: stărilor
$S_0, S_1, ..., S_15$, parcurse în ordinea secvenței, li se atribuie în ordine cuvintele codului binar reflectat pe 4 biți,

$
    "cod"(S_k) = k xor floor(k / 2), quad k = 0, 1, ..., 15,
$

unde $xor$ reprezintă operația SAU-EXCLUSIV aplicată bit cu bit. Două cuvinte consecutive ale codului reflectat diferă
printr-un singur bit. Codul este și ciclic, deoarece ultimul cuvânt, `1000`, diferă de primul, `0000`, tot printr-un
singur bit. Cum relația de adiacență este simetrică, toate tranzițiile automatului sunt adiacente, atât la numărarea
directă ($S_k arrow.r S_(k+1)$), cât și la numărarea inversă ($S_k arrow.r S_(k-1)$). Alocarea rezultată este prezentată
în @tab_cod, în care ultima coloană indică variabila de stare care își schimbă valoarea la trecerea în starea următoare.

#align(center)[
    #figure(
        table(
            columns: 9,
            align: center + horizon,
            stroke: 0.5pt + luma(150),
            inset: (x: 7pt, y: 3.6pt),
            table.header(
                table.cell(rowspan: 2)[*Starea*],
                table.cell(colspan: 4)[*Codul stării*],
                table.cell(colspan: 2)[*Ieșirea*],
                table.cell(rowspan: 2)[*Celula*],
                table.cell(rowspan: 2)[*Comută la \ $S_k arrow.r S_(k+1)$*],
                [*#q3*], [*#q2*], [*#q1*], [*#q0*], [*$Z_3 Z_2 Z_1 Z_0$*], [*N*],
            ),
            ..for k in range(16) {
                let c = cod.at(k)
                let i = range(4).find(i => bit(c, i) != bit(cod.at(nxt(k)), i))
                (
                    [$S_#k$],
                    ..range(3, -1, step: -1).map(i => [#bit(c, i)]),
                    raw(bits(seq.at(k), 4)),
                    [#seq.at(k)],
                    [#c],
                    [$y_#i$],
                )
            },
        ),
        caption: [Codificarea stărilor automatului (cod binar reflectat) și valoarea ieșirilor în fiecare stare.],
    ) <tab_cod>
]

// consecinte: iesirea difera de stare, nu exista stari indiferente
Din @tab_cod rezultă două consecințe importante pentru etapele următoare:

- *ieșirea automatului nu mai coincide cu starea sa.* Codul stării ($y_3 y_2 y_1 y_0$) este ales astfel încât
    tranzițiile să fie sigure, iar ieșirea ($Z_3 Z_2 Z_1 Z_0$) este numărul cerut de caietul de sarcini. De exemplu, în
    starea $S_5$ variabilele de stare au valorile `0111`, în timp ce la ieșire se afișează `1110` (numărul 14). Prin
    urmare, $Z_i != y_i$, iar funcțiile de ieșire $Z_j = g_j (y_3, y_2, y_1, y_0)$ trebuie realizate de o secțiune
    logică combinațională separată (un convertor de cod), ale cărei expresii se obțin din diagrame Karnaugh. Automatul
    rămâne de tip *Moore*, deoarece ieșirile depind numai de starea prezentă;
- *toate cele $2^4 = 16$ combinații ale variabilelor de stare sunt utilizate*, deci nu există stări neutilizate
    (combinații indiferente, notate de obicei cu „--” în diagrame). Funcțiile stărilor următoare și funcțiile de ieșire
    sunt complet specificate.

#pagebreak()

#align(left)[
    == Diagrama Stărilor la Momentul $t$
]

#v(before_rect)

#cerinta[
    Stabilirea diagramei stărilor la momentul "t".
]

#v(1em)

Diagrama stărilor la momentul $t$ este o diagramă de tip Veitch-Karnaugh construită pe variabilele de stare
#q3#q2#q1#q0, în care fiecărei celule (combinație a variabilelor de stare) i se atribuie starea automatului care are
codul respectiv @moldo. Ea materializează alocarea codurilor din @tab_cod și reprezintă starea prezentă a automatului,
$y(t)$, adică argumentul funcțiilor stărilor următoare.

S-a ales ca variabilele #q3#q2 să indexeze coloanele, iar variabilele #q1#q0 liniile, ambele în cod binar reflectat
($00, 01, 11, 10$), astfel încât celulele vecine în diagramă să difere printr-o singură variabilă. În colțul fiecărei
celule este trecut echivalentul zecimal al codului (coloana „Celula” din @tab_cod). Acesta nu coincide cu numărul
afișat la ieșire, deoarece codurile stărilor sunt alese după codul binar reflectat.

#align(center)[
    #kmap(s => [$S_#st-of(s)$], caption: [Diagrama stărilor la momentul $t$.], w: 3.6em, h: 3em) <fig_diag_t>
]

Se observă că toate cele 16 celule ale diagramei sunt ocupate, deci nu există stări neutilizate (combinații
indiferente). În consecință, nu există riscul ca automatul să ajungă, de exemplu la punerea sub tensiune, într-o stare
din afara ciclului de numărare: oricare ar fi starea inițială, automatul se află în secvența cerută.

Datorită codificării în cod binar reflectat, stările consecutive din secvență ocupă în diagramă celule vecine: parcursul
$S_0 arrow.r S_1 arrow.r ... arrow.r S_15 arrow.r S_0$ trece de fiecare dată dintr-o celulă într-o celulă adiacentă
(inclusiv adiacențele dintre marginile opuse ale diagramei). Astfel se verifică direct pe diagramă că fiecare tranziție,
în ambele sensuri de numărare, modifică o singură variabilă de stare, deci nu pot apărea curse critice între variabilele
de stare.

#pagebreak()

#align(left)[
    == Diagramele Stărilor Următoare (Momentul $t+1$) <sec_t1>
]

#v(before_rect)

#cerinta[
    Întocmirea diagramelor stărilor următoare (de la momentul "t+1").
]

#v(1em)

Diagramele stărilor următoare indică, pentru fiecare stare prezentă $y(t)$, starea în care trece automatul la apariția
unui eveniment de numărare, $y(t+1)$. În absența unui eveniment, automatul rămâne în starea curentă ($y(t+1) = y(t)$),
această funcție de memorare fiind asigurată de bistabilii registrului de stare.

Conform organigramei, la apariția unui impuls de numărare starea următoare depinde numai de sensul acestuia, dat de
variabila de sens $x$ definită în caietul de sarcini ($x = 1$ -- numărare directă, front pe $x_1$; $x = 0$ --
numărare inversă, front pe $x_2$). Cu această notație și cu codurile din @tab_cod, tabelul de tranziție al
automatului, obținut direct din organigramă, este următorul.

#align(center)[
    #figure(
        table(
            columns: 7,
            align: center + horizon,
            stroke: 0.5pt + luma(150),
            inset: (x: 8pt, y: 4.5pt),
            table.header(
                table.cell(colspan: 2)[*Momentul $t$*],
                table.cell(colspan: 2)[*$t+1$, $x = 1$ (direct)*],
                table.cell(colspan: 2)[*$t+1$, $x = 0$ (invers)*],
                table.cell(rowspan: 2)[*Ieșirea \ $Z_3 Z_2 Z_1 Z_0$*],
                [*Starea*], [*#q3#q2#q1#q0*], [*Starea*], [*#q3#q2#q1#q0*], [*Starea*], [*#q3#q2#q1#q0*],
            ),
            ..for k in range(16) {
                (
                    [$S_#k$],
                    raw(bits(cod.at(k), 4)),
                    [$S_#nxt(k)$],
                    raw(bits(cod.at(nxt(k)), 4)),
                    [$S_#prv(k)$],
                    raw(bits(cod.at(prv(k)), 4)),
                    raw(bits(seq.at(k), 4)),
                )
            },
        ),
        caption: [Tabelul de tranziție al automatului.],
    ) <tab_tranzitie>
]

#pagebreak()

Prin transpunerea tabelului de tranziție pe diagrama stărilor la momentul $t$ se obține diagrama stărilor următoare: în
fiecare celulă se trec codurile stărilor în care trece automatul din starea respectivă, pentru $x = 1$ (sus) și pentru
$x = 0$ (jos).

#align(center)[
    #kmap(
        s => {
            let k = st-of(s)
            text(size: 0.8em)[
                #raw(bits(cod.at(nxt(k)), 4)) \
                #raw(bits(cod.at(prv(k)), 4))
            ]
        },
        caption: [Diagrama stărilor următoare: $y(t+1)$ pentru $x = 1$ (sus) și $x = 0$ (jos).],
        w: 4.2em,
        h: 3.4em,
    ) <fig_diag_t1>
]

=== Diagramele stărilor următoare pentru fiecare variabilă de stare

Diagrama din @fig_diag_t1 se descompune în patru diagrame, câte una pentru fiecare variabilă de stare $y_i (t+1)$,
$i = 0, 1, 2, 3$. Variabila de sens $x$ este introdusă ca variabilă reziduală (înscrisă în celule), astfel încât
diagramele rămân de dimensiune $4 times 4$; acestea sunt diagrame cu variabile introduse (VID). Pentru fiecare celulă, comparând bitul $y_i$ al stării următoare în cele
două regimuri, rezultă una dintre situațiile:

#align(center)[
    #table(
        columns: 3,
        align: center + horizon,
        stroke: 0.5pt + luma(150),
        inset: (x: 10pt, y: 5pt),
        table.header([*$y_i (t+1)$ pentru $x = 1$*], [*$y_i (t+1)$ pentru $x = 0$*], [*Se înscrie în celulă*]),
        [0], [0], [$0$],
        [1], [1], [$1$],
        [1], [0], [$x$],
        [0], [1], [$overline(x)$],
    )
]

#grid(
    columns: (1fr, 1fr),
    gutter: 1.5em,
    kmap(s => next-bit(s, 3), w: 2.9em, caption: [Diagrama stării următoare $y_3 (t+1)$.]),
    kmap(s => next-bit(s, 2), w: 2.9em, caption: [Diagrama stării următoare $y_2 (t+1)$.]),

    kmap(s => next-bit(s, 1), w: 2.9em, caption: [Diagrama stării următoare $y_1 (t+1)$.]),
    kmap(s => next-bit(s, 0), w: 2.9em, caption: [Diagrama stării următoare $y_0 (t+1)$.]),
)

Exemplu de citire: în starea $S_1$ (codul `0001`, celula 1), la numărare directă automatul trece în $S_2$ (`0011`),
iar la numărare inversă în $S_0$ (`0000`). Pentru variabilele $y_3$ și $y_2$ ambele valori sunt 0, deci în celula 1 a
diagramelor $y_3 (t+1)$ și $y_2 (t+1)$ se înscrie $0$; pentru $y_1$ și $y_0$ valorile sunt 1 la numărare directă și 0
la numărare inversă, deci se înscrie $x$. Analog, în starea $S_2$ (codul `0011`, celula 3) automatul trece în $S_3$
(`0010`) sau în $S_1$ (`0001`): bitul $y_0$ este 0 la numărare directă și 1 la numărare inversă, deci în celula 3 a
diagramei $y_0 (t+1)$ se înscrie $overline(x)$.

Ca o consecință a codificării adiacente, în fiecare celulă apar exact două intrări dependente de $x$: una pentru
variabila care comută la numărarea directă și una pentru variabila care comută la numărarea inversă. Celelalte două
variabile își păstrează valoarea din starea prezentă, $y_i (t+1) = y_i (t)$.

Aceste patru diagrame descriu complet funcția de tranziție a automatului, $y(t+1) = f(x, y(t))$, și constituie punctul
de plecare pentru etapa următoare, obținerea funcțiilor de excitație. Pentru bistabilul D, starea următoare este egală
cu valoarea aplicată pe intrarea de date, $y_i (t+1) = D_i$, deci diagramele stărilor următoare sunt chiar *diagramele de
excitație* ale bistabililor D: $D_i = Y_i = y_i (t+1)$. Pentru bistabilul JK, diagramele de excitație $J_i$ și $K_i$ se
obțin din aceleași diagrame, prin aplicarea tabelului de excitație al bistabilului JK pe fiecare celulă
(@sec_excitatie).

#pagebreak()

#align(left)[
    == Funcțiile de Excitație <sec_excitatie>
]

#v(before_rect)

#cerinta[
    Obținerea expresiilor funcțiilor de excitație pentru automatele elementare ce compun registrul de stare.
]

#v(1em)

// ce sunt functiile de excitatie
Registrul de stare este format din patru automate elementare (bistabili), câte unul pentru fiecare variabilă de stare
$y_i$. Funcțiile de excitație sunt semnalele aplicate pe intrările acestor bistabili, calculate de secțiunea
combinațională din variabilele de stare și din variabila de sens $x$, astfel încât la apariția unui impuls de numărare
fiecare bistabil să treacă în valoarea cerută de diagramele stărilor următoare. Forma lor depinde de tipul bistabilului,
prin ecuația caracteristică a acestuia @moldo @wakerly2002:

$
    "bistabil D:" quad y_i (t+1) = D_i, #h(3em) "bistabil JK:" quad y_i (t+1) = J_i overline(y_i) + overline(K_i) y_i.
$

=== Metoda de minimizare a diagramelor VID

Diagramele de excitație conțin în celule, pe lângă valorile 0 și 1, variabila introdusă $x$ și negata ei, $overline(x)$.
Pentru minimizarea unor astfel de diagrame cu variabile introduse (VID) se parcurg următoarele etape @moldo:

/ Pasul I: toate variabilele introduse se consideră egale cu 0 și se formează subcuburi numai cu celulele care
    conțin valoarea 1;
/ Pasul II: toate celulele care conțin valoarea 1 se consideră combinații indiferente (notate cu $*$) și se formează
    subcuburi care cuprind celulele ce conțin variabila introdusă;
/ Pasul III: se face conjuncția dintre variabila introdusă și implicanții primi obținuți la pasul II;
/ Pasul IV: se face disjuncția termenilor obținuți la pașii I și III.

Deoarece în diagrame apar două variabile introduse, $x$ și $overline(x)$, pașii II și III se aplică pe rând pentru
fiecare dintre ele, cealaltă fiind considerată egală cu 0. Pe lângă notația $*$, în diagramele bistabilului JK apar și
combinații indiferente propriu-zise, notate cu „--”. Cele două notații arată originea diferită a indiferențelor, dar
ambele se tratează la fel: celulele respective pot fi incluse într-un subcub numai dacă acesta devine astfel mai mare.

În diagramele de mai jos, subcuburile pasului I sunt marcate cu verde, cele formate pentru $x$ cu albastru, iar cele
formate pentru $overline(x)$ cu roșu. Numărul din colțul fiecărei celule este echivalentul zecimal al codului
$y_3 y_2 y_1 y_0$, iar subcuburile pot cuprinde și celule situate pe marginile opuse ale diagramei, care sunt adiacente.

=== Funcțiile de excitație pentru bistabilii D

Pentru bistabilii D, diagramele de excitație coincid cu diagramele stărilor următoare (@sec_t1), $D_i = Y_i =
y_i (t+1)$.

#minimizare("D_3", sym-D(3), grup-D.at(0))

Subcuburile pasului I sunt $y_3 y_1$ (celulele 10, 11, 14, 15) și $y_3 y_0$ (celulele 9, 11, 13, 15). La pasul II,
variabila $x$ apare în celulele 4 și 12, care formează subcubul $y_2 thin overline(y_1) thin overline(y_0)$, iar
$overline(x)$ în celulele 0 și 8, adiacente prin marginile diagramei, care formează subcubul $overline(y_2) thin
overline(y_1) thin overline(y_0)$.

#minimizare("D_2", sym-D(2), grup-D.at(1))

#minimizare("D_1", sym-D(1), grup-D.at(2))

#minimizare("D_0", sym-D(0), grup-D.at(3))

Diagrama funcției $D_0$ nu conține nicio celulă cu 0 sau 1, iar celulele cu $x$ alternează cu cele cu $overline(x)$
ca pe o tablă de șah. Nu se pot forma decât subcuburi de câte două celule, deci expresia are opt termeni. Variabila
$y_0$ preia valoarea lui $x$ atunci când numărul de variabile egale cu 1 dintre $y_3, y_2, y_1$ este par și valoarea
lui $overline(x)$ atunci când acesta este impar. Expresia de mai sus este, așadar, forma disjunctivă a funcției de
paritate, care se poate scrie mai compact cu operatorul SAU-EXCLUSIV: $D_0 = x xor y_3 xor y_2 xor y_1$.

În concluzie, funcțiile de excitație pentru implementarea registrului de stare cu bistabili D sunt:

#rect(width: 100%, inset: 10pt, stroke: 0.5pt + luma(150))[
    #mth-bloc(
        grup-D.enumerate().map(((i, gs)) => "D_" + str(3 - i) + " &= " + expr-str(gs, lung: true)).join(" \\ "),
    )
    sau, sub formă compactă, $D_0 = x xor y_3 xor y_2 xor y_1$.
]

=== Funcțiile de excitație pentru bistabilii JK

Valorile intrărilor $J_i$ și $K_i$ se stabilesc din tabelul de excitație al bistabilului JK (@tab_exc_jk), care indică,
pentru fiecare tranziție $y_i (t) arrow.r y_i (t+1)$, valorile necesare pe cele două intrări.

#align(center)[
    #grid(
        columns: 2,
        column-gutter: 2em,
        align: horizon,
        [
            #figure(
                table(
                    columns: 4,
                    align: center + horizon,
                    stroke: 0.5pt + luma(150),
                    inset: (x: 9pt, y: 4.5pt),
                    table.header([*$y_i (t)$*], [*$y_i (t+1)$*], [*$J_i$*], [*$K_i$*]),
                    [0], [0], [0], [--],
                    [0], [1], [1], [--],
                    [1], [0], [--], [1],
                    [1], [1], [--], [0],
                ),
                caption: [Tabelul de excitație al bistabilului JK.],
            ) <tab_exc_jk>
        ],
        [
            #figure(
                table(
                    columns: 3,
                    align: center + horizon,
                    stroke: 0.5pt + luma(150),
                    inset: (x: 9pt, y: 4.5pt),
                    table.header([*Celula din $Y_i$*], [*$J_i$*], [*$K_i$*]),
                    [$y_i = 0$, conține $v$], [$v$], [--],
                    [$y_i = 1$, conține $v$], [--], [$overline(v)$],
                ),
                caption: [Completarea diagramelor $J_i$ și $K_i$.],
            ) <tab_jk_reguli>
        ],
    )
]

Aplicând tabelul de excitație pe fiecare celulă a diagramei $Y_i$, rezultă regula din @tab_jk_reguli, unde $v$ este
conținutul celulei ($0$, $1$, $x$ sau $overline(x)$). În celulele în care $y_i = 0$, intrarea $J_i$ primește chiar
valoarea stării următoare, iar $K_i$ este indiferentă. În celulele în care $y_i = 1$, intrarea $K_i$ primește negata
valorii stării următoare ($overline(1) = 0$, $overline(x) arrow.r x$ etc.), iar $J_i$ este indiferentă. Fiecare
diagramă $J_i$ și $K_i$ are, așadar, jumătate din celule indiferente (marcate cu „--”).

Deoarece codificarea este adiacentă, în diagramele $J_i$ și $K_i$ nu apare nicio celulă cu valoarea 1: un bistabil nu
comută niciodată independent de sensul numărării. Pasul I nu produce, prin urmare, niciun termen, iar funcțiile se
obțin numai din subcuburile formate pentru $x$ și $overline(x)$, extinse peste combinațiile indiferente.

#grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5em,
    row-gutter: 1.2em,
    ..for i in range(4) {
        let n = str(3 - i)
        (
            minimizare-jk("J_" + n, sym-J(3 - i), grup-J.at(i)),
            minimizare-jk("K_" + n, sym-K(3 - i), grup-K.at(i)),
        )
    },
)

Se observă că funcțiile $J_i$ conțin exact termenii funcțiilor $D_i$ care depind de $x$, iar funcțiile $K_i$ conțin
aceiași termeni, cu $x$ și $overline(x)$ schimbate între ele. Termenii lui $D_i$ fără $x$ (pasul I) corespund situațiilor
în care bistabilul își păstrează valoarea; în cazul bistabilului JK, menținerea valorii este asigurată de combinația
$J_i = K_i = 0$, deci acești termeni nu mai sunt necesari. Ca și la bistabilul D, funcțiile pentru $y_0$ sunt funcții
de paritate: $J_0 = x xor y_3 xor y_2 xor y_1$ și $K_0 = overline(J_0)$.

În concluzie, funcțiile de excitație pentru implementarea registrului de stare cu bistabili JK sunt:

#rect(width: 100%, inset: 10pt, stroke: 0.5pt + luma(150))[
    #mth-bloc(
        range(4)
            .map(i => (
                "J_" + str(3 - i) + " &= " + expr-str(grup-J.at(i), lung: true),
                "K_" + str(3 - i) + " &= " + expr-str(grup-K.at(i), lung: true),
            ))
            .flatten()
            .join(" \\ "),
    )
    sau, sub formă compactă, $J_0 = x xor y_3 xor y_2 xor y_1$ și $K_0 = overline(x xor y_3 xor y_2 xor y_1)$.
]

Toate expresiile obținute au fost verificate prin înlocuire în tabelul de tranziție (@tab_tranzitie), pentru toate cele
16 stări și ambele sensuri de numărare.

#pagebreak()

#align(left)[
    == Funcțiile de Ieșire <sec_iesiri>
]

#v(before_rect)

#cerinta[
    Obținerea expresiilor funcțiilor de ieșire ale automatului.
]

#v(1em)

// automat Moore: iesirile depind numai de stare
Automatul proiectat este de tip Moore: valoarea afișată depinde numai de starea în care se află automatul, nu și de
variabila de sens $x$. Funcțiile de ieșire au, prin urmare, forma

$
    Z_j = g_j (y_3, y_2, y_1, y_0), quad j = 0, 1, 2, 3,
$

și sunt realizate de o secțiune logică combinațională separată, care convertește codul stării, $y_3 y_2 y_1 y_0$, în
numărul afișat, $Z_3 Z_2 Z_1 Z_0$. Această secțiune este necesară deoarece, în urma codificării adiacente a stărilor
(@sec_codificare), ieșirea nu mai coincide cu starea. Deoarece funcțiile de ieșire nu depind de $x$, ele se obțin din
diagrame Karnaugh obișnuite, fără variabile introduse. De asemenea, toate cele 16 combinații ale variabilelor de stare
sunt utilizate, deci diagramele nu conțin combinații indiferente, iar funcțiile sunt complet specificate.

// tabelul de adevar, ordonat dupa cod
Diagramele se completează pe baza codificării din @tab_cod. Pentru ușurința citirii, în @tab_iesiri aceeași informație
este ordonată după codul stării, adică după numărul celulei din diagrama Karnaugh. De exemplu, celula 7 (codul `0111`)
corespunde stării $S_5$, în care se afișează numărul 14 (`1110`), deci în celula 7 se înscrie 1 în diagramele $Z_3$,
$Z_2$ și $Z_1$ și 0 în diagrama $Z_0$.

#figure(
    table(
        columns: 10,
        align: center + horizon,
        stroke: 0.5pt + luma(150),
        inset: (x: 6pt, y: 4pt),
        table.header(
            ..range(2)
                .map(_ => (
                    [*Celula*],
                    [*#q3#q2#q1#q0*],
                    [*Starea*],
                    [*$Z_3 Z_2 Z_1 Z_0$*],
                    [*N*],
                ))
                .flatten(),
        ),
        ..for c in range(8) {
            for cc in (c, c + 8) {
                let k = st-of(cc)
                ([#cc], raw(bits(cc, 4)), [$S_#k$], raw(bits(seq.at(k), 4)), [#seq.at(k)])
            }
        },
    ),
    caption: [Tabelul de adevăr al funcțiilor de ieșire, ordonat după codul stării.],
) <tab_iesiri>

// metoda
Pentru fiecare funcție de ieșire, celulele care conțin 1 se grupează în subcuburi cât mai mari, de dimensiune putere a
lui 2 (1, 2, 4 sau 8 celule adiacente), astfel încât fiecare celulă cu 1 să fie acoperită de cel puțin un subcub, iar
numărul de subcuburi să fie minim @moldo @wakerly2002. Fiecărui subcub îi corespunde un termen produs, iar funcția
rezultă ca disjuncția acestor termeni. Celulele cu 1 sunt marcate cu verde, iar în colțul din stânga jos al fiecărei
celule sunt trecute etichetele subcuburilor din care face parte; subcuburile pot cuprinde și celule situate pe
marginile opuse ale diagramei.

=== Funcția de ieșire $Z_3$

#bloc-z(3)

Funcția $Z_3$ este cea mai complexă. Celulele 4, 7 și 13 nu au nicio celulă vecină care să conțină 1, deci fiecare
dintre ele formează singură un subcub, căruia îi corespunde un termen cu toate cele patru variabile. Celula 10 face parte
din patru subcuburi (a, b, c și d), deoarece este singura celulă prin care celulele 2, 8, 11 și 14 se pot grupa.

=== Funcția de ieșire $Z_2$

#bloc-z(2)

Pentru $Z_2$ există două acoperiri minime echivalente: celula 13 poate fi grupată fie cu celula 15 (subcubul
$y_3 thin y_2 thin y_0$, ales mai sus), fie cu celula 9 (subcubul $y_3 thin overline(y_1) thin y_0$), ambele variante
având același număr de termeni și de literali.

=== Funcția de ieșire $Z_1$

#bloc-z(1)

=== Funcția de ieșire $Z_0$

#bloc-z(0)

// hazard la iesire
Forma minimă a funcției $Z_0$ trebuie însă analizată și din punctul de vedere al hazardului. La tranziția dintre stările
$S_2$ (codul `0011`, celula 3) și $S_3$ (codul `0010`, celula 2), care are loc în ambele sensuri de numărare, ieșirea
$Z_0$ are valoarea 1 atât înainte, cât și după tranziție (numerele afișate sunt 3 și 11). Cele două celule sunt însă
acoperite de subcuburi diferite: celula 3 de subcubul b, iar celula 2 de subcubul a. La trecerea din $S_2$ în $S_3$
variabila $y_0$ comută din 1 în 0, termenul $overline(y_3) thin overline(y_2) thin y_0$ devine 0, iar termenul
$y_1 thin overline(y_0)$ devine 1. Dacă primul se anulează înainte ca al doilea să devină 1 (din cauza întârzierii
inversorului care generează $overline(y_0)$), la ieșire apare un impuls parazit de scurtă durată în 0 (_hazard static
în 1_). Situația este analogă la trecerea inversă, din $S_3$ în $S_2$. Pentru a elimina acest hazard se adaugă termenul redundant corespunzător subcubului d, format din
celulele 2 și 3 (marcat cu roșu în diagramă), care rămâne egal cu 1 pe toată durata tranziției:

$
    Z_0 = y_1 thin overline(y_0) + overline(y_3) thin overline(y_2) thin y_0 + overline(y_3) thin y_2 thin overline(y_1)
    + underbrace(overline(y_3) thin overline(y_2) thin y_1, "termen redundant").
$

Pentru celelalte trei funcții de ieșire nu există astfel de situații: la fiecare tranziție a automatului în care o ieșire
rămâne egală cu 1, cele două celule implicate sunt acoperite de un subcub comun. Spre deosebire de ieșiri, care sunt
transmise permanent în exterior, funcțiile de excitație sunt preluate de bistabili numai la apariția frontului activ,
după stabilizarea lor, astfel încât eventualele impulsuri parazite ale acestora nu influențează funcționarea
automatului.

// concluzie
În concluzie, funcțiile de ieșire ale automatului sunt:

#rect(width: 100%, inset: 10pt, stroke: 0.5pt + luma(150))[
    #mth-bloc(
        range(4)
            .map(i => {
                let j = 3 - i
                "Z_" + str(j) + " &= " + expr-z(grup-Z.at(i), cu-red: true)
            })
            .join(" \\ "),
    )
]

Expresiile au fost verificate pentru toate cele 16 stări, prin comparare cu numerele cerute de caietul de sarcini
(@tab_iesiri). Împreună cu funcțiile de excitație din @sec_excitatie, ele descriu complet secțiunea combinațională a
automatului și constituie punctul de plecare pentru implementarea cu circuite integrate.

#pagebreak()

#bibliography("bibliography.yml")
