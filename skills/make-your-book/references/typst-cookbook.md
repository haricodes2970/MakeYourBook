# Typst Book Cookbook

Production-ready Typst patterns (compatible with Typst 0.12+) for structuring,
styling, and compiling books.

---

## 1. Why Typst Is Preferred for Books

- **Publication-grade typography**: Native OpenType kerning, ligatures, optical
  sizing, micro-typography, and HarfBuzz shaping for Devanagari, CJK, and Arabic.
- **Instant compilation**: Compiles a 200-page book in milliseconds, enabling
  rapid visual iteration (`typst watch main.typ`).
- **Clean, programmable syntax**: Themes, callouts, shloka blocks, and habit
  grids are simple reusable functions instead of brittle LaTeX macro chains.
- **Zero giant toolchain**: Single static binary (`typst`), no 4 GB TeX Live
  install required.

---

## 2. Recommended Multi-Chapter Project Structure

```text
my-book/
├── main.typ              # Entry point: imports theme, front/body/back matter
├── theme.typ             # Master design system (colors, fonts, headers, helpers)
├── frontmatter/
│   ├── title-page.typ
│   ├── copyright.typ
│   └── preface.typ
├── chapters/
│   ├── 01-chapter.typ
│   ├── 02-chapter.typ
│   └── 03-chapter.typ
├── backmatter/
│   └── glossary.typ
├── assets/
│   ├── images/
│   └── fonts/            # Optional local .ttf/.otf fonts (--font-path assets/fonts)
└── output/
    └── book.pdf
```

`main.typ` pattern:

```typst
#import "theme.typ": book-setup, divider, callout

#show: book-setup.with(
  title: "The Quiet Craft",
  author: "A. Reader",
  paper: "a5",
  print-mode: true,
)

#include "frontmatter/title-page.typ"
#include "frontmatter/copyright.typ"

#counter(page).update(1)
#set page(numbering: "i")
#outline(title: "Contents", indent: 1.2em)
#include "frontmatter/preface.typ"

#pagebreak(weak: true)
#counter(page).update(1)
#set page(numbering: "1")
#include "chapters/01-chapter.typ"
#include "chapters/02-chapter.typ"
```

---

## 3. Defining a Reusable Custom Theme (`theme.typ`)

```typst
#let palette = (
  ink: rgb("#1C1B18"),
  muted: rgb("#6B665E"),
  accent: rgb("#8B2E1A"),
  rule: rgb("#D5CCBE"),
  tint: rgb("#FAF6EE"),
)

#let book-setup(
  title: "",
  author: "",
  paper: "a5",
  print-mode: true,
  body,
) = {
  let margins = if print-mode {
    (inside: 2.2cm, outside: 1.6cm, top: 2.0cm, bottom: 2.2cm)
  } else {
    (x: 1.8cm, y: 2.0cm)
  }

  set document(title: title, author: author)
  set page(
    paper: paper,
    margin: margins,
    fill: if print-mode { none } else { palette.tint },
  )
  set text(
    font: ("Source Serif 4", "Noto Serif Devanagari"),
    size: 11pt,
    fill: palette.ink,
    lang: "en",
  )
  set par(justify: true, leading: 0.75em, spacing: 0.65em)

  body
}
```

---

## 4. Alternating Running Headers & Page Numbers

Suppresses running headers on chapter opening pages and alternates Author
(even/verso) and Book Title (odd/recto):

```typst
#set page(
  header: context {
    let page-num = counter(page).get().first()
    // Suppress header on pages where a level-1 heading starts
    let h1s = query(heading.where(level: 1))
    let is-chapter-start = h1s.any(h => h.location().page() == here().page())
    if not is-chapter-start and page-num > 1 {
      set text(size: 8.5pt, fill: luma(110), tracking: 0.06em)
      if calc.even(page-num) {
        [#smallcaps("Author Name") #h(1fr)]
      } else {
        [#h(1fr) #smallcaps("Book Title")]
      }
      v(-0.4em)
      line(length: 100%, stroke: 0.35pt + luma(210))
    }
  },
  footer: context {
    let page-num = counter(page).get().first()
    set align(center)
    set text(size: 9pt, fill: luma(90))
    [#page-num]
  },
)
```

---

## 5. Chapter Opening Page Style & Decorative Rule

