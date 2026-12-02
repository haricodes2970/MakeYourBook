# MakeYourBook

A universal, production-ready AI Skill for designing, structuring, and typesetting high-quality books of any genre using **Typst**.

Supported genres out of the box:
- Spiritual / Shloka / Mantra books (Devanagari + IAST + side-by-side or stacked commentary)
- Habit trackers & daily journals
- Novels & literary fiction
- Non-fiction & self-help
- Manga & comic books
- Poetry collections
- Workbooks & planners
- Technical & reference manuals
- Children's picture books
- Photo books & art books

## Repository Structure

```text
MakeYourBook/
├── README.md
├── LICENSE
├── .gitignore
└── skills/
    └── make-your-book/
        ├── SKILL.md                           # Core skill instructions & 8-step workflow
        ├── references/
        │   ├── genre-blueprints.md            # Genre-specific trim, margins, grids & rationale
        │   ├── typography-and-scripts.md      # Font pairings (Latin, Devanagari, CJK, Arabic) & type scales
        │   ├── visual-design-and-covers.md    # Style systems, ornaments, bleed/DPI & cover spine math
        │   ├── typst-cookbook.md              # Real Typst patterns for books, shlokas, trackers & headers
        │   └── examples.md                    # End-to-end sample conversations
        ├── assets/
        │   └── templates/
        │       ├── theme.typ                  # Reusable master theme module (5 built-in palettes)
        │       ├── novel.typ                  # Literary novel starter
        │       ├── shloka-book.typ            # Devanagari + IAST + English shloka starter
        │       ├── habit-tracker.typ          # Monthly habit matrix + daily journal starter
        │       └── workbook.typ               # Non-fiction / workbook / technical starter
        └── scripts/
            └── scaffold_book.py               # Zero-dependency CLI project scaffolder
```

## Installation

### Using `skills` CLI (Claude Code, Cursor, Windsurf, OpenCode, Antigravity)

```bash
npx skills add haricodes2970/MakeYourBook
```

### Manual Copy

Copy `skills/make-your-book/` into your agent's skills directory (for example `.claude/skills/make-your-book`, `.cursor/skills/make-your-book`, or upload the folder in Gemini Skills).

## Quickstart with Typst

Install [Typst](https://typst.app) (e.g. `sudo dnf install typst`, `brew install typst`, or `cargo install --locked typst-cli`), then scaffold and compile a book:

```bash
python3 skills/make-your-book/scripts/scaffold_book.py ./my-book \
  --title "Selected Upanishadic Verses" \
  --author "Your Name" \
  --genre shloka

cd my-book
typst compile main.typ output/book.pdf
```

## License

MIT License. See [LICENSE](LICENSE).
