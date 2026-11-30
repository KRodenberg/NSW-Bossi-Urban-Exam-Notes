# NSW Bossi Urban Exam Notes

Typst study notes for the NSW BOSSI Urban Registration Examination.

The document starts at `main.typ`. Its final A4 appendix contains an embedded,
offline plan cross-reference index with 541,928 records, together with the
original NSW Land Registry Services workbook.

## Build the document

Use Typst 0.15.1 or later:

```sh
typst compile main.typ main.pdf
```

The generated `main.pdf` is ignored by Git because Tinymist can regenerate it
on save. The reference PDFs in `Appendicies/` remain tracked.

If you replace `plan-cross-reference-index.xlsx`, regenerate its browser index
and metadata before compiling:

```sh
python3 scripts/build_plan_index.py
typst compile main.typ main.pdf
```

The builder uses only Python's standard library. The generated HTML and JSON
are tracked because Typst reads them when building the PDF. Readers can share
the compiled PDF on its own and extract the HTML from its Attachments panel.
See [APPENDIX_README.txt](APPENDIX_README.txt) for details.

## Project files

| File or folder | Purpose |
| --- | --- |
| `main.typ` | Document entry point and template configuration |
| `1_Introduction.typ` | Main examination notes |
| `Definitions.typ` | Definitions referenced throughout the notes |
| `2_Appendicies.typ` | Plan cross-reference appendix and PDF attachments |
| `lib.typ` | Document layout and definition helpers |
| `refs.bib` | Bibliography |
| `Appendicies/` | Reference documents and generated offline index |
| `scripts/` | Index generator and HTML template |

## Working locally and in the Typst web app

Pull the latest changes before editing. Commit local work before merging
changes from another editor, inspect overlapping edits, and compile before
pushing. Use separate branches for changes that need review, and avoid force
pushes to the shared branch.

To use this repository online, create a Typst project by importing the GitHub
repository through [Typst Git Sync](https://typst.app/docs/web-app/git-sync/).
If an existing online project contains different edits, export a backup and
merge those edits before switching to the imported project. Keep the original
online project until both versions have been reconciled.
