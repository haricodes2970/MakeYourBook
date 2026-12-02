# Example Conversations (8-Step Workflow in Action)

## Example 1: Sanskrit Shloka & Commentary Book

**User**: "I want to make a pocket-sized Hanuman Chalisa book with Sanskrit/Awadhi
verses, English transliteration, and short daily reflections."

**Assistant (Steps 1-3)**:
- Identifies genre: **Spiritual / Shloka Book**, print pocket edition,
  multilingual (Devanagari + IAST + English).
- Asks 3 crisp questions with defaults:
  1. Target format: Print A5 paperback (default) or digital tablet PDF?
  2. Verse layout: Stacked classic (default) or side-by-side two-column?
  3. Aesthetic: Traditional warm ivory + vermilion/gold double border (default)
     or ultra-minimal black-and-white?
- Proposes complete **Design System**:
  - Trim: A5 (148 x 210 mm), Inside 2.0 cm / Outside 1.8 cm (fits comfortably
    during recitation).
  - Fonts: `Noto Serif Devanagari` (13pt) + `Source Serif 4` (10.5pt) + italic
    IAST (9.5pt).
  - Palette: Ink `#1E1A16`, Vermilion `#8B2E1A`, Antique Gold `#B8860B`.
- Once user approves (Step 4), maps Front Matter (Title, Invocation, How to
  Chant) -> Body (Opening Dohas, 40 Chaupais grouped cleanly, Closing Doha) ->
  Back Matter (Glossary), writes complete Typst files using `shloka-book.typ`,
  and compiles `output/hanuman-chalisa.pdf`.

---

## Example 2: 90-Day Habit Tracker & Daily Journal

**User**: "Build me a minimal 90-day discipline journal and habit tracker I can
print on A4 and bind."

**Assistant (Steps 1-3)**:
- Identifies genre: **Habit Tracker / Journal**, home-printed A4, monochrome
  ink-friendly.
- Asks 3 crisp questions with defaults:
  1. Daily page density: 1 day per page (default) or 2 days per page?
  2. Habits per monthly grid: 8 habits (default) or 12?
  3. Binding: Left-edge spiral/ring (adds 2.2 cm left margin) or folded booklet?
- Proposes Design System: A4, `Inter` / `Plus Jakarta Sans`, 8 mm write-in
  lines, 31-day grid boxes, weekly review spreads, `#1F2933` ink + `#D1D5DB`
  rules so pens never smear.
- After approval, generates modular Typst files (`main.typ`, `theme.typ`,
  monthly habit matrices, 90 daily pages, 13 weekly reflections) via Typst loops
  so the entire 120-page PDF stays clean, concise, and instantly customizable.

---

## Example 3: Literary Novel Paperback

**User**: "Format my 12-chapter sci-fi novella into a print-ready 5.5x8.5 KDP
paperback PDF."

**Assistant (Steps 1-3)**:
- Identifies genre: **Novel / Fiction**, KDP 5.5 x 8.5 in print paperback, B&W
  interior.
- Proposes Design System:
  - Trim: 5.5 x 8.5 in, Inside 2.1 cm (KDP gutter), Outside 1.5 cm, Top 1.8 cm,
    Bottom 2.0 cm.
  - Fonts: `EB Garamond` 11pt, leading `0.74em`, first-line indent `1.2em`,
    justified text, no paragraph gap.
  - Structure: Half-title, Title, Copyright, Dedication, Chapters 1-12 (starting
    on odd/recto pages if desired, 2.5 cm chapter sink, alternating running
    headers suppressed on chapter openers), About the Author.
  - Cover note: Calculates exact KDP cream-paper spine width from final page
    count.
