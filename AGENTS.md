# Project guide for coding agents

This repository builds NSW BOSSI Urban Registration Examination study notes
with Typst. Read this file and `README.md` before editing. Treat examination
notes and source data as user-authored material; preserve existing draft edits.

## Start here

- Entry point: `typst/main.typ`.
- Main content: `typst/1_Introduction.typ`, then `typst/Definitions.typ`.
- Template and shared helpers: `typst/lib.typ`.
- Bibliography follows the content as a numbered level-one References heading.
- Final appendix: `typst/2_Appendicies.typ`, included through the template's
  `appendix:` argument in `typst/main.typ`.
- Published artifact: `Urban Registration Exam Notes.pdf` at the repository
  root beside `README.md`. This PDF is intentionally tracked in Git.

## Folder map

```text
README.md
AGENTS.md
Urban Registration Exam Notes.pdf
.vscode/
  settings.json                  Tinymist root, main file and save/export path
  tasks.json                     Default PDF build task
typst/
  main.typ                       Document entry point
  1_Introduction.typ             Examination notes
  Definitions.typ                Definition headings and linked terms
  2_Appendicies.typ               Embedded-index appendix
  lib.typ                        Layout and bibliography/heading rules
  diagrams/*.typ                 Native vector figures and reusable drawings
  heading text.typ               Existing heading reference source
  typst.toml                     Bundled ribbon helper package manifest
  src/*.typ                      Ribbon diagram helpers
Appendicies/
  images/*.png                   All active PNG figures
  documents/*.pdf                Supporting reference documents
  data/
    plan-cross-reference-index.xlsx  Original index workbook
    plan-cross-reference-index.html  Self-contained offline browser index
    plan-cross-reference-index.json  Generated counts, preview and source hash
references/
  refs.bib                       Bibliography entries
  harvard-cite-them-right-notes.csl  Citation style
scripts/
  build_document.py              Build the named root PDF
  build_plan_index.py            Rebuild HTML/JSON from the workbook
  templates/plan_index_template.html  Edit this to change the browser index
docs/
  APPENDIX_README.txt             Embedded-index usage and maintenance
```

The ignored `Merge changes do not upload to github/` directory is an import
staging area, not an active source tree. Do not edit, delete, or upload it.
When asked to merge from it, compare files and copy only the intended changes
into the active folders. Older imported `main.typ` or appendix files must not
remove the current embedded-index implementation.

## Build commands and editor settings

From the repository root:

```sh
python3 scripts/build_document.py
```

Equivalent compiler command:

```sh
typst compile --root . typst/main.typ "Urban Registration Exam Notes.pdf"
```

After changing the XLSX or index HTML template:

```sh
python3 scripts/build_document.py --refresh-index
```

Python needs no third-party packages. Typst 0.15.1 or later is required.
Typst packages are imported from Typst Universe and may need downloading on
the first build. Existing font warnings concern TeX Gyre Termes, TeX Gyre
Cursor and Cascadia Code when those fonts are unavailable on the build host.

Open this repository root as the editor workspace. `.vscode/settings.json`
configures Tinymist to compile `typst/main.typ` and export the named root PDF
on save. It does not automatically commit or push. Keep its output path in
agreement with `scripts/build_document.py` and the README.
Tinymist's output-path setting is the filename stem without `.pdf`; Tinymist
appends the extension. Do not add `.pdf` there or it will be appended twice.

## Paths and editing rules

- Keep all active `.typ` files under `typst/`, and PNGs under
  `Appendicies/images/`. Preserve filename case and the spelling `Appendicies`.
- Build with the repository root as the Typst root. Root-relative Typst asset
  paths start with `/Appendicies/` or `/references/`; relative imports among
  Typst sources remain inside `typst/`.
- Edit `scripts/templates/plan_index_template.html`, then regenerate the
  HTML/JSON together. Do not hand-edit only the generated HTML.
- Keep the original workbook unchanged unless a replacement is supplied.
  The current workbook has 541,928 records; its SHA-256 is recorded in JSON.
- Preserve original identifier strings, including zeros and punctuation.
- Define linked terms with `definition` and refer to them with `term` from
  `typst/lib.typ`. Their generated labels are case-insensitive.
- Keep References as a regular numbered heading with a plain-text title.
  Do not put font-size styling inside its outline title or reintroduce the
  bibliography's automatic unnumbered heading.
- The appendix must remain one A4 page. It embeds the XLSX and self-contained
  HTML with their original base filenames. The PDF's Find command does not
  search all embedded records; the extracted browser index does.
  Attachment names use root-absolute paths with explicit byte data so moving
  the Typst source does not add `typst/` to the names shown in PDF readers.

## Verification and Git

1. Preserve pre-existing local changes and fetch before integrating remote
   work. Do not force push or overwrite divergent histories.
2. Build the PDF after document, image, citation or layout changes.
3. Check the contents: References has a section number and matches the other
   entries' text size. Confirm images, internal links and citations render.
4. Confirm the final appendix remains A4 and both file attachments survive.
5. For index changes, verify counts/source hash and test searches across the
   full dataset, including the last record, plus CSV export.
6. Stage the intended source/assets and updated root PDF together. Exclude
   import folders, credentials, caches and accidental `main.pdf` exports.
7. Commit and push when requested, then verify the remote branch matches the
   local commit. User-requested GitHub publication includes the named PDF.
