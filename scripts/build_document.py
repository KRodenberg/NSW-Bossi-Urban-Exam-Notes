#!/usr/bin/env python3
"""Build the published PDF from the project root, regardless of the current directory."""

import argparse
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "Urban Registration Exam Notes.pdf"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--refresh-index", action="store_true", help="Regenerate the embedded plan index first")
    args = parser.parse_args()
    if args.refresh_index:
        subprocess.run([sys.executable, str(ROOT / "scripts/build_plan_index.py")], cwd=ROOT, check=True)
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run(
        ["typst", "compile", "--root", str(ROOT), str(ROOT / "typst/main.typ"), str(OUTPUT)],
        cwd=ROOT,
        check=True,
    )
    print(f"Built {OUTPUT}")


if __name__ == "__main__":
    main()
