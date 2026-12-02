// MakeYourBook -- Reusable Master Theme Module (Typst 0.12+)

#let palettes = (
  minimal: (
    paper: rgb("#FFFFFF"),
    ink: rgb("#18181B"),
    muted: rgb("#71717A"),
    accent: rgb("#27272A"),
    rule: rgb("#E4E4E7"),
    tint: rgb("#F4F4F5"),
  ),
  traditional: (
    paper: rgb("#FCFBF7"),
    ink: rgb("#1C1917"),
    muted: rgb("#6B665E"),
    accent: rgb("#57534E"),
    rule: rgb("#D6D3D1"),
    tint: rgb("#F5F3EE"),
  ),
  spiritual: (
    paper: rgb("#FAF6EE"),
    ink: rgb("#1E1A16"),
    muted: rgb("#6E5D4F"),
    accent: rgb("#8B2E1A"),
    rule: rgb("#C5A25D"),
    tint: rgb("#F3EBD8"),
  ),
  dark-academia: (
    paper: rgb("#F4EFE6"),
    ink: rgb("#231F1A"),
    muted: rgb("#5E554B"),
    accent: rgb("#6B2D2C"),
    rule: rgb("#C4B69F"),
    tint: rgb("#EAE2D3"),
  ),
  academic: (
    paper: rgb("#FFFFFF"),
    ink: rgb("#111827"),
    muted: rgb("#4B5563"),
    accent: rgb("#1E3A8A"),
    rule: rgb("#D1D5DB"),
    tint: rgb("#F3F4F6"),
  ),
)

#let ornament-rule(width: 32%, color: rgb("#B8860B"), symbol: "◆") = align(center)[
  #v(0.45em)
  #grid(
    columns: (1fr, auto, 1fr),
    align: horizon,
    column-gutter: 6pt,
    line(length: width, stroke: 0.5pt + color),
    text(fill: color, size: 8.5pt)[#symbol],
    line(length: width, stroke: 0.5pt + color),
  )
  #v(0.45em)
]

#let scene-break(color: luma(110)) = {
  v(1.0em)
  align(center)[#text(tracking: 0.45em, fill: color)[* \* \*]]
  v(1.0em)
}

#let callout(title, body, accent: rgb("#1E3A8A"), bg: rgb("#F3F4F6")) = {
  block(
    width: 100%,
    fill: bg,
    inset: (x: 11pt, y: 9pt),
    radius: (right: 3pt),
    stroke: (left: 2.5pt + accent),
    breakable: false,
  )[
    #text(weight: "bold", size: 9.5pt, fill: accent)[#title]
    #v(0.35em)
    #body
  ]
}

#let book-setup(
  title: "Untitled Book",
  author: "Author Name",
  paper: "a5",
  style: "traditional",
  print-mode: true,
  font: ("Source Serif 4", "Noto Serif Devanagari"),
  font-size: 11pt,
  bordered: false,
  body,
) = {
  let p = palettes.at(style, default: palettes.traditional)
  let margins = if print-mode {
    (inside: 2.2cm, outside: 1.6cm, top: 2.0cm, bottom: 2.2cm)
  } else {
    (x: 1.8cm, y: 2.0cm)
  }

  let border-bg = if bordered {
    place(center + horizon)[
      #rect(
        width: 100% - 1.6cm,
        height: 100% - 1.8cm,
        stroke: 0.9pt + p.rule,
        inset: 3pt,
      )[
        #rect(width: 100%, height: 100%, stroke: 0.35pt + p.accent)
      ]
    ]
  } else {
    none
  }

  set document(title: title, author: author)
  set page(
    paper: paper,
    margin: margins,
    fill: if print-mode { none } else { p.paper },
    background: border-bg,
    header: context {
      let page-num = counter(page).get().first()
      let h1s = query(heading.where(level: 1))
      let is-ch-start = h1s.any(h => h.location().page() == here().page())
      if not is-ch-start and page-num > 1 {
        set text(size: 8.5pt, fill: p.muted, tracking: 0.06em)
        if calc.even(page-num) {
          [#smallcaps(author) #h(1fr)]
        } else {
          [#h(1fr) #smallcaps(title)]
        }
        v(-0.4em)
        line(length: 100%, stroke: 0.35pt + p.rule)
      }
    },
    footer: context {
      let page-num = counter(page).get().first()
      if page-num > 1 {
        align(center)[#text(size: 9pt, fill: p.muted)[#page-num]]
      }
    },
  )

  set text(font: font, size: font-size, fill: p.ink, lang: "en")
  set par(justify: true, leading: 0.75em, spacing: 0.65em)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(2.2cm)
    align(center)[
      #if it.numbering != none {
        text(size: 8.5pt, tracking: 0.16em, fill: p.muted)[
          CHAPTER #counter(heading).display("1")
        ]
        v(0.35em)
      }
      #text(size: 18pt, weight: "bold", fill: p.ink, it.body)
      #ornament-rule(width: 26%, color: p.rule)
    ]
    v(0.9cm)
  }

  body
}
