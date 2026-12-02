# Visual Design Language, Style Systems & Cover Design

## 1. Curated Style Systems

Offer one of these cohesive visual languages during Step 3, then allow custom
tweaks:

### Minimal / Contemporary
- **Palette**: Paper `#FFFFFF`, Ink `#18181B`, Accent `#3F3F46`, Hairline `#E4E4E7`.
- **Signature**: Generous white space, crisp 0.5pt hairlines, zero decorative
  borders, left-aligned chapter titles with small chapter numbers above.

### Traditional / Literary
- **Palette**: Paper `#FFFFFF` (print) or `#FCFBF7` (digital), Ink `#1C1917`,
  Accent `#57534E`, Rule `#D6D3D1`.
- **Signature**: Centered chapter titles with chapter sink, small-caps running
  headers, subtle fleuron or `* * *` scene breaks, optional classic drop cap.

### Spiritual / Sacred
- **Palette**: Digital paper `#FAF6EE`, Ink `#1E1A16`, Primary `#8B2E1A`
  (vermilion/maroon), Accent `#B8860B` (muted antique gold), Soft fill `#F3EBD8`.
- **Signature**: Fine double-line page frame, centered lotus/diamond section
  dividers, elevated typography for original script, calm symmetrical balance.

### Dark Academia
- **Palette**: Digital paper `#F4EFE6`, Ink `#231F1A`, Primary `#3D2B1F`
  (espresso), Accent `#6B2D2C` (oxblood) or `#2E4239` (forest), Rule `#C4B69F`.
- **Signature**: High-contrast serif display (`Cormorant Garamond`), Roman
  numeral chapters, classical epigraphs, engraved-style horizontal rules.

### Clean Academic / Technical
- **Palette**: Paper `#FFFFFF`, Ink `#111827`, Primary `#1E3A8A` (deep navy),
  Code fill `#F3F4F6`, Border `#D1D5DB`.
- **Signature**: Numbered headings (`1.1`, `1.2`), left-bar callout boxes,
  tightly structured tables with subtle zebra striping, high-clarity diagrams.

### Modern Editorial / Self-Help
- **Palette**: Paper `#FFFFFF`, Ink `#1A1A1A`, Primary `#0F766E` (teal) or
  `#B45309` (warm amber), Tint `#F0FDFA` / `#FFFBEB`.
- **Signature**: Bold sans-serif chapter openers with oversized ghosted chapter
  numerals, shaded takeaway cards, pull quotes with thick accent rules.

---

## 2. Borders, Ornaments, Drop Caps & Chapter Openers

- **Page Borders**: Use only for Spiritual/Shloka books, poetry chapbooks,
  certificates, or keepsake editions. Never put full-page borders on dense
  novels or technical manuals. Keep stroke thin (`0.4pt` to `0.9pt`) and inset
  cleanly inside the page margin so text has at least `8 to 10 mm` breathing
  room inside the frame.
- **Horizontal Rules**: Prefer short centered rules (`30%` to `45%` width,
  `0.5pt` stroke) over heavy full-width black bars.
- **Chapter Openers**:
  1. **Classic Sink**: 2.5 cm top space + small uppercase `CHAPTER ONE` + 18pt
     centered title + thin 3 cm rule + 1.2 cm gap.
  2. **Editorial Split**: Oversized faded numeral (`48pt`, muted tint) left or
     right aligned with crisp title underneath.
  3. **Sacred Banner**: Centered ornament + chapter title + Sanskrit/epigraph
     subtitle enclosed by fine top and bottom double rules.
- **Drop Caps**: Use sparingly (only on the very first paragraph of a chapter
  in literary/traditional/spiritual books), spanning 2 or 3 lines of body text.

---

## 3. Image Placement & Print Quality Principles

- **Resolution**: Minimum **300 DPI** at printed dimensions for print books;
  **150 DPI** is sufficient for digital-only PDFs.
- **Bleed**: Any image or background color touching the edge of a printed page
  must extend **3 mm (0.125 in)** beyond the trim line on all outer edges.
- **Placement**:
  - Anchor figures at the **top or bottom** of a page (`placement: top` or
    `bottom` in Typst `#figure`) rather than breaking a sentence awkwardly
    mid-paragraph.
  - Keep captions concise, set 1.5 to 2pt smaller than body text, and visually
    linked to the image (`gap: 0.6em`).
  - Maintain consistent image aspect ratios and border treatments throughout
    the book (either all crisp square corners or all subtle rounded corners,
    never mixed randomly).

---

## 4. Cover Design Principles & Spine Math

A complete print cover is a single wrap-around spread:
`Back Cover + Spine + Front Cover + 3 mm bleed on all 4 outer edges`.

### Front Cover Hierarchy
1. **Title**: Legible even as a 150px online thumbnail. Strong contrast
   against background.
2. **Subtitle**: Smaller, calmer weight, explaining the promise or scope.
3. **Focal visual**: One strong central motif, illustration, or typographic
   composition (never collage clutter).
4. **Author name**: Cleanly anchored at bottom or top, balanced with margins.

### Spine Width Formula (Print Paperback)

Calculate spine width from total interior page count:

- **White paper (~80 to 90 GSM / KDP white)**: `pages * 0.0572 mm` (or `pages * 0.002252 in`)
- **Cream paper (~90 GSM / KDP cream)**: `pages * 0.0635 mm` (or `pages * 0.0025 in`)
- **Color premium paper**: `pages * 0.0596 mm` (or `pages * 0.002347 in`)

*Rule of thumb*: Do not put spine text on books thinner than **80 to 100 pages**
(under ~6 mm spine), as binding variance can push text off-center.

### Back Cover Elements
- Hook headline (1 short line, bold).
- Blurb (120 to 180 words, crisp short paragraphs or 3 to 5 benefit bullets).
- Short author bio (optional, 2 to 3 sentences).
- Barcode safe zone: Leave a clean white rectangle (`50 x 30 mm`) at the
  bottom-right corner (or bottom-left for RTL manga) at least `12 mm` from
  trim edges.
