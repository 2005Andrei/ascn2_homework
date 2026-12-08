#import "@preview/cetz:0.4.2"

#let q3 = $y_3$
#let q2 = $y_2$
#let q1 = $y_1$
#let q0 = $y_0$
#let xn = $overline(X)$
#let cu = $"CU"$
#let cd = $"CD"$

#let seq = (0, 5, 3, 11, 7, 14, 1, 9, 2, 12, 6, 13, 15, 10, 4, 8)
#let nxt(k) = calc.rem(k + 1, 16)
#let prv(k) = calc.rem(k + 15, 16)
#let pos-of(v) = seq.position(x => x == v)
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

#let kmap(cell, caption: none, w: 3.4em, h: 2.6em) = figure(
    table(
        columns: (auto, w, w, w, w),
        rows: (auto, h, h, h, h),
        align: center + horizon,
        stroke: 0.5pt + luma(150),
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
    ),
    kind: image,
    caption: caption,
)

#let next-bit(s, b) = {
    let k = pos-of(s)
    let u = bit(seq.at(nxt(k)), b)
    let d = bit(seq.at(prv(k)), b)
    if u == d { str(u) } else if u == 1 { $X$ } else { $overline(X)$ }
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
(Count Up) și #cd (Count Down), aplicate din exterior; nu există un ceas propriu al sistemului.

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
ale semnalelor externe #cu și #cd.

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
determinate de combinațiile semnalelor #cu și #cd din tabelul de mai jos.

#align(center)[
    #figure(
        table(
            columns: (5em, 5em, 10em),
            align: center + horizon,
            stroke: 0.5pt + luma(150),
            table.header([*#cu*], [*#cd*], [*Modul*]),
            [$0 arrow.t 1$], [$1$], [Numără direct],
            [$1$], [$0 arrow.t 1$], [Numără invers],
        ),
        caption: [Regimurile de funcționare ale automatului.],
    )
]

Secvența conține toate cele $16$ numere reprezentabile pe 4 biți, fiecare apărând o singură dată, deci automatul are
$N = 16$ stări distincte, notate în continuare $S_0, S_1, ..., S_15$ în ordinea în care apar în secvență. Numărul minim
de variabile de stare este

$
    n = ceil(log_2 N) = ceil(log_2 16) = 4,
$

astfel încât registrul de stare va conține patru automate elementare (bistabili), notate cu indicii $i = 0, ..., 3$.
Ieșirea $Q_i$ a bistabilului $i$ reprezintă variabila de stare $y_i$, iar starea automatului este dată de combinația
#q3#q2#q1#q0; indicele fiecărei variabile corespunde ponderii bitului ($2^i$). Deoarece se cere o numărare _binară_,
pentru fiecare stare s-a ales drept cod chiar reprezentarea binară naturală a numărului afișat (#q3 -- bitul cel mai
semnificativ). Această alocare are două consecințe importante:

- ieșirile automatului coincid cu variabilele de stare, $Z_i = y_i$, deci automatul este de tip *Moore*, iar funcțiile
    de ieșire nu mai necesită o logică de decodificare;
- toate cele $2^4 = 16$ combinații ale variabilelor de stare sunt utilizate, prin urmare nu există combinații
    indiferente, iar funcțiile stărilor următoare sunt complet specificate.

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
                table.header([*Starea*], [*N*], [*#q3*], [*#q2*], [*#q1*], [*#q0*]),
                ..for k in range(16) {
                    let v = seq.at(k)
                    ([$S_#k$], [#v], ..range(3, -1, step: -1).map(i => [#bit(v, i)]))
                },
            ),
            caption: [Codificarea stărilor automatului.],
        ) <tab_cod>
    ],
    [
        Pe lângă cele două regimuri active, trebuie precizat comportamentul automatului pentru celelalte situații
        posibile ale intrărilor:

        - dacă #cu și #cd sunt stabile (nu apare niciun front pozitiv), automatul rămâne în starea curentă, care este o
            stare stabilă;
        - un front $0 arrow.t 1$ pe #cu în timp ce $#cd = 0$, respectiv pe #cd în timp ce $#cu = 0$, nu corespunde
            niciunui regim din caietul de sarcini și nu produce tranziție;
        - aplicarea simultană a fronturilor pe ambele intrări este considerată o combinație interzisă (nu apare în
            funcționarea normală).

        Pentru scrierea compactă a condițiilor de tranziție se folosesc notațiile:

        $
            E_D = #cu arrow.t dot #cd, #h(2em) E_I = #cd arrow.t dot #cu
        $

        unde $E_D$ este evenimentul de numărare directă, iar $E_I$ evenimentul de numărare inversă.
    ],
)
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
construirea organigramei funcționale, alocarea codurilor (diagrama stărilor la momentul $t$) și obținerea diagramelor
stărilor următoare (momentul $t+1$), pe baza cărora se vor determina ulterior funcțiile de excitație ale bistabililor.

