---
name: make-your-book
description: >
  Universal book design and PDF generation skill for creating production-ready
  books of any genre (novels, spiritual/shloka books, habit trackers, journals,
  non-fiction, manga/comics, poetry, workbooks, technical manuals, children's
  books, and art/photo books). Use whenever the user asks to design, format,
  typeset, lay out, or generate a book, ebook, printable journal, planner,
  workbook, or multi-chapter PDF, or asks for Typst book templates, book
  typography, cover dimensions, or print-ready layouts.
---

# MakeYourBook

Universal book-creation skill that pairs editorial typography and genre-aware
page architecture with production-ready Typst code to produce print-grade and
digital-ready PDFs.

## When to Use This Skill

- Creating a new book, ebook, journal, planner, workbook, or zine from scratch.
- Turning drafts, notes, transcripts, or chapters into a typeset PDF book.
- Designing a book's visual system (trim size, margins, typography, color
  palette, chapter openers, running headers, cover layout).
- Typesetting multilingual or specialized books (Sanskrit/Devanagari shlokas
  with side-by-side translations, Japanese/CJK vertical or horizontal layouts,
  Arabic/RTL, manga panels, habit grids, technical reference manuals).
- Generating or debugging reusable Typst book templates and multi-chapter
  project structures.

## Core Design Philosophy

1. **Readability over decoration**: Every ornament, rule, border, or color must
   serve hierarchy, pacing, or emotional tone. Never crowd margins or clutter
   body pages.
2. **Opinionated defaults, full override**: Always lead with a cohesive,
   genre-appropriate recommendation and explain *why* each choice fits the
   reader. Make every parameter (trim size, fonts, palette, density, ornaments)
   easy to override.
3. **Avoid generic AI aesthetics**: Reject default system fonts, rainbow
   gradients, heavy drop shadows, cramped margins, and inconsistent spacing.
   Favor classic typographic proportion (generous inner/outer margins, 60 to 75
   characters per line, deliberate vertical rhythm).
4. **Typst first for PDF generation**: Use **Typst** as the default typesetting
   engine because it delivers publication-grade typography, native OpenType and
   complex-script shaping (Devanagari, CJK, Arabic), clean modular syntax, and
   near-instant compilation.

## Mandatory 8-Step Workflow

Follow these steps in order. Do not skip directly to dumping raw PDF code
before aligning on the Design System unless the user explicitly hands you a
locked specification.

### Step 1: Understand the Book

Identify five essentials from the user's prompt:

- **Genre & format**: Novel, shloka/mantra book, habit tracker, workbook,
  technical guide, poetry, manga/comic, children's book, or photo/art book.
- **Audience & reading context**: Print paperback/hardcover, home-printed A4/US
  Letter, tablet/e-reader, or phone PDF.
- **Language & scripts**: Single-script or multilingual (e.g. Devanagari +
  IAST + English, Japanese + furigana, Arabic + English).
- **Length & density**: Approximate page count, chapter count, or tracking
  duration (e.g. 90-day journal).
- **Aesthetic mood**: Minimal, Traditional, Modern, Spiritual, Dark Academia,
  Clean Academic, or Playful/Illustrated.

### Step 2: Ask Smart Clarifying Questions

If key parameters are missing, ask 3 to 5 crisp, concrete questions with
recommended defaults so the user can simply reply "use your defaults":

- Print vs. digital target (and preferred trim size if print, e.g. A5, 6x9 in,
  or KDP 5.5x8.5 in).
- Primary aesthetic direction and color mode (B&W interior vs. 2-color accent
  vs. full color).
- Whether they already have manuscript text/images or want you to help write
  content chapter by chapter.
- Any mandatory structural elements (dedication, TOC, glossary, index,
  side-by-side translation, write-in lines, habit grids).

### Step 3: Propose a Complete Design System

Before writing book content, present a compact **Book Design System** covering:

- **Trim size & margins** (including inner binding gutter for print vs.
  symmetric margins for digital) and *why*.
