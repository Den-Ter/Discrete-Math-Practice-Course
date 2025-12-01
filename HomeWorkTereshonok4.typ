
#set page(
  paper: "a4",
  margin: (top: 3cm, rest: 2cm),
  header: [
    #set text(10pt)
    #smallcaps[*Домашняя работа \#4*]
    #h(1fr)
    #smallcaps[*Дискретная математика*]
    \
    *Булева алгебра*
    #h(1fr)
    *Терешонок Денис*
    #place(bottom, dy: 0.4em)[
      #line(length: 100%, stroke: 0.6pt)
    ]
  ],
)

#let bfunc(n, k) = $f^((#n))_#k$


#show heading.where(level: 2): set block(below: 1em, above: 1.4em)
#set text(size: 12pt)

= 1 Карты Карно


#block(sticky: true)[
  #set text(size: 13pt)
  *a) Генерация функций*
]

#set text(size: 12pt)
*_1. Хеш SHA-256_*

Хеш SHA-256 строки `s = "DM Fall 2025 HW4"` равен:
#raw(
"
61398e3ace14c5784518c2d297fbc1fecc11954a7e6f1e28dadfef141ed7d362
",
block: true,
lang: "text"
)

*_2. Деление на 32-битные блоки_*

Разделим `h` на восемь 32-битных блоков:  
$h = h_0 || h_1 || dots || h_7$

#table(
  columns: 1,
  align: (left, left),
  stroke: 0.7pt,

  [
    *h₀*: 
    `01100001001110011000111000111010`
  ],
  [
    *h₁*: 
    `11001110000101001100010101111000`
  ],
  [
    *h₂*: 
    `01000101000110001100001011010010`
  ],
  [
    *h₃*: 
    `10010111111110111100000111111110`
  ],
  [
    *h₄*: 
    `11001100000100011001010101001010`
  ],

  [
    *h₅*: 
    `01111110011011110001111000101000`
  ],
  [
    *h₆*: 
    `11011010110111111110111100010100`
  ],
  [
    *h₇*: 
    `00011110110101111101001101100010`
  ],
)


*_3. XOR всех блоков_*

#raw(
"
01100001001110011000111000111010
11001110000101001100010101111000
01000101000110001100001011010010
10010111111110111100000111111110
11001100000100011001010101001010
01111110011011110001111000101000
11011010110111111110111100010100
00011110110101111101001101100010
--------------------------------
00001011101110001111111101111010
",
block: true,
lang: "text"
)

*_4. Применение маски_*

#raw(
"
d:   00001011101110001111111101111010
mask 01110001101111101000100101110110
-------------------------------------
w:   01111010000001100111011000001100
",
block: true,
lang: "text"
)

#import "@preview/cetz:0.4.2"

#block(sticky: true)[
  #set text(size: 13pt)
  *b) В попытках освоить K-Map*
]
#set text(size: 12pt)

#import cetz: canvas, draw

