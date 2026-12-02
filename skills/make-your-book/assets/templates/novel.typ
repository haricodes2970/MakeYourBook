// MakeYourBook -- Literary Novel Starter (A5 / Trade Paperback)
#import "theme.typ": book-setup, scene-break

#show: book-setup.with(
  title: "The Lantern Keeper",
  author: "Elena Vance",
  paper: "a5",
  style: "traditional",
  print-mode: true,
  font: ("EB Garamond", "Source Serif 4"),
  font-size: 11pt,
)

// Title Page (no header/footer)
#page(header: none, footer: none)[
  #v(1fr)
  #align(center)[
    #text(size: 26pt, weight: "bold", tracking: 0.04em)[The Lantern Keeper]
    #v(0.8em)
    #text(size: 11pt, style: "italic", fill: luma(90))[A Novel]
    #v(3cm)
    #text(size: 12pt, tracking: 0.12em)[#smallcaps("Elena Vance")]
  ]
  #v(1.2fr)
]

// Body Matter
#counter(page).update(1)
#set heading(numbering: "1")
#set par(first-line-indent: 1.2em, spacing: 0.65em)

= The Salt Road

Rain arrived before dusk, turning the cobbles along the harbor into ribbons of
amber glass. Mira stood beneath the awning of the chandler's shop, watching the
ferry lights vanish one by one into the mist.

She had carried the brass key in her coat pocket for three winters. Tonight,
the lighthouse bell rang twice -- a signal no one in the cove had heard since
her grandfather locked the tower stairs.

#scene-break()

Inside the boathouse, the air smelled of cedar shavings and damp rope. A single
oil lamp burned on the workbench beside an unsealed letter addressed in neat,
slanted ink.