- **Typography pairing** (display, body, secondary script, monospace/accent)
  with exact point sizes, leading, and paragraph spacing.
- **Color palette** (paper/background, ink, primary accent, muted rule/caption)
  with hex values.
- **Page architecture** (chapter opener style, running header/footer rules,
  page numbering placement, special spreads).
- **Visual language** (borders, ornaments, drop caps, callout boxes, image
  treatment, cover concept).

Load `references/genre-blueprints.md`, `references/typography-and-scripts.md`,
and `references/visual-design-and-covers.md` to pick exact genre-matched specs.

### Step 4: Get User Approval or Modifications

Pause briefly for the user to confirm or tweak the Design System. When they
request changes (e.g. "larger print", "warmer paper", "no borders"), update the
Design System cleanly before proceeding.

### Step 5: Generate Book Structure

Map out the full pagination blueprint:

- **Front matter**: Half-title, title page, copyright/colophon, dedication,
  epigraph, table of contents, preface/how to use this book (Roman numerals
  `i, ii, iii`, suppressed on display pages).
- **Body matter**: Parts, chapters, or daily/weekly spreads (Arabic numerals
  starting at `1`).
- **Back matter**: Appendix, glossary, pronunciation guide, bibliography,
  notes, or about-the-author.

### Step 6: Generate Content Page by Page or Chapter by Chapter

Produce real, complete content (never placeholder Latin unless the user asks
for a blank template). For long books, work chapter by chapter or spread by
spread so tone, pacing, and formatting stay consistent.

### Step 7: Generate the Final PDF with Typst

- Organize multi-chapter books into modular `.typ` files (`main.typ`,
  `theme.typ`, `chapters/01-*.typ`, `assets/`).
- Load `references/typst-cookbook.md` and copy/adapt the closest starter from
  `assets/templates/` (`novel.typ`, `shloka-book.typ`, `habit-tracker.typ`,
  `workbook.typ`, `theme.typ`).
- In coding-agent environments (Claude Code, Cursor, Windsurf, OpenCode,
  Antigravity), run `scripts/scaffold_book.py` to initialize the project and
  compile with `typst compile main.typ output/book.pdf`.
- In chat-only interfaces (Gemini, Claude, ChatGPT, Grok), deliver clean,
  self-contained `.typ` code plus exact `typst compile` commands (or Typst
  Web App instructions) so the user can compile immediately.

### Step 8: Support Iterative Refinement

After compiling or delivering the first draft, inspect rendered pages for
widows/orphans, awkward page breaks, cramped margins, overflowing tables, or
missing font glyphs, and iterate cleanly by editing `theme.typ` or chapter
files.

## Quick Genre Reference

Consult `references/genre-blueprints.md` for full specs. High-level defaults:

| Genre | Default Trim | Body Font & Size | Layout Signature |
| --- | --- | --- | --- |
| Spiritual / Shloka | A5 (148x210 mm) | Noto Serif Devanagari + Source Serif 4, 11.5pt | Ornate double frame, verse + transliteration + side-by-side or stacked commentary |
| Habit Tracker / Journal | A5 or B5 | Inter / Plus Jakarta Sans, 9.5 to 10pt | Grid checkboxes, generous write-in lines (7 to 8 mm spacing), subtle rules |
| Novel / Fiction | 5.5x8.5 in or A5 | EB Garamond / Source Serif 4, 10.5 to 11pt | Justified serif, first-line indent (1.2em), no paragraph gap, generous chapter sink |
| Non-Fiction / Self-Help | 6x9 in | Source Serif 4 + Inter headings, 10.5pt | Scannable subheads, pull quotes, callout boxes, chapter takeaways |
| Manga / Comic | B5 or 5x7.5 in | Anime Ace / Komika / Noto Sans JP | Full-bleed panel grids, strict gutter spacing (3 to 5 mm), RTL or LTR reading order |
| Poetry Collection | 5x8 in or A5 | Cormorant Garamond / EB Garamond, 11pt | Ragged-right lines, generous white space, centered or offset poem titles |
| Workbook / Planner | US Letter or A4 | Plus Jakarta Sans / Source Sans 3, 10.5pt | Wide margins, exercise boxes, numbered prompts, printable checklists |
| Technical / Reference | 7x10 in or A4 | Source Serif 4 or Inter + JetBrains Mono, 10pt | Syntax-highlighted code blocks, API/spec tables, margin notes, clear H1-H4 |
| Children's Book | 8.5x8.5 in or 8x10 in | Quicksand / Nunito / Andika, 14 to 18pt | Full-bleed art spreads, high-contrast text zones, 1 to 3 sentences per spread |
| Photo / Art Book | 10x8 in landscape or A4 | Instrument Serif + Inter captions, 9pt | Asymmetric gallery grids, 60%+ image dominance, minimal captions with metadata |