#align(center)[
  
  #canvas({
    import draw: *

    grid(
      (0, 0),
      (8, 4),
      stroke: 0.4pt,
    )

    content((0.5, 4), [000], anchor: "south", padding: 0.2)
    content((1.5, 4), [001], anchor: "south", padding: 0.2)
    content((2.5, 4), [011], anchor: "south", padding: 0.2)
    content((3.5, 4), [010], anchor: "south", padding: 0.2)
    content((4.5, 4), [110], anchor: "south", padding: 0.2)
    content((5.5, 4), [111], anchor: "south", padding: 0.2)
    content((6.5, 4), [101], anchor: "south", padding: 0.2)
    content((7.5, 4), [100], anchor: "south", padding: 0.2)

    content((0, 3.5), [00], anchor: "east", padding: 0.2)
    content((0, 2.5), [01], anchor: "east", padding: 0.2)
    content((0, 1.5), [11], anchor: "east", padding: 0.2)
    content((0, 0.5), [10], anchor: "east", padding: 0.2)

    content((0.5, 3.5), [$0$], anchor: "center")
    content((0.5, 2.5), [$0$], anchor: "center")
    content((0.5, 1.5), [$0$], anchor: "center")
    content((0.5, 0.5), [$0$], anchor: "center")

    content((1.5, 3.5), [*$1$*], anchor: "center")
    content((1.5, 2.5), [$0$], anchor: "center")
    content((1.5, 1.5), [$0$], anchor: "center")
    content((1.5, 0.5), [*$1$*], anchor: "center")

    content((2.5, 3.5), [*$1$*], anchor: "center")
    content((2.5, 2.5), [$0$], anchor: "center")
    content((2.5, 1.5), [$0$], anchor: "center")
    content((2.5, 0.5), [*$1$*], anchor: "center")

    content((3.5, 3.5), [*$1$*], anchor: "center")
    content((3.5, 2.5), [$0$], anchor: "center")
    content((3.5, 1.5), [$0$], anchor: "center")
    content((3.5, 0.5), [*$1$*], anchor: "center")

    content((4.5, 3.5), [*$1$*], anchor: "center")
    content((4.5, 2.5), [*$1$*], anchor: "center")
    content((4.5, 1.5), [$0$], anchor: "center")
    content((4.5, 0.5), [*$1$*], anchor: "center")

    content((5.5, 3.5), [$0$], anchor: "center")
    content((5.5, 2.5), [$0$], anchor: "center")
    content((5.5, 1.5), [$0$], anchor: "center")
    content((5.5, 0.5), [$0$], anchor: "center")

    content((6.5, 3.5), [$0$], anchor: "center")
    content((6.5, 2.5), [*$1$*], anchor: "center")
    content((6.5, 1.5), [*$1$*], anchor: "center")
    content((6.5, 0.5), [*$1$*], anchor: "center")

    content((7.5, 3.5), [*$1$*], anchor: "center")
    content((7.5, 2.5), [$0$], anchor: "center")
    content((7.5, 1.5), [*$1$*], anchor: "center")
    content((7.5, 0.5), [$0$], anchor: "center")

    line((-0.7, 0), (-0.7, 2))
    content((-0.7, 1), std.rotate(-90deg)[$A$], anchor: "east", padding: 0.2)
    line((8.2, 1), (8.2, 3))
    content((8.2, 2), std.rotate(-90deg)[$B$], anchor: "west", padding: 0.2)
    line((4, -0.6), (8, -0.6))
    content((6, -0.6), [$C$], anchor: "north", padding: 0.2)
    line((2, -0.3), (6, -0.3))
    content((3, -0.3), [$D$], anchor: "north", padding: 0.2)
    line((1, 4.7), (3, 4.7))
    content((2, 4.7), [$E$], anchor: "south", padding: 0.2)
    line((5, 4.7), (7, 4.7))
    content((6, 4.7), [$E$], anchor: "south", padding: 0.2)
  })
]

#block(sticky: true)[
  #set text(size: 13pt)
  *c) Нахождение минимальных форм*
]
#set text(size: 12pt)

*_1. минимальные КНФ и ДНФ для функции_*

#align(center)[
  #box(
    stroke: 4pt + black,
    inset: 2pt,
  )[
    #image("pictures/minDNF_KMAP.jpg", width: 50%)
  ]
]

#text(fill: red)[Красная область] даёт: $overline(B) and overline(C) and E$ 

#text(fill: orange)[Оранжевая область] даёт: $overline(B) and D and overline(E)$

#text(fill: purple)[Фиолетовая область] даёт: $A and C and overline(D) and E$

#text(fill: green)[Зеленая область] даёт: $overline(A) and C and D and overline(E)$

#text(fill: rgb("#026fa6"))[Синяя область] даёт: $B and C and overline(D) and E$

#text(fill: rgb("#68a2bf"))[Голубая область] даёт: $overline(A) and overline(B) and C and overline(E)$

#text(fill: rgb("#024e1e"))[Темно-зеленая область] даёт: $A and B and C and overline(D)$

*Итоговая минимальная ДНФ* 

$(overline(B) and overline(C) and E) or (overline(B) and D and overline(E)) or (A and C and overline(D) and E) or (overline(A) and C and D and overline(E)) or (B and C and overline(D) and E) or (overline(A) and overline(B) and C and overline(E)) or (A and B and C and overline(D))$

#align(center)[
  #box(
    stroke: 4pt + black,
    inset: 2pt,
  )[
    #image("pictures/maxterm_K_Map.jpg", width: 50%)
  ]
]

#text(fill: red)[Красная область] даёт: $overline(B) or C$ 

#text(fill: yellow)[Желтая область] даёт: $C or D or E$

#text(fill: orange)[Оранжевая область] даёт: $overline(A) or overline(B) or overline(D)$

#text(fill: purple)[Фиолетовая область] даёт: $overline(A) or B or D or E$

