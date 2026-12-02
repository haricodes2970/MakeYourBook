// MakeYourBook -- Minimal Habit Tracker & Daily Journal Starter (A5)

#set page(
  paper: "a5",
  margin: (inside: 1.8cm, outside: 1.4cm, top: 1.6cm, bottom: 1.6cm),
  footer: context align(center)[#text(size: 8.5pt, fill: luma(130))[#counter(page).display()]],
)

#set text(font: ("Inter", "Plus Jakarta Sans", "DejaVu Sans"), size: 9.5pt, fill: rgb("#1F2933"))

#let habit-grid(month: "January", habits: ()) = {
  let days = range(1, 32)
  grid(
    columns: (1fr, auto),
    align: bottom,
    text(size: 15pt, weight: "bold")[#month],
    text(size: 8pt, tracking: 0.1em, fill: luma(110))[MONTHLY HABIT LOG],
  )
  v(0.5em)
  table(
    columns: (3.2cm,) + (1fr,) * 31,
    inset: 1.8pt,
    stroke: 0.4pt + luma(195),
    align: center + horizon,
    [*Habit*], ..days.map(d => text(size: 5.5pt, fill: luma(90))[#d]),
    ..habits.map(h => (
      align(left)[#text(size: 7.5pt)[#h]],
      ..days.map(_ => []),
    )).flatten()
  )
}

#let ruled-lines(count: 8, spacing: 8mm) = {
  for _ in range(count) {
    v(spacing)
    line(length: 100%, stroke: 0.4pt + luma(205))
  }
}

#habit-grid(
  month: "Month 01",
  habits: ("Morning Walk", "Deep Work 90m", "Read 20 Pages", "No Late Screens", "Journal"),
)

#v(1.2em)
#text(size: 8.5pt, weight: "semibold", tracking: 0.08em, fill: luma(90))[MONTHLY NOTES]
#ruled-lines(count: 10, spacing: 8mm)

#pagebreak()

// Daily Reflection Page
#grid(
  columns: (1fr, auto),
  align: bottom,
  text(size: 13pt, weight: "bold")[Daily Focus],
  text(size: 9pt, fill: luma(110))[Date: \_\_\_ / \_\_\_ / \_\_\_\_],
)
#v(0.4em)
#line(length: 100%, stroke: 0.6pt + rgb("#1F2933"))
#v(0.8em)

#text(size: 8pt, weight: "semibold", tracking: 0.1em, fill: luma(100))[TOP 3 PRIORITIES]
#v(0.4em)
#for i in range(1, 4) [
  #box(width: 9pt, height: 9pt, stroke: 0.6pt + luma(110), radius: 1.5pt)
  #h(6pt)
  #line(length: 88%, stroke: 0.4pt + luma(200))
  #v(5.5mm)
]

#v(0.6em)
#text(size: 8pt, weight: "semibold", tracking: 0.1em, fill: luma(100))[EVENING REFLECTION]
#ruled-lines(count: 9, spacing: 8mm)
