# NSW Bossi Urban Exam Notes

Typst study notes for the NSW BOSSI Urban Registration Examination.

**[Read Urban Registration Exam Notes.pdf](Urban%20Registration%20Exam%20Notes.pdf)**

The published PDF sits beside this README and is tracked in Git. Its final
A4 appendix embeds the complete offline plan cross-reference index with
541,928 records and the original NSW Land Registry Services workbook.

## Build and save

Use Typst 0.15.1 or later. From the repository root:

```sh
python3 scripts/build_document.py
```

Or invoke Typst directly:

```sh
typst compile --root . typst/main.typ "Urban Registration Exam Notes.pdf"
```

Open the repository root in VSCodium or VS Code with Tinymist installed.
The tracked `.vscode/settings.json` selects `typst/main.typ` as the entry
file and exports **Urban Registration Exam Notes.pdf** at the repository
root whenever you save. Open the relocated entry file after updating;
reload the editor window if an old preview still targets the former path.
The default editor build task runs the same Python build command.

Saving updates the local PDF. Commit and push the PDF with the source changes
to publish the updated edition on GitHub; saving alone does not push commits.

If the workbook changes, regenerate its HTML and metadata as part of the build:

```sh
python3 scripts/build_document.py --refresh-index
```

Both build scripts use only Python's standard library. The generated HTML
and JSON are tracked because Typst reads them when building the PDF. Readers
can share the PDF on its own and save the HTML from its Attachments panel.
See [the appendix instructions](docs/APPENDIX_README.txt) for details.

## Folder structure

| Path | Purpose |
| --- | --- |
| `typst/main.typ` | Document entry point, title and included sections |
| `typst/1_Introduction.typ` | Main examination notes |
| `typst/Definitions.typ` | Definitions and term links |
| `typst/2_Appendicies.typ` | Final A4 appendix and embedded file attachments |
| `typst/lib.typ` | Layout, heading numbering, bibliography and helpers |
| `typst/diagrams/` | Native Typst vector diagrams used in figures |
| `typst/src/`, `typst/typst.toml` | Bundled ribbon-diagram helper package |
| `Appendicies/images/` | All PNG figures used by the document |
| `Appendicies/documents/` | Supporting reference PDFs |
| `Appendicies/data/` | Source XLSX and generated offline index HTML/JSON |
| `references/` | Bibliography (`refs.bib`) and citation style (`.csl`) |
| `scripts/` | PDF and plan-index builders |
| `scripts/templates/` | Source HTML template for the browser index |
| `docs/` | Reader and maintenance instructions |
| `.vscode/` | Shared Tinymist settings and build task |
| `AGENTS.md` | Project map and verification guidance for coding agents |

Build with the repository root as the Typst root. Asset paths such as
`/Appendicies/images/countymap.png` and `/references/refs.bib` are relative
to that root; imports among Typst source files remain relative to `typst/`.
The original spelling `Appendicies` is retained in paths.

## Collaboration

Pull before editing. Preserve uncommitted work, review overlapping changes,
and build the PDF before committing. Include the updated PDF in the commit
and use ordinary pushes to the shared branch.

For [Typst Git Sync](https://typst.app/docs/web-app/git-sync/), import the
repository root and select `typst/main.typ` as the main file. Export a backup
and reconcile differing edits before switching an existing online project.
The ignored `Merge changes do not upload to github/` folder is local import
material and must not be uploaded.