Diagrama stărilor (graful de tranziție) reprezintă fiecare stare printr-un nod, iar fiecare tranziție printr-un arc
orientat, etichetat cu condiția care o provoacă @moldo. Pentru automatul proiectat, din fiecare stare $S_k$ pleacă trei
arce:

- spre starea $S_(k+1)$, la apariția evenimentului $E_D$ (numărare directă);
- spre starea $S_(k-1)$, la apariția evenimentului $E_I$ (numărare inversă);
- spre ea însăși (buclă), cât timp nu apare niciun eveniment activ: $overline(E_D) dot overline(E_I)$.

Indicii se consideră modulo 16, astfel încât succesorul stării $S_15$ (codul `1000`) este $S_0$ (codul `0000`), iar
predecesorul stării $S_0$ este $S_15$, secvența fiind circulară în ambele sensuri.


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
            #std.line(length: 1.1cm, stroke: 1pt + blue) #v(-8pt) #h(1.3cm) numărare directă:
            $E_D = #cu arrow.t dot #cd$ \
            #std.line(length: 1.1cm, stroke: 1pt + red) #v(-8pt) #h(1.3cm) numărare inversă: $E_I = #cd arrow.t dot #cu$
            \
            #std.line(length: 1.1cm, stroke: 1pt + luma(140)) #v(-8pt) #h(1.3cm) stare stabilă:
            $overline(E_D) dot overline(E_I)$
        ])
    }),
    caption: [Diagrama stărilor automatului (sub fiecare stare este trecut codul #q3#q2#q1#q0).],
) <fig_diag_stari>

#pagebreak()

== Metoda organigramei

Metoda organigramei este o metodă grafică ce permite transpunerea directă, rapidă și intuitivă a condițiilor de
funcționare pe care trebuie să le îndeplinească circuitul secvențial, sub forma unei scheme logice asemănătoare unui
program, alcătuită din intrări, stări și decizii. Elementele de bază ale organigramei de funcționare a oricărui circuit
secvențial, reprezentate în @fig_simboluri, sunt:

- *elementul de intrare* (a) -- un romb în care se înscrie variabila de intrare care exercită controlul; are o cale de
    intrare și două căi de ieșire, marcate cu 0 (NU, fals) și 1 (DA, adevărat), după valoarea variabilei testate;
- *elementul de stare* (b) -- un cerc în care se înscrie denumirea stării stabile; are o cale de intrare în stare și o
    cale de ieșire din stare;
- *elementul de ieșire* (c) -- un dreptunghi în care se înscrie denumirea variabilei de ieșire activate.

Așadar, în cercuri se notează stările circuitului, în dreptunghiuri ieșirile, iar intrările, testate în vederea
stabilirii evoluției circuitului, sunt plasate în romburi. Un drum care pleacă dintr-un element de stare, trece prin
elementele de intrare și ajunge la un alt element de stare descrie o tranziție a circuitului.

#v(before_rect)

#cerinta[
    Întocmirea organigramei funcționale a automatului secvențial descris mai sus.
]

#v(1em)

Organigrama se obține prin înlocuirea fiecărui nod al diagramei stărilor cu un bloc ASM. Blocul de stare al stării $S_k$
conține numele stării și codul ei, care reprezintă în același timp și valoarea ieșirilor (automat Moore, deci nu apar
blocuri de ieșire condiționată). Arcele care pleacă din $S_k$ sunt descompuse în două blocuri de decizie înlănțuite:

+ primul bloc testează evenimentul de numărare directă $E_D = #cu arrow.t dot #cd$; pe ieșirea 1 automatul trece în
    starea $S_(k+1)$;
+ pe ieșirea 0 a primului bloc se testează evenimentul de numărare inversă $E_I = #cd arrow.t dot #cu$; pe ieșirea 1
    automatul trece în starea $S_(k-1)$, iar pe ieșirea 0 se revine în starea $S_k$ (starea stabilă, în care automatul
    așteaptă un nou eveniment).