#text(fill: green)[Зеленая область] даёт: $overline(C) or overline(D) or overline(E)$

#text(fill: rgb("#68a2bf"))[Голубая область] даёт: $A or B or overline(C) or overline(E)$

#text(fill: rgb("#024e1e"))[Темно-зеленая область] даёт: $A or overline(B) or D or E$

*Итоговая минимальная КНФ* 

$(overline(B) or C) and (C or D or E) and (overline(A) or overline(B) or overline(D)) and (overline(A) or B or D or E) and (overline(C) or overline(D) or overline(E)) and (A or B or overline(C) or overline(E)) and (A or overline(B) or D or E)$

*_2. Посчитать простые импликанты _*

#set text(size: 5pt)
#table(

  columns: 15,
  stroke: 1pt,
  align: center,

  // 1-я строка
  [-], [$ overline(A) overline(B) overline(C) overline(D) E$], [$ overline(A) overline(B) overline(C) D E$], [$ overline(A) overline(B) overline(C) D overline(E)$], [$ overline(A) overline(B) C D overline(E)$], [$ overline(A) overline(B) C overline(D) overline(E)$], [$ overline(A) B C D overline(E)$], [$ overline(A) B C overline(D) E$], [$ A B C overline(D) E$], [$ A B C overline(D) overline(E)$], [$ A overline(B) overline(C) overline(D) E$], [$ A overline(B) overline(C) D E$], [$ A overline(B) overline(C) D overline(E)$], [$ A overline(B) C D overline(E)$], [$ A overline(B) C overline(D) E$],
  // 2-я
  [$overline(B) overline(C) E$], [*+*], [*+*], [], [], [], [], [], [], [], [*+*], [*+*], [], [], [],
  // 3-я
  [$overline(B) D overline(E)$], [], [], [*+*], [*+*], [], [], [], [], [], [], [], [*+*], [*+*], [],
  // 4-я
  [$overline(A) C D overline(E)$], [], [], [], [*+*], [], [*+*], [], [], [], [], [], [], [], [],
  // 5-я
  [$overline(A) overline(B) C overline(E)$], [], [], [], [*+*], [*+*], [], [], [], [], [], [], [], [], [],
  // 6-я
  [$B C overline(D) E$], [], [], [], [], [], [], [*+*], [*+*], [], [], [], [], [], [],
  // 7-я
  [$A C overline(D) E$], [], [], [], [], [], [], [], [*+*], [], [], [], [], [], [*+*],
  // 8-я
  [$A B C overline(D)$], [], [], [], [], [], [], [], [*+*], [*+*], [], [], [], [], [],
)

#set text(size: 12pt)
Все 7 импликант являются простыми, так как каждая из них покрывает уникальный минтерм, который больше не захватывает ни одна из импликант

*_3. $A and B and C$ = 1 don't care conditions_*

#align(center)[
  #box(
    stroke: 4pt + black,
    inset: 2pt,            // отступ между рамкой и картинкой
  )[
    #image("pictures/mintermChill.jpg", width: 50%)
  ]
]

#text(fill: red)[Красная область] даёт: $overline(B) and overline(C) and E$ 

#text(fill: orange)[Оранжевая область] даёт: $overline(A) and overline(B) and C and overline(E)$

#text(fill: purple)[Фиолетовая область] даёт: $A and overline(B) and overline(D) and E$

#text(fill: green)[Зеленая область] даёт: $overline(B) and D and overline(E)$

#text(fill: rgb("#026fa6"))[Синяя область] даёт: $B and C and overline(D) and E$

#text(fill: rgb("#024e1e"))[Темно-зеленая область] даёт: $C and D and overline(E)$

*Итоговая минимальная ДНФ с учетом _don't care conditions_ * 

$(overline(B) and overline(C) and E) or (C and D and overline(E)) or (overline(B) and D and overline(E)) or (overline(A) and overline(B) and C and overline(E)) or (A and overline(B) and overline(D) and E) or (B and C and overline(D) and E)$


#align(center)[
  #box(
    stroke: 4pt + black,
    inset: 2pt,            // отступ между рамкой и картинкой
  )[
    #image("pictures/maxtermChill.jpg", width: 50%)
  ]
]

#text(fill: red)[Красная область] даёт: $overline(B) or C$ 

#text(fill: orange)[Оранжевая область] даёт: $C or D or E$

#text(fill: yellow)[Желтая область] даёт: $overline(B) or D or E$

