#!/usr/bin/env python3
"""
MakeYourBook Project Scaffolder

Creates a clean, modular multi-chapter Typst book project for any supported
genre and checks whether `typst` is installed locally.
"""

from __future__ import annotations

import argparse
import shutil
import subprocess
import sys
from pathlib import Path

GENRE_DEFAULTS = {
    "novel": {"template": "novel.typ", "paper": "a5", "style": "traditional"},
    "shloka": {"template": "shloka-book.typ", "paper": "a5", "style": "spiritual"},
    "habit": {"template": "habit-tracker.typ", "paper": "a5", "style": "minimal"},
    "workbook": {"template": "workbook.typ", "paper": "a4", "style": "academic"},
    "nonfiction": {"template": "workbook.typ", "paper": "us-letter", "style": "academic"},
    "technical": {"template": "workbook.typ", "paper": "a4", "style": "academic"},
    "poetry": {"template": "novel.typ", "paper": "a5", "style": "dark-academia"},
}


def check_typst() -> tuple[bool, str]:
    binary = shutil.which("typst")
    if not binary:
        return False, "typst not found on PATH (install from https://typst.app or cargo/brew/pacman/dnf)"
    try:
        out = subprocess.check_output([binary, "--version"], text=True).strip()
        return True, out
    except Exception as exc:
        return False, f"typst found at {binary} but version check failed: {exc}"


def scaffold(target_dir: Path, title: str, author: str, genre: str) -> None:
    templates_dir = Path(__file__).resolve().parent.parent / "assets" / "templates"
    cfg = GENRE_DEFAULTS[genre]

    for sub in ("frontmatter", "chapters", "backmatter", "assets/images", "assets/fonts", "output"):
        (target_dir / sub).mkdir(parents=True, exist_ok=True)

    def resolve_tpl(filename: str) -> Path:
        p = templates_dir / filename
        return p if p.exists() else templates_dir / f"{filename}.txt"

    shutil.copy2(resolve_tpl("theme.typ"), target_dir / "theme.typ")

    starter_src = resolve_tpl(cfg["template"])
    starter_text = starter_src.read_text(encoding="utf-8")
    starter_text = starter_text.replace("The Lantern Keeper", title).replace(
        "Practical Systems Handbook", title
    ).replace("Selected Upanishadic Verses", title)
    starter_text = starter_text.replace("Elena Vance", author).replace("Author Name", author)

    (target_dir / "main.typ").write_text(starter_text, encoding="utf-8")
    (target_dir / "chapters" / "01-chapter.typ").write_text(
        f"= Chapter One\n\nStart writing *{title}* here.\n",
        encoding="utf-8",
    )

    print(f"Scaffolded '{title}' ({genre}) in: {target_dir}")
    print("Next steps:")
    print(f"  cd {target_dir}")
    print("  typst compile main.typ output/book.pdf")
    print("  # Or live preview: typst watch main.typ output/book.pdf")


def main() -> int:
    parser = argparse.ArgumentParser(description="Scaffold a modular MakeYourBook Typst project.")
    parser.add_argument("output_dir", help="Directory to create the book project in")
    parser.add_argument("--title", default="My Book", help="Book title")
    parser.add_argument("--author", default="Author Name", help="Author name")
    parser.add_argument(
        "--genre",
        choices=sorted(GENRE_DEFAULTS.keys()),
        default="novel",
        help="Book genre preset",
    )
    args = parser.parse_args()

    scaffold(Path(args.output_dir).expanduser().resolve(), args.title, args.author, args.genre)
    ok, info = check_typst()
    print(f"\nTypst check: {'OK' if ok else 'MISSING'} -- {info}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
