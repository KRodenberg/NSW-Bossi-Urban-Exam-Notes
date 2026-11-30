The plan cross-reference appendix

Share or carry Urban Registration Exam Notes.pdf on its own. It contains both
the original XLSX and the complete offline HTML index as embedded attachments. Separate HTML,
CSV and XLSX files are not required when distributing the PDF.

To use the index:

  1. Open Urban Registration Exam Notes.pdf in Firefox or another reader with
     an Attachments panel.
  2. Open Attachments (the paperclip icon).
  3. Save plan-cross-reference-index.html from the attachments list.
  4. Open the saved HTML file in Chrome, Edge or Firefox.

The saved HTML contains the entire dataset and works on its own. No server,
internet connection or additional data files are required. It never sends
data to a server. The HTML opens in the browser after saving; it does not
run as an interactive area inside the PDF page.

The index's search box and Ctrl+F / Command+F search all 541,928 records,
including records outside the scrolling view. The normal PDF Find command
does not search the index. Use "Match the whole value" to avoid partial
number matches. The CSV download includes all records, regardless of filters.

PDF viewers differ in attachment support. If the viewer does not expose
attachments, use Firefox or another reader that does. Some readers block
opening HTML attachments directly; save the HTML, then open it separately.

To refresh the index after replacing the workbook, run from the source project:

  python3 scripts/build_document.py --refresh-index

The builder uses Python's standard library only. It regenerates the HTML
and its metadata JSON together. Compile with Typst 0.15.1 or later to include
the PDF attachments. The builder still needs the source workbook and HTML
template at scripts/templates/plan_index_template.html. The source workbook
and generated HTML/JSON live in Appendicies/data/. Typst still reads the
generated HTML at compile time. These are source-project requirements only;
recipients need just the resulting PDF.
