// MakeYourBook -- Spiritual / Shloka Book Starter (Devanagari + IAST + English)
#import "theme.typ": book-setup, ornament-rule

#show: book-setup.with(
  title: "Selected Upanishadic Verses",
  author: "Traditional",
  paper: "a5",
  style: "spiritual",
  print-mode: false,
  font: ("Source Serif 4", "Noto Serif Devanagari"),
  font-size: 10.5pt,
  bordered: true,
)

#let shloka-pair(number, devanagari, translit, translation, note: none) = {
  block(breakable: false, inset: (y: 0.55em))[
    #text(size: 8.5pt, weight: "bold", fill: rgb("#8B2E1A"), tracking: 0.1em)[
      SHLOKA #number
    ]
    #v(0.35em)
    #grid(
      columns: (1.05fr, 0.95fr),
      column-gutter: 12pt,
      [
        #set par(justify: false, leading: 0.92em)
        #text(font: "Noto Serif Devanagari", size: 12.5pt, lang: "sa")[#devanagari]
        #v(0.4em)
        #text(size: 9pt, style: "italic", fill: rgb("#6E5D4F"))[#translit]
      ],
      [
        #set par(justify: true, leading: 0.72em)
        #text(size: 10pt)[#translation]
      ],
    )
    #if note != none {
      v(0.45em)
      block(
        width: 100%,
        fill: rgb("#F3EBD8"),
        inset: 7pt,
        radius: 2pt,
        stroke: (left: 2pt + rgb("#C5A25D")),
      )[
        #text(size: 9pt, fill: rgb("#3B332A"))[*Reflection:* #note]
      ]
    }
    #v(0.45em)
    #line(length: 100%, stroke: 0.4pt + rgb("#DFD5C3"))
  ]
}

// Title Page
#page(header: none, footer: none)[
  #v(1fr)
  #align(center)[
    #text(font: "Noto Serif Devanagari", size: 20pt, fill: rgb("#8B2E1A"))[
      असतो मा सद्गमय
    ]
    #v(0.7em)
    #text(size: 22pt, weight: "bold")[Selected Upanishadic Verses]
    #ornament-rule(width: 35%, color: rgb("#C5A25D"))
    #text(size: 10pt, style: "italic", fill: rgb("#6E5D4F"))[
      Sanskrit Text, Transliteration & Contemplative Notes
    ]
  ]
  #v(1.2fr)
]

#counter(page).update(1)

= Invocation

#shloka-pair(
  "1",
  [असतो मा सद्गमय ।\ तमसो मा ज्योतिर्गमय ।\ मृत्योर्मामृतं गमय ॥],
  [asato mā sadgamaya\ tamaso mā jyotirgamaya\ mṛtyormāmṛtaṃ gamaya],
  [Lead me from the unreal to the Real. Lead me from darkness to Light. Lead me from mortality to Immortality.],
  note: [Recited quietly at the start of study to orient attention toward clarity and steadiness.],
)