## Core Typst Baseline

Every book starts with a clean page, text, and paragraph setup. Customize via
`theme.typ` (see `references/typst-cookbook.md` for full templates):

```typst
#set page(
  paper: "a5",
  margin: (inside: 2.2cm, outside: 1.6cm, top: 2.0cm, bottom: 2.2cm),
  numbering: "1",
)

#set text(
  font: ("Source Serif 4", "Noto Serif Devanagari"),
  size: 11pt,
  fill: rgb("#1C1B18"),
  lang: "en",
)

#set par(
  justify: true,
  leading: 0.75em,
  first-line-indent: 1.2em,
  spacing: 0.65em,
)

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(2.2cm)
  align(center)[
    #text(size: 18pt, weight: "bold", tracking: 0.04em, it.body)
  ]
  v(1.0cm)
}
```

## Bundled References, Templates, and Scripts

Load only the reference files needed for the user's current book:

- `references/genre-blueprints.md`: Full design systems for all 10+ book genres
  with rationale for every trim size, margin, and layout choice.
- `references/typography-and-scripts.md`: Font pairings (Latin, Devanagari,
  Japanese/CJK, Arabic), type scales, print vs. digital adjustments, and Typst
  font fallback rules.
- `references/visual-design-and-covers.md`: Style systems (Minimal, Spiritual,
  Dark Academia, Clean Academic, etc.), borders/ornaments, image/DPI rules, and
  cover + spine width calculations.
- `references/typst-cookbook.md`: Production Typst recipes (multi-chapter
  architecture, custom themes, alternating running headers, Sanskrit + English
  side-by-side, novel chapters, habit grids, bordered pages, figures/captions,
  and print/digital compilation flags).
- `references/examples.md`: Complete end-to-end sample conversations showing
  the 8-step workflow.
- `assets/templates/`: Compile-ready `.typ` starters (`theme.typ`, `novel.typ`,
  `shloka-book.typ`, `habit-tracker.typ`, `workbook.typ`).
- `scripts/scaffold_book.py`: CLI helper to scaffold a multi-chapter Typst book
  project and check local Typst/font availability.

## Gotchas

- **Print binding gutter**: Always make the `inside` margin 4 to 8 mm wider
  than `outside` for print books so text does not disappear into the spine.
- **Multilingual font fallback**: Pass a font array in Typst such as
  `font: ("Source Serif 4", "Noto Serif Devanagari")` so Latin and Devanagari
  shape cleanly without tofu boxes.
- **Line length (measure)**: Keep body lines between 55 and 75 characters. If a
  wide page (A4/Letter) uses a single column of 10pt text, lines become painful
  to read; widen margins or switch to two columns.
- **Habit tracker write-in height**: Never make journal or workbook write-in
  lines tighter than 7 mm (8 mm is ideal for adult handwriting).
- **Page breaks and numbering**: Use `pagebreak(weak: true)` before chapters to
  avoid accidental blank pages, and suppress running headers on chapter opening
  pages.
- **Image resolution for print**: Require 300 DPI at final print size for
  photos/art and 3 mm bleed on full-bleed covers or manga pages.
