// MakeYourBook -- Non-Fiction / Workbook / Technical Reference Starter (A4)
#import "theme.typ": book-setup, callout

#show: book-setup.with(
  title: "Practical Systems Handbook",
  author: "Author Name",
  paper: "a4",
  style: "academic",
  print-mode: true,
  font: ("Source Serif 4", "Inter"),
  font-size: 10.5pt,
)

#set heading(numbering: "1.1")

#let exercise-box(prompt, lines: 4) = {
  block(
    width: 100%,
    inset: 11pt,
    radius: 3pt,
    stroke: 0.6pt + rgb("#D1D5DB"),
    breakable: false,
  )[
    #text(size: 8.5pt, weight: "bold", tracking: 0.08em, fill: rgb("#1E3A8A"))[EXERCISE]
    #v(0.3em)
    #text(size: 10pt)[#prompt]
    #for _ in range(lines) {
      v(8mm)
      line(length: 100%, stroke: 0.4pt + luma(200))
    }
  ]
}

= Foundations of Clear Architecture

Good technical books respect the reader's time. Every chapter opens with a
clear mental model, backs it with concrete examples, and ends with a hands-on
exercise.

== Core Principle

#callout(
  "Key Idea",
  [Separate layout configuration (`theme.typ`) from chapter prose (`chapters/*.typ`) so changing trim size or typography takes seconds across a 300-page book.],
)

#v(0.8em)

```bash
typst compile main.typ output/book.pdf
```

#v(0.8em)

#exercise-box(
  [Write down the target reader, trim size, and three most important sections of your book:],
  lines: 4,
)
