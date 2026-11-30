#let index-info = json("/Appendicies/data/plan-cross-reference-index.json")

#pagebreak()
#set page(paper: "a4", columns: 1)
#set par(first-line-indent: 0pt)

#heading(level: 1, numbering: none)[Appendix A: Plan cross-reference index]
<appendix-plan-index>

The NSW Land Registry Services Plan Cross-Reference Index connects historical
plan references with their current deposited plan (DP) numbers. The supplied
workbook contains *#index-info.row_count_display records* across three columns.

#block(
  width: 100%,
  inset: 12pt,
  stroke: 0.5pt + luma(65%),
)[
  #align(center)[
    *Open the index attached inside this PDF*
  ]

  Open this PDF in a reader with an *Attachments* panel, such as Firefox.
  Open the panel (paperclip icon), select
  #raw("plan-cross-reference-index.html"), and save the attachment.
  Open the saved HTML file in Chrome, Edge or Firefox. It contains every
  record and works offline, with no additional data files required.

  If your current PDF viewer does not show attachments, open this PDF in
  Firefox or another reader with attachment support.
]

*Finding a plan*

+ Enter a historical reference (for example, 55113) or a plan number (for
  example, DP15).
+ Select *Match the whole value* to exclude partial matches, and select a
  record type if required.
+ Read the corresponding entry in the *Plan number* column. Different record
  types can reuse historical reference numbers, so check the record type too.

*Columns in the index*

#table(
  columns: (1.1fr, 2.7fr),
  inset: 6pt,
  stroke: 0.4pt + luma(75%),
  table.header([Column], [Meaning]),
  [Plan number], [The current deposited plan number (PLANLABEL).],
  [Record type], [The historical document type (DESCRIPTION).],
  [Historical reference], [The former reference number (REFERENCE).],
)

*Example entries from the workbook*

#table(
  columns: (1fr, 1.5fr, 1.3fr),
  inset: 5pt,
  stroke: 0.4pt + luma(75%),
  table.header([Plan number], [Record type], [Historical reference]),
  ..index-info.preview_rows.slice(0, 3).flatten().map(value => text(value)),
)

*Sharing and searching*

*Share or carry this PDF on its own.* The full HTML index and the original
workbook are stored inside it as attachments. A separate HTML copy is only
created when you save the attachment to use the index.

In the saved browser index, use its search box or press Ctrl+F (Windows/Linux)
or Command+F (Mac) to search every entry. Scroll through the results, filter by
record type, or download all records as CSV. The PDF's own Find command
searches the notes and this appendix page; use the browser index to search
the full dataset.

Source: NSW Land Registry Services, #index-info.source_version.

#pdf.attach(
  "/plan-cross-reference-index.xlsx",
  read("/Appendicies/data/plan-cross-reference-index.xlsx", encoding: none),
  mime-type: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
  relationship: "supplement",
  description: "Original NSW LRS Plan Cross-Reference Index workbook",
)
#pdf.attach(
  "/plan-cross-reference-index.html",
  read("/Appendicies/data/plan-cross-reference-index.html", encoding: none),
  mime-type: "text/html",
  relationship: "supplement",
  description: "Offline searchable index containing every workbook record",
)