```typst
#let ornament-rule(width: 35%, color: rgb("#B8860B")) = align(center)[
  #v(0.5em)
  #grid(
    columns: (1fr, auto, 1fr),
    align: horizon,
    column-gutter: 6pt,
    line(length: width, stroke: 0.5pt + color),
    text(fill: color, size: 9pt)[◆],
    line(length: width, stroke: 0.5pt + color),
  )
  #v(0.5em)
]

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(2.4cm)
  align(center)[
    #if it.numbering != none {
      text(size: 9pt, tracking: 0.16em, fill: luma(120))[
        CHAPTER #counter(heading).display("1")
      ]
      v(0.4em)
    }
    #text(size: 19pt, weight: "bold", tracking: 0.02em, it.body)
    #v(0.3em)
    #ornament-rule(width: 28%)
  ]
  v(1.0cm)
}
```

---

## 6. Side-by-Side Sanskrit Shloka + Translation Layout

Ideal for Bhagavad Gita, Upanishads, Stotras, or bilingual study editions:

```typst
#let shloka-pair(number, devanagari, translit, translation, note: none) = {
  block(breakable: false, inset: (y: 0.6em))[
    #text(size: 8.5pt, weight: "bold", fill: rgb("#8B2E1A"), tracking: 0.08em)[
      VERSE #number
    ]
    #v(0.35em)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 14pt,
      [
        #set par(justify: false, leading: 0.9em)
        #text(font: "Noto Serif Devanagari", size: 12.5pt, lang: "sa")[#devanagari]
        #v(0.4em)
        #text(size: 9.5pt, style: "italic", fill: luma(90))[#translit]
      ],
      [
        #set par(justify: true, leading: 0.72em)
        #text(size: 10.5pt)[#translation]
      ],
    )
    #if note != none {
      v(0.45em)
      block(
        width: 100%,
        fill: rgb("#F6F0E4"),
        inset: 8pt,
        radius: 2pt,
        stroke: (left: 2pt + rgb("#B8860B")),
      )[
        #text(size: 9.5pt, fill: rgb("#3B332A"))[*Commentary:* #note]
      ]
    }
    #v(0.5em)
    #line(length: 100%, stroke: 0.4pt + rgb("#DFD5C3"))
  ]
}
```

---

## 7. Simple Double-Bordered Page (Spiritual / Poetry / Keepsake)

Uses `page(background: ...)` so the frame never interferes with body flow:

```typst
#set page(
  paper: "a5",
  margin: (x: 2.0cm, y: 2.2cm),
  background: place(center + horizon)[
    #rect(
      width: 100% - 1.8cm,
      height: 100% - 2.0cm,
      stroke: 0.9pt + rgb("#B8860B"),
      inset: 3pt,
    )[
      #rect(
        width: 100%,
        height: 100%,
        stroke: 0.35pt + rgb("#8B2E1A"),
      )
    ]
  ],
)
```

---

## 8. Clean Novel Chapter & Scene Break

```typst
#set par(justify: true, first-line-indent: 1.2em, leading: 0.74em, spacing: 0.65em)

#let scene-break() = {
  v(1.0em)
  align(center)[#text(tracking: 0.4em, fill: luma(100))[* \* \*]]
  v(1.0em)
}

// First paragraph after heading: no indent
#show heading: it => {
  it
  par(text(size: 0pt, ""))
}
```

---

## 9. Habit Tracker / Journal Page Layout

```typst
#let habit-grid(month: "January", habits: ()) = {
  let days = range(1, 32)
  text(size: 14pt, weight: "bold")[#month -- Habit Tracker]
  v(0.6em)
  table(
    columns: (3.6cm,) + (1fr,) * 31,
    inset: 2.2pt,
    stroke: 0.4pt + luma(190),
    align: center + horizon,
    [*Habit*], ..days.map(d => text(size: 6.5pt)[#d]),
    ..habits.map(h => (
      align(left)[#text(size: 8.5pt)[#h]],
      ..days.map(_ => []),
    )).flatten()
  )
}

#let journal-lines(count: 10, spacing: 8mm) = {
  for _ in range(count) {
    v(spacing)
    line(length: 100%, stroke: 0.4pt + luma(200))
  }
}
```

---

## 10. Image Insertion with Styled Captions

```typst
#show figure.caption: it => {
  set text(size: 9pt, fill: luma(95), style: "italic")
  v(0.3em)
  it
}

#figure(
  image("assets/images/temple-sketch.png", width: 82%),
  caption: [Figure 1: Traditional palm-leaf manuscript proportions.],
  placement: top,
) <fig-proportions>
```

---

## 11. Compilation & Font Commands

```bash
# Standard compile
typst compile main.typ output/book.pdf

# Live watch during design iteration
typst watch main.typ output/book.pdf

# Compile using bundled local fonts in assets/fonts/
typst compile --font-path assets/fonts main.typ output/book.pdf

# Check which fonts Typst detects on your system
typst fonts | grep -iE "source serif|noto|garamond|inter"
```