Deoarece cele 16 blocuri ASM formează o buclă închisă în ambele sensuri, pentru claritate tranzițiile de numărare
inversă și trecerea între cele două coloane ale organigramei au fost reprezentate prin conectori (cercuri care conțin
numele stării destinație). Fiecare bloc de stare are pe intrare un conector cu propriul nume, în care ajung toate
săgețile marcate cu acel nume. Ordinea de testare a celor două evenimente nu influențează funcționarea, deoarece $E_D$
și $E_I$ nu pot fi adevărate simultan.

#let organigrama = cetz.canvas(length: 0.58cm, {
    import cetz.draw: *
    let dy = 4.6
    let arr = (end: "stealth", fill: black, scale: 0.55)
    let lbl(p, t) = content(p, text(size: 7.5pt)[#t])
    let conector(p, k) = {
        circle(p, radius: 0.55, stroke: 0.6pt, fill: white)
        content(p, text(size: 7.5pt)[$S_#k$])
    }
    let romb(c, body) = {
        let (x, y) = c
        line((x - 1.8, y), (x, y + 0.8), (x + 1.8, y), (x, y - 0.8), close: true, stroke: 0.6pt, fill: rgb("#fdf6e3"))
        content(c, text(size: 7.5pt)[#body])
    }
    let stare(k, x0, y0, ultima: false, start: false) = {
        let jy = y0 + 1.0
        // intrare: conector + nod de jonctiune
        conector((x0 - 2.9, jy), k)
        line((x0 - 2.35, jy), (x0, jy), stroke: 0.6pt)
        circle((x0, jy), radius: 0.09, fill: black, stroke: none)
        line((x0, jy), (x0, y0 + 0.5), stroke: 0.6pt, mark: arr)
        if start {
            rect((x0 - 1.3, jy + 1.0), (x0 + 1.3, jy + 1.9), radius: 0.45, stroke: 0.6pt)
            content((x0, jy + 1.45), text(size: 7.5pt)[START])
            line((x0, jy + 1.0), (x0, jy), stroke: 0.6pt)
        }
        // blocul de stare
        rect((x0 - 1.7, y0 - 0.5), (x0 + 1.7, y0 + 0.5), stroke: 0.8pt, fill: rgb("#e8eef6"))
        content((x0, y0), text(size: 8.5pt)[$S_#k$ : #raw(bits(seq.at(k), 4))])
        // decizia 1: numarare directa
        line((x0, y0 - 0.5), (x0, y0 - 1.2), stroke: 0.6pt, mark: arr)
        romb((x0, y0 - 2.0), [$#cu arrow.t dot #cd$])
        // decizia 2: numarare inversa
        let x2 = x0 + 4.5
        line((x0 + 1.8, y0 - 2.0), (x2 - 1.8, y0 - 2.0), stroke: 0.6pt, mark: arr)
        lbl((x0 + 2.1, y0 - 1.7), [0])
        romb((x2, y0 - 2.0), [$#cd arrow.t dot #cu$])
        // decizia 2 = 0 -> ramane in S_k
        line((x2, y0 - 1.2), (x2, jy), (x0, jy), stroke: 0.6pt)
        lbl((x2 + 0.3, y0 - 0.95), [0])
        // decizia 2 = 1 -> S_(k-1)
        line((x2 + 1.8, y0 - 2.0), (x2 + 2.65, y0 - 2.0), stroke: 0.6pt, mark: arr)
        lbl((x2 + 2.05, y0 - 1.7), [1])
        conector((x2 + 3.2, y0 - 2.0), prv(k))
        // decizia 1 = 1 -> S_(k+1)
        lbl((x0 + 0.3, y0 - 3.05), [1])
        if ultima {
            line((x0, y0 - 2.8), (x0, y0 - 3.65), stroke: 0.6pt, mark: arr)
            conector((x0, y0 - 4.2), nxt(k))
        } else {
            line((x0, y0 - 2.8), (x0, y0 - dy + 1.0), stroke: 0.6pt)
        }
    }
    for i in range(8) {
        stare(i, 0, -i * dy, ultima: i == 7, start: i == 0)
        stare(8 + i, 12.5, -i * dy, ultima: i == 7)
    }
})

#figure(
    organigrama,
    caption: [Organigrama funcțională a automatului secvențial asincron.],
) <fig_organigrama>





#figure(
    image("./simboluri-organigrama.svg"),
    caption: "Elementele fundamentale ale organigramei",
) <fig_simboluri>

// diagrama ASM -- notatia folosita mai departe, in capitolul de proiectare
În literatură se folosește frecvent și o notație echivalentă, utilizată în continuare la întocmirea organigramei
funcționale a automatului. Diagrama ASM (_Algorithmic State Machine_) descrie funcționarea automatului printr-o schemă
logică asemănătoare unei scheme de program, construită din trei tipuri de blocuri @moldo @mano2002:

- *blocul de stare* (dreptunghi) -- conține numele stării, codul binar alocat acesteia și ieșirile necondiționate (de
    tip Moore) active în starea respectivă;
- *blocul de decizie* (romb) -- testează o condiție logică asupra variabilelor de intrare și are două ieșiri, marcate cu
    1 (condiție adevărată) și 0 (condiție falsă);
- *blocul de ieșire condiționată* (dreptunghi cu colțuri rotunjite) -- conține ieșirile de tip Mealy, activate numai pe
    o anumită cale de decizie.

Un bloc de stare împreună cu blocurile de decizie care îi urmează formează un _bloc ASM_ și descrie complet toate
tranzițiile posibile care pleacă din starea respectivă. Pornind de la organigramă se construiesc diagrama stărilor la
momentul $t$ (harta de alocare a codurilor) și diagramele stărilor următoare, de la momentul $t+1$, din care se obțin
apoi funcțiile de excitație ale bistabililor și funcțiile de ieșire.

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

S-a ales ca variabilele #q3#q2 să indexeze coloanele, iar variabilele #q1#q0 liniile, ambele în cod Gray
($00, 01, 11, 10$), astfel încât celulele vecine în diagramă să difere printr-o singură variabilă. În colțul fiecărei
celule este trecut echivalentul zecimal al codului, care coincide cu valoarea numărului afișat la ieșire.

#align(center)[
    #kmap(s => [$S_#pos-of(s)$], caption: [Diagrama stărilor la momentul $t$.], w: 3.6em, h: 3em) <fig_diag_t>
]

Se observă că toate cele 16 celule ale diagramei sunt ocupate, deci nu există stări neutilizate (combinații
indiferente). În consecință, nu există riscul ca automatul să ajungă, de exemplu la punerea sub tensiune, într-o stare
din afara ciclului de numărare: oricare ar fi starea inițială, automatul se află în secvența cerută.

O altă observație privește distanța Hamming dintre codurile a două stări consecutive. Dintre cele 16 tranziții ale
ciclului, doar 4 au loc între stări adiacente (care diferă printr-un singur bit): $S_2 arrow.r S_3$ (`0011` $arrow.r$
`1011`), $S_6 arrow.r S_7$ (`0001` $arrow.r$ `1001`), $S_11 arrow.r S_12$ (`1101` $arrow.r$ `1111`) și
$S_15 arrow.r S_0$ (`1000` $arrow.r$ `0000`). Restul tranzițiilor implică modificarea simultană a 2, 3 sau chiar 4
variabile de stare (de exemplu $S_5 arrow.r S_6$, `1110` $arrow.r$ `0001`). Într-o implementare asincronă cu bucle de
reacție directe, aceste tranziții ar produce curse critice între variabilele de stare. Din acest motiv, secțiunea de
memorie va fi realizată cu bistabili D, respectiv JK, comandați pe front de semnalul obținut din evenimentele de
numărare, toate variabilele de stare comutând astfel în același moment.

#pagebreak()

#align(left)[
    == Diagramele Stărilor Următoare (Momentul $t+1$)
]

#v(before_rect)

#cerinta[
    Întocmirea diagramelor stărilor următoare (de la momentul "t+1").
]

#v(1em)

Diagramele stărilor următoare indică, pentru fiecare stare prezentă $y(t)$, starea în care trece automatul la apariția
unui eveniment de numărare, $y(t+1)$. În absența unui eveniment, automatul rămâne în starea curentă ($y(t+1) = y(t)$),
această funcție de memorare fiind asigurată de bistabilii registrului de stare.

Conform organigramei, la apariția unui eveniment starea următoare depinde numai de tipul acestuia (direct sau invers).
Se introduce astfel variabila de sens $X$, definită prin:

$
    X = cases(
        1 #h(1em) "pentru numărare directă" (E_D = 1)",",
        0 #h(1em) "pentru numărare inversă" (E_I = 1)".",
    )
$

Valoarea lui $X$ poate fi stabilită din nivelurile semnalelor înaintea frontului activ: înaintea unei numărări directe
$#cu = 0$ și $#cd = 1$, iar înaintea unei numărări inverse $#cu = 1$ și $#cd = 0$. Cu această notație, tabelul de
tranziție al automatului, obținut direct din organigramă, este următorul.

#align(center)[
    #figure(
        table(
            columns: 7,
            align: center + horizon,
            stroke: 0.5pt + luma(150),
            inset: (x: 8pt, y: 4.5pt),
            table.header(
                table.cell(colspan: 2)[*Momentul $t$*],
                table.cell(colspan: 2)[*$t+1$, $X = 1$ (direct)*],
                table.cell(colspan: 2)[*$t+1$, $X = 0$ (invers)*],
                table.cell(rowspan: 2)[*N*],
                [*Starea*], [*#q3#q2#q1#q0*], [*Starea*], [*#q3#q2#q1#q0*], [*Starea*], [*#q3#q2#q1#q0*],
            ),
            ..for k in range(16) {
                (
                    [$S_#k$],
                    raw(bits(seq.at(k), 4)),
                    [$S_#nxt(k)$],
                    raw(bits(seq.at(nxt(k)), 4)),
                    [$S_#prv(k)$],
                    raw(bits(seq.at(prv(k)), 4)),
                    [#seq.at(k)],
                )
            },
        ),
        caption: [Tabelul de tranziție al automatului.],
    ) <tab_tranzitie>
]

#pagebreak()

Prin transpunerea tabelului de tranziție pe diagrama stărilor la momentul $t$ se obține diagrama stărilor următoare: în
fiecare celulă se trec codurile stărilor în care trece automatul din starea respectivă, pentru $X = 1$ (sus) și pentru
$X = 0$ (jos).

#align(center)[
    #kmap(
        s => {
            let k = pos-of(s)
            text(size: 0.8em)[
                #raw(bits(seq.at(nxt(k)), 4)) \
                #raw(bits(seq.at(prv(k)), 4))
            ]
        },
        caption: [Diagrama stărilor următoare: $y(t+1)$ pentru $X = 1$ (sus) și $X = 0$ (jos).],
        w: 4.2em,
        h: 3.4em,
    ) <fig_diag_t1>
]

=== Diagramele stărilor următoare pentru fiecare variabilă de stare

Diagrama din @fig_diag_t1 se descompune în patru diagrame, câte una pentru fiecare variabilă de stare $y_i (t+1)$,
$i = 0, 1, 2, 3$. Variabila de sens $X$ este introdusă ca variabilă reziduală (înscrisă în celule), astfel încât
diagramele rămân de dimensiune $4 times 4$. Pentru fiecare celulă, comparând bitul $y_i$ al stării următoare în cele
două regimuri, rezultă una dintre situațiile:

#align(center)[
    #table(
        columns: 3,
        align: center + horizon,
        stroke: 0.5pt + luma(150),
        inset: (x: 10pt, y: 5pt),
        table.header([*$y_i (t+1)$ pentru $X = 1$*], [*$y_i (t+1)$ pentru $X = 0$*], [*Se înscrie în celulă*]),
        [0], [0], [$0$],
        [1], [1], [$1$],
        [1], [0], [$X$],
        [0], [1], [$overline(X)$],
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

Exemplu de citire: în starea $S_1$ (codul `0101`, celula 5), la numărare directă automatul trece în $S_2$ (`0011`), iar
la numărare inversă în $S_0$ (`0000`). Pentru variabilele $y_3$ și $y_2$ ambele valori sunt 0, deci în celula 5 a
diagramelor $y_3 (t+1)$ și $y_2 (t+1)$ se înscrie $0$; pentru $y_1$ și $y_0$ valorile sunt 1, respectiv 0, deci se
înscrie $X$. Analog, în starea $S_8$ (codul `0010`, celula 2) automatul trece în $S_9$ (`1100`) sau în $S_7$ (`1001`):
bitul $y_0$ este 0 la numărare directă și 1 la numărare inversă, deci în celula 2 a diagramei $y_0 (t+1)$ se înscrie
$overline(X)$.

Aceste patru diagrame descriu complet funcția de tranziție a automatului, $y(t+1) = f(X, y(t))$, și constituie punctul
de plecare pentru etapa următoare: obținerea funcțiilor de excitație ale bistabililor D (pentru care $D_i = y_i (t+1)$)
și JK (prin aplicarea tabelului de excitație al bistabilului JK pe fiecare celulă).

#pagebreak()

#bibliography("bibliography.yml")
