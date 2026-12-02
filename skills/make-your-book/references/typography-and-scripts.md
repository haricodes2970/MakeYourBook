# Typography & Multilingual Script Systems

Great books feel effortless to read because typography establishes clear
hierarchy, comfortable measure (line length), and consistent vertical rhythm.

---

## 1. Curated Font Pairings (Free & Open-Source Ready for Typst)

All fonts below are freely available via Google Fonts or open-source releases
and work smoothly with Typst.

| Aesthetic / Genre | Display / Headings | Body Text | Mono / Accent |
| --- | --- | --- | --- |
| Classic Literary | `EB Garamond` | `EB Garamond` | `JetBrains Mono` |
| Modern Editorial | `Fraunces` or `Instrument Serif` | `Source Serif 4` | `IBM Plex Mono` |
| Clean Non-Fiction | `Plus Jakarta Sans` Bold | `Source Serif 4` | `JetBrains Mono` |
| Minimal / Workbook | `Inter` SemiBold | `Inter` Regular | `Fira Code` |
| Technical / Academic | `Inter` Bold | `Libertinus Serif` or `Source Serif 4` | `JetBrains Mono` |
| Dark Academia | `Cormorant Garamond` Bold | `Crimson Pro` | `IBM Plex Mono` |
| Children's / Playful | `Fredoka` or `Nunito` Bold | `Andika` or `Nunito` | N/A |

---

## 2. Multilingual & Complex-Script Pairings

Typst uses HarfBuzz for text shaping, which means Devanagari conjuncts,
Japanese/CJK punctuation, and Arabic ligatures render accurately when you
specify proper font fallback arrays.

### Sanskrit / Hindi / Marathi (Devanagari)
- **Traditional book**: `Tiro Devanagari Sanskrit` or `Noto Serif Devanagari`
  paired with `Source Serif 4` for English/IAST.
- **Modern / clean**: `Noto Sans Devanagari` or `Mukta` paired with `Inter`.
- **Size tip**: Devanagari optical size reads slightly smaller than Latin at
  the same point size. Bump Devanagari up by **+1 to +1.5pt** (e.g. 12pt
  Devanagari alongside 10.5pt Latin) and increase leading to `0.85em` to `1.0em`
  so upper matras and lower u-kars never collide.

```typst
#set text(
  font: ("Source Serif 4", "Noto Serif Devanagari"),
  size: 11pt,
)

// Helper for Devanagari verse blocks
#let shloka(body) = text(
  font: "Noto Serif Devanagari",
  size: 13pt,
  lang: "sa",
)[#body]
```

### Japanese / Chinese / Korean (CJK)
- **Japanese**: `Noto Serif JP` (Mincho, literary/traditional) or `Noto Sans JP`
  (Gothic, manga/modern/technical).
- **Simplified / Traditional Chinese**: `Noto Serif SC` / `Noto Serif TC`.
- **Korean**: `Noto Serif KR` or `Pretendard`.
- **Typst tip**: Set `lang: "ja"` (or `"zh"`, `"ko"`) so CJK line-breaking and
  punctuation compression rules activate automatically.

### Arabic / Urdu / Persian (RTL)
- **Arabic**: `Amiri` (classic book naskh) or `Noto Naskh Arabic` / `IBM Plex Sans Arabic`.
- **Urdu**: `Noto Nastaliq Urdu` (requires generous leading: `1.5em` to `1.8em`).
- **Typst tip**: Set `dir: rtl` and `lang: "ar"` on the text or container block:

```typst
#let arabic-block(body) = block(width: 100%)[
  #set text(font: "Amiri", size: 13pt, lang: "ar", dir: rtl)
  #set par(leading: 1.0em)
  #body
]
```

---

## 3. Standard Type Hierarchy Scale (Base = 10.5pt to 11pt)

| Element | Size | Weight / Style | Tracking | Space Before / After |
| --- | --- | --- | --- | --- |
| Book Title (Cover/Title Page) | 28 to 36pt | Bold or Light Display | +0.02em | Generous breathing room |
| Part Title | 22 to 26pt | Regular / Small Caps | +0.08em | Own right-hand page |
| Chapter Title (H1) | 17 to 20pt | Bold or Italic | +0.02em | 2.0 to 3.0 cm top / 1.0 cm below |
| Section Heading (H2) | 13 to 14pt | SemiBold | 0em | 1.4em above / 0.5em below |
| Subheading (H3) | 11 to 11.5pt | Bold or Italic | 0em | 1.0em above / 0.3em below |
| Body Text | 10.5 to 11pt | Regular | 0em | Leading 0.72 to 0.80em |
| Block Quote / Verse | 10 to 10.5pt | Italic or Regular | 0em | 0.8em above & below, 1.5em indent |
| Caption / Footnote | 8.5 to 9pt | Regular / Muted ink | 0.01em | 0.4em from figure |
| Running Header / Folio | 8 to 8.5pt | Small Caps / Regular | +0.06em | Clear of text block |

---

## 4. Print vs. Digital Adjustments

| Property | Print Book (Paperback / Hardcover) | Digital PDF (Tablet / Laptop) |
| --- | --- | --- |
| Margins | Asymmetric: `inside` 4 to 8 mm wider than `outside` (gutter for binding) | Symmetric left/right margins (`x: 1.8cm`) |
| Body Font Size | 10 to 11pt (paper has crisp 300+ DPI resolution) | 11 to 12pt (more comfortable on backlit screens) |
| Background | Pure white (`none`) so printers do not lay down ink across the page | Optional subtle warm tint (`#FAF8F4`) to reduce eye strain |
| Black Ink | True black `#000000` (or `luma(15)` for sharp monochrome) | Soft charcoal `#1C1B18` (less harsh glare on OLED/LCD) |
| Links & TOC | Clean black text, no bright blue underlines; show page numbers | Subtle colored clickable links + PDF bookmarks/outlines |
| Page Numbers | Alternating outer corners or centered bottom | Centered bottom |