#text(fill: green)[Зеленая область] даёт: $overline(A) or D or E$

#text(fill: rgb("#026fa6"))[Синяя область] даёт: $A or B or overline(C) or overline(E)$

#text(fill: rgb("#00e1ff"))[Голубая область] даёт: $overline(C) or overline(D) or overline(E)$

*Итоговая минимальная КНФ с учетом _don't care conditions_ * 

$(overline(B) or C) and (C or D or E) and (overline(B) or D or E) and (overline(A) or D or E) and (A or B or overline(C) or overline(E)) and (overline(C) or overline(D) or overline(E))$


#block(sticky: true)[
  #set text(size: 13pt)
  *d) Анализируем результат *
]
#set text(size: 12pt)


*_1. На сколько литералов меньше использует ваша минимальная ДНФ по сравнению с СДНФ?_*

Совершенная дизъюнктивная нормальная форма содержит в своей записи $5 * 14 = 70$ литералов (в каждом минтерме 5 литералов и всего их 14)
Минимальная же ДНФ содержит в своей записи 26 литералов
Тогда разница между ними составляет 44 литерала 

*_2. Что для вашей функции более компактно: ДНФ или КНФ? Почему?_*

Если рассматривать ДНФ и КНФ в совершенном виде, то СДНФ содержит в себе 70 литералов (5 в каждом минтерме, а минтермов 14 шук), а СКНФ содержит 90 литералов (5 в каждом макстерме, а макстермов 18 штук)

Тогда очевидно, что выгонее сипользовать СДНФ, так как она содержит меньшее количество литералов, а в этом и состоит цель минимизации

Если же рассматривать КНФ и ДНФ как минимальные, то мин КНФ в своей записи использует 23 литерала, а мин ДНФ 26 литерала. Тогда в этом случае выгоднее использовать запись в виде мин КНФ.


= 2. Анализ булевых функций


#block(sticky: true)[
  #set text(size: 13pt)
  *a) разложение булевых функций *
]
#set text(size: 12pt)


$f_4 = A overline(B) D + overline(A) thin overline(C) D + overline(B) C overline(D) + A overline(C) D$

*_A = 1_*
#h(1em) $overline(B) D or overline(B) C overline(D) or overline(C) D$

#h(1em) *_B = 1_*
#h(1em) $overline(C) D$

#h(2em) *_C = 1_*
#h(2em) 0

#h(2em) *_C = 0_*
#h(2em) $D$

#h(3em) *_D = 1_*: 1101

#h(1em) *_B = 0_*:
#h(1em) $D or C overline(D) or overline(C) D$

#h(2em) *_C = 1_*:
#h(2em) $D or overline(D)$

#h(3em) *_D = 1_*: 1011
#h(3em) *_D = 0_*: 1010

#h(2em) *_C = 0_*:
#h(2em) $D or D$

#h(3em) *_D = 1_*: 1001

*_A = 0_*
#h(1em) $overline(C) D or overline(B) C overline(D)$

#h(1em) *_B = 1_*
#h(1em) $overline(C) D$

#h(2em) *_C = 1_*
#h(2em) 0

#h(2em) *_C = 0_*
#h(2em) $D$

#h(3em) *_D = 1_*: 0101

#h(1em) *_B = 0_*:
#h(1em) $overline(C) D or C overline(D)$

#h(2em) *_C = 1_*:
#h(2em) $overline(D)$

#h(3em) *_D = 0_*: 0010

#h(2em) *_C = 0_*:
#h(2em) $D$

#h(3em) *_D = 1_*: 0001

*_Получившаяся СДНФ_:* $1101 and 1011 and 1010 and 1001 and 0101 and 0010 and 0001$

$( A B overline(C) D) or( A overline(B) C D) or( A overline(B) C overline(D)) or( A overline(B) overline(C) D) or( overline(A) B overline(C) D) or( overline(A) overline(B) C overline(D)) or( overline(A) overline(B) overline(C) D)$

Зная наборы СДНФ мы можем сделать, что остальные наборы дают 0. Значит на их основе мы получим СКНФ:

Наши наборы: 0000, 0011, 0100, 0110, 0111, 1000, 1100, 1110, 1111

*_Тогда СКНФ:_*

