#import "@preview/cetz:0.4.2" as cetz

// Native vector redraws of the supplied primary-application charting examples.
#let boundary-green = rgb("22683e")
#let reference-blue = rgb("204e99")

#let pyramidal-charting() = {
  set text(font: "DejaVu Sans", size: 9pt)
  cetz.canvas(length: 1cm, {
    import cetz.draw: rect, line, content

    rect((0, 0), (14, 5.4), stroke: 0.6pt)

    content((5.3, 4.85), text(size: 12pt, tracking: 1pt)[KENT STREET])
    line((1.1, 4.25), (9.8, 4.25), stroke: 0.9pt)
    line((1.1, 1.35), (9.8, 1.35), stroke: 0.9pt)

    rect((1.8, 1.35), (9, 4.25), stroke: 1.1pt + boundary-green)
    for x in (4.2, 6.6) {
      line((x, 1.35), (x, 4.25), stroke: 1.1pt + boundary-green)
    }
    for (x, reference) in ((3, "1234"), (5.4, "16076"), (7.8, "2342")) {
      content((x, 3.7), [APPN])
      content((x, 2.45), text(size: 12pt, fill: reference-blue, reference))
    }

    content((11.45, 3.35), text(fill: boundary-green)[GREEN INK\ (BORDER)])
    line((10.25, 3.15), (9.02, 2.7),
      stroke: 0.8pt + boundary-green,
      mark: (end: ">", fill: boundary-green),
    )
    content((5.4, 0.4), text(fill: reference-blue)[BLUE INK (NUMBERS)])
    line((5.4, 0.75), (5.4, 2.08),
      stroke: 0.8pt + reference-blue,
      mark: (end: ">", fill: reference-blue),
    )
  })
}

#let cma-map(reference) = {
  set text(font: "DejaVu Sans", size: 9pt)
  cetz.canvas(length: 1cm, {
    import cetz.draw: rect, line, content

    rect((0, 0), (6.8, 4.2), stroke: 0.6pt)
    content((3.4, 3.6), text(size: 11pt, tracking: 0.8pt)[KENT STREET])
    line((0.7, 3.15), (6.1, 3.15), stroke: 0.9pt)
    line((0.7, 0.7), (6.1, 0.7), stroke: 0.9pt)
    // The solid parcel boundary meets the two horizontal charting lines.
    rect((1.88, 0.7), (4.92, 3.15), stroke: 0.9pt)
    rect((1.925, 0.745), (4.875, 3.105), stroke: (thickness: 1pt, dash: "dotted"))
    content((3.4, 1.55), text(size: 12pt, reference))
  })
}

#let primary-application-figures() = [
  #figure(
    pyramidal-charting(),
    kind: image,
    caption: [Pyramidal charting system: primary application numbers in blue ink and parcel borders in green ink.],
  ) <fig:primary-application-pyramidal>

  #figure(
    grid(
      columns: (6.8cm, 6.8cm),
      column-gutter: 0.6cm,
      align: left + top,
      [
        #cma-map("A12345")
        #block(above: 6pt)[
          #set par(justify: false, first-line-indent: 0pt, leading: 0.45em)
          #set text(size: 9pt)
          Some early applications have no plan available.

          _Note: May also be shown as PA or APPN._
        ]
      ],
      [
        #cma-map("62345 (H)")
        #block(above: 6pt)[
          #set par(justify: false, first-line-indent: 0pt, leading: 0.45em)
          #set text(size: 9pt)
          Recatalogued plan lodged with application 12345
          (50,000 added to the primary application number).
          The letter “H” signifies a historical plan of survey.
        ]
      ],
    ),
    kind: image,
    caption: [C.M.A. charting maps: an early application reference (left) and a recatalogued historical survey plan (right).],
  ) <fig:primary-application-cma>
]
