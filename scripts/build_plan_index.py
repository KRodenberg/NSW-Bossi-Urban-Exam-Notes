#!/usr/bin/env python3
"""Build the offline appendix from the XLSX, using only Python's standard library."""

import argparse
import base64
import gzip
import hashlib
import json
import posixpath
import xml.etree.ElementTree as ET
import zipfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
NS = "{http://schemas.openxmlformats.org/spreadsheetml/2006/main}"
REL = "{http://schemas.openxmlformats.org/officeDocument/2006/relationships}"


def shared_strings(archive):
    strings = []
    if "xl/sharedStrings.xml" not in archive.namelist():
        return strings
    with archive.open("xl/sharedStrings.xml") as stream:
        events = ET.iterparse(stream, events=("start", "end"))
        _, root = next(events)
        for event, element in events:
            if event == "end" and element.tag == NS + "si":
                strings.append("".join(t.text or "" for t in element.iter(NS + "t")))
                root.clear()
    return strings


def worksheet_rows(archive, path, strings):
    with archive.open(path) as stream:
        sheet_data = None
        for event, element in ET.iterparse(stream, events=("start", "end")):
            if event == "start" and element.tag == NS + "sheetData":
                sheet_data = element
            if event != "end" or element.tag != NS + "row":
                continue
            cells = {}
            for cell in element.findall(NS + "c"):
                column = "".join(c for c in cell.attrib["r"] if c.isalpha())
                value = cell.findtext(NS + "v", "")
                if cell.get("t") == "s":
                    value = strings[int(value)]
                elif cell.get("t") == "inlineStr":
                    value = "".join(t.text or "" for t in cell.iter(NS + "t"))
                # Keep identifiers as strings, including zeros, spaces and punctuation.
                cells[column] = value
            if any(cells.values()):
                yield int(element.attrib["r"]), cells
            if sheet_data is not None:
                sheet_data.clear()


def read_index(workbook):
    with zipfile.ZipFile(workbook) as archive:
        strings = shared_strings(archive)
        relationships = {
            rel.attrib["Id"]: rel.attrib["Target"]
            for rel in ET.fromstring(archive.read("xl/_rels/workbook.xml.rels"))
        }
        sheets = {}
        for sheet in ET.fromstring(archive.read("xl/workbook.xml")).iter(NS + "sheet"):
            target = relationships[sheet.attrib[REL + "id"]]
            sheets[sheet.attrib["name"]] = (
                target.lstrip("/") if target.startswith("/")
                else posixpath.normpath(posixpath.join("xl", target))
            )
        instructions = dict(worksheet_rows(archive, sheets["Instructions"], strings))
        sheet = worksheet_rows(archive, sheets["Plan Cross-Reference Index"], strings)
        _, header = next(sheet)
        if [header.get(c) for c in ("A", "B", "C")] != [
            "PLANLABEL", "DESCRIPTION", "REFERENCE"
        ]:
            raise ValueError("The workbook's index columns have changed.")
        rows = []
        for number, cells in sheet:
            if any(value for col, value in cells.items() if col not in ("A", "B", "C")):
                raise ValueError(f"Unexpected data outside columns A–C on row {number}.")
            rows.append([cells.get(column, "") for column in ("A", "B", "C")])
    if not rows:
        raise ValueError("The index contains no records.")
    metadata = {
        "row_count": len(rows),
        "row_count_display": f"{len(rows):,}",
        "columns": ["PLANLABEL", "DESCRIPTION", "REFERENCE"],
        "source_filename": workbook.name,
        "source_version": instructions.get(3, {}).get("A", ""),
        "source_notice": instructions.get(31, {}).get("A", ""),
        "source_sha256": hashlib.sha256(workbook.read_bytes()).hexdigest(),
        "record_types": dict(sorted(Counter(row[1] for row in rows).items())),
        "preview_rows": rows[:5],
    }
    return rows, metadata


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--workbook", type=Path, default=ROOT / "Appendicies/data/plan-cross-reference-index.xlsx")
    parser.add_argument("--output", type=Path, default=ROOT / "Appendicies/data")
    args = parser.parse_args()
    rows, metadata = read_index(args.workbook)
    payload = json.dumps(rows, ensure_ascii=True, separators=(",", ":")).encode("utf-8")
    packed = base64.b64encode(gzip.compress(payload, mtime=0)).decode("ascii")
    template = (ROOT / "scripts/templates/plan_index_template.html").read_text(encoding="utf-8")
    # JSON is placed in inert script elements. Escape '<' so source text cannot
    # terminate those elements if a later workbook contains HTML-like text.
    meta_json = json.dumps(metadata, ensure_ascii=True).replace("<", "\\u003c")
    html = template.replace("@@METADATA@@", meta_json).replace("@@INDEX_DATA@@", packed)
    args.output.mkdir(parents=True, exist_ok=True)
    (args.output / "plan-cross-reference-index.html").write_text(html, encoding="utf-8")
    (args.output / "plan-cross-reference-index.json").write_text(
        json.dumps(metadata, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    print(f"Built {len(rows):,} records in {args.output / 'plan-cross-reference-index.html'}")


if __name__ == "__main__":
    main()