$( A or B or C or D) and( A or B or overline(C) or overline(D)) and( A or overline(B) or C or D) and( A or overline(B) or overline(C) or D) and( A or overline(B) or overline(C) or overline(D)) and( overline(A) or B or C or D) and( overline(A) or overline(B) or C or D) and( overline(A) or overline(B) or overline(C) or D) and( overline(A) or overline(B) or overline(C) or overline(D))$


#block(sticky: true)[
  #set text(size: 13pt)
  *b) k-Maps *
]
#set text(size: 12pt)

*_1-я функция $f_1 = 1011100110110101$_*

#table(
  columns: 5,
  stroke: none,
  [*|*], [*00*], [*01*], [*11*], [*10*],
  [*00*], [1], [0], [1], [1],
  [*01*], [1], [0], [1], [0],
  [*11*], [0], [1], [1], [0],
  [*10*], [1], [0], [1], [1],
)

*_2-я функция $f_2 = sum m(1, 4, 5, 6, 8, 12, 13)$_*

#table(
  columns: 5,
  stroke: none,
  [*|*], [*00*], [*01*], [*11*], [*10*],
  [*00*], [0], [1], [0], [0],
  [*01*], [1], [1], [0], [1],
  [*11*], [1], [1], [0], [0],
  [*10*], [1], [0], [0], [0],
)

*_3-я функция $f_3 = bfunc(4, 51011) xor bfunc(4, 40389)$_*

$51011 xor 40389 = 23174 = 0101101010000110$

#table(
  columns: 5,
  stroke: none,
  [*|*], [*00*], [*01*], [*11*], [*10*],
  [*00*], [0], [1], [1], [0],
  [*01*], [1], [0], [0], [1],
  [*11*], [0], [1], [0], [1],
  [*10*], [1], [0], [0], [0],
)

*_4-я функция $f_4 = A overline(B) D + overline(A) thin overline(C) D + overline(B) C overline(D) + A overline(C) D$_*

#table(
  columns: 5,
  stroke: none,
  [*|*], [*00*], [*01*], [*11*], [*10*],
  [*00*], [0], [1], [0], [1],
  [*01*], [0], [1], [0], [0],
  [*11*], [0], [1], [0], [0],
  [*10*], [0], [1], [1], [1],
)

#block(sticky: true)[
  #set text(size: 13pt)
  *c) Простые импликанты *
]
#set text(size: 12pt)


*_1. Все импликанты функции 4_*

$overline(A) thin overline(B) thin overline(C) D, 
overline(A) B overline(C) D, 
A B overline(C) D, 
A overline(B) thin overline(C) D, 
A overline(B) C D, 
A overline(B) C overline(D), 
overline(A) thin overline(B) C overline(D)$

$overline(B) thin overline(C) D,
overline(A) thin overline(C) D, 
B overline(C) D, 
A overline(C) D, 
A overline(B) D, 
A overline(B) C, 
overline(B) C overline(D)$

$overline(C) D$
  
*_2. Все простые ипликанты, полученные с помощью карты Карно_*

#align(center)[
  #image("pictures/k_Map_2.jpg", width: 75%)
]

$D overline(C), overline(B) C overline(D), A overline(B) D, A overline(B) C$


*_3. Все простые импликанты, которые найдены с помощью метода Квайна-МакКласки_*

#align(center)[
  #image("pictures/Quine_MacClasce.png", width: 75%)
]

$overline(C) D, overline(B) C overline(D), A overline(B) D, A overline(B) C$

*_4. Ядерными являются импликанты_*

 $overline(C) D, overline(B) C overline(D)$


#block(sticky: true)[
  #set text(size: 13pt)
  *d) Минимальные ДНФ и КНФ *
]
#set text(size: 12pt)


*_1. Метод Петрика для нахождения минДНФ_*

Составим таблицу с необходимыми для покрытия минтермов и полученных с помощью метода Квайна-МакКласки простых импликант.

Мы уже знем, что у нас $overline(C) D, overline(B) C overline(D)$ - Ядерные импликанты (EPI)

Тогда выделим их фиолетовым цветом, а зеленым все те минтермы, что они должны покрывать. Непокрытые минтермы выпишем в новую таблицу

#align(center)[
  #image("pictures/Table_Petrick.png", width: 30%)
]

Получим так, что обозначим импликанты по очереди ($f_1, f_2$)

И с их помошью распишем уравнение Петрика для непокрытых минтермов.

#align(center)[
  #image("pictures/NewPetrick.png", width: 20%)
]


В итоге мы получим уравнение $f_1 + f_2 = 1$

Из них можно одинаково выбрать минимальную ДНФ, так как длинна не отличается. Значит мы получим 2 варианта минДНФ:

$overline(C) D or overline(B) C overline(D) or A overline(B) D$

$overline(C) D or overline(B) C overline(D) or A overline(B) C$

*_2. Алгебраический метод для нахождения минКНФ_*

Инвертируем в k-Map исходную функцию

#table(
  columns: 5,
  stroke: none,
  [*|*], [*00*], [*01*], [*11*], [*10*],
  [*00*], [1], [0], [1], [0],
  [*01*], [1], [0], [1], [1],
  [*11*], [1], [0], [1], [1],
  [*10*], [1], [0], [0], [0],
)

С помошью k-Map получаем минДНФ

*минДНФ* = $overline(C) thin overline(D) or B С or overline(A) C D$

И инвертируем полученную минДНФ для нахождения минКНФ

*минКНФ = $overline("минДНФ")$* = $(C or D) and (overline(B) or overline(C)) and (A or overline(C) or overline(D))$


#block(sticky: true)[
  #set text(size: 13pt)
  *e) АНФ *
]
#set text(size: 12pt)

*_1. АНФ для функции 1 (метод Паскаля)_*

#table(
  columns: 16,
  stroke: none,
  [1], [0], [1], [1], [1], [0], [0], [1], [1], [0], [1], [1], [0], [1], [0], [1], 
  [1], [1], [1], [0], [1], [1], [0], [1], [1], [1], [1], [0], [0], [1], [0], [1], 
  [1], [1], [0], [1], [1], [1], [1], [0], [1], [1], [0], [1], [0], [1], [0], [0], 
  [1], [1], [0], [1], [0], [0], [1], [1], [1], [1], [0], [1], [1], [0], [0], [1], 
  [1], [1], [0], [1], [0], [0], [1], [1], [0], [0], [0], [0], [1], [0], [1], [0], 
)

1101001100001010 - результат

$1 xor D xor C D xor B C xor A B xor B C D xor A B C$ - полином Жегалкина

*_2. АНФ для функции 2 (метод треугольника)_*

#align(center)[
  #image("pictures/Triangle_Ghe.png", width: 100%)
]

0101110010101001 - результат

$D xor C D xor B xor B D xor A xor A C xor A B xor A B C D$ - полином Жегалкина

*_3. АНФ для функции 4 (метод k-Map)_* 

#table(
  columns: 5,
  stroke: none,
  [*|*], [*00*], [*01*], [*11*], [*10*],
  [*00*], [0], [1], [0], [1],
  [*01*], [0], [1], [0], [0],
  [*11*], [0], [1], [0], [0],
  [*10*], [0], [1], [1], [1],
)

Объеденим по блокам так, чтобы не было пересеченй: $overline(C) D or A overline(B) C D or overline(B) C overline(D)$

Заменим сумму на XOR, отрицание на $1 xor x$:

$(1 xor C) D xor A (1 xor B) C D xor (1 xor B) C (1 xor D) = D xor C D xor A C D xor A B C D xor C xor C D xor C B xor C B D = C xor D xor C B xor A C D xor C B D xor A B C D$

$C xor D xor C B xor A C D xor C B D xor A B C D$ - полином Жегалкина


#block(sticky: true)[
  #set text(size: 13pt)
  *f) Полином Жегалкина *
]
#set text(size: 12pt)

*_1. Степени полиномов функций_*

Для 1) - степень полинома равна *3*

Для 2) - степень полинома равна *4*

Для 3) - степень полинома равна *4*

*_2. Максимальная степень функции_*

Функция 2 и 4 из 3х имеют наивысшую степесь среди представленных и это является максимальной степенью для этого количества переменных

*_3. Докозательство неравенства_*

_Доказательство:_

Если мы берем $xor$ функций $f$ и $g$, то по итогу получаем новую функцию, назовем её $h$. Тогда если рассматривать мономы отдельных функции, то при их совпадении их $xor$ будет равен 0, а в случае неравенства они просто запишутся в новую функцию $h$. 

Например:

$A B xor A B = 0$

$A xor B = A xor B$

Тем самым наивысшей степенью будет то, откуда придет наибольший моном, то есть $max(deg(f), deg(g))$, но это то, что нам и нужно доказать.

_Пример строгого неравества:_

$f = A B C xor A B$

$g = A B C xor B C$

$h = A B xor B C$
