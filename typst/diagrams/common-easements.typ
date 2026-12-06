// Common forms of easement - native Typst vector drawings.
// Source: NSW Registrar General's Guidelines, Easements, updated July 2026.
// Supplied drawings checked against the source GIFs on 6 December 2026.
//
// Reuse: #import "common-easements.typ": common-easements
//       #common-easements()
// All formatting is local to the figure; the surrounding document owns pages.
// No packages, images, or network access are required by this module.

#let source-url = "https://rg-guidelines.nswlrs.com.au/land_dealings/dealings_involving/easementsgeneral#Common-forms-of-easement"

// Coordinates below use the original GIF pixel grids. Geometry is converted
// to physical lengths, so the rendered illustrations remain vector graphics.
#let boundary(u, x, y, w, h) = place(
  top + left, dx: x * u, dy: y * u,
  rect(width: w * u, height: h * u, stroke: 0.9pt, fill: none),
)

#let segment(u, x1, y1, x2, y2, dashed: false) = place(
  top + left, dx: x1 * u, dy: y1 * u,
  line(
    start: (0pt, 0pt), end: ((x2 - x1) * u, (y2 - y1) * u),
    stroke: if dashed {
      (paint: black, thickness: 0.55pt, dash: (4 * u, 4 * u))
    } else {
      (paint: black, thickness: 0.9pt)
    },
  ),
)

#let label-at(u, x, y, w, h, body, size: 8.2pt) = place(
  top + left, dx: x * u, dy: y * u,
  box(width: w * u, height: h * u)[
    #align(center + horizon)[
      #text(size: size, body)
    ]
  ],
)

#let standard-form(w) = {
  let u = w / 445
  box(width: w, height: 145 * u)[
    #boundary(u, 3, 3, 438, 137)
    #segment(u, 225, 3, 225, 140)
    #segment(u, 225, 23, 440, 23, dashed: true)
    #segment(u, 225, 43, 440, 43, dashed: true)
    #label-at(u, 8, 44, 211, 25, [*Dominant Tenement*])
    #label-at(u, 8, 68, 211, 22, [(land benefiting)])
    #label-at(u, 231, 23, 204, 20, [Easement Site], size: 7.6pt)
    #label-at(u, 231, 86, 204, 25, [*Servient Tenement*])
    #label-at(u, 231, 110, 204, 22, [(land burdened)])
  ]
}

#let in-gross(w) = {
  let u = w / 305
  box(width: w, height: 108 * u)[
    #boundary(u, 60, 4, 192, 99)
    #segment(u, 10, 62, 297, 62, dashed: true)
    #segment(u, 10, 82, 297, 82, dashed: true)
    #label-at(u, 64, 24, 184, 24, [*Servient Tenement*], size: 9.3pt)
    #label-at(u, 64, 62, 184, 20, [Easement Site], size: 9pt)
  ]
}

#let several-lots(w) = {
  let u = w / 373
  box(width: w, height: 100 * u)[
    #boundary(u, 1, 1, 371, 98)
    #for x in (84, 156, 228, 300) {
      segment(u, x, 1, x, 99)
    }
    #segment(u, 84, 58, 371, 58, dashed: true)
    #segment(u, 84, 78, 371, 78, dashed: true)
    #for (x, width, name) in (
      (1, 83, "A"), (84, 72, "B"), (156, 72, "C"),
      (228, 72, "D"), (300, 72, "E"),
    ) {
      label-at(u, x, 13, width, 34, name, size: 13pt)
    }
  ]
}

// Grant and reservation have identical lots. Only the burdened lot changes.
#let grant-or-reserve(w, reserve: false) = {
  let u = w / 248
  let x-start = if reserve { 1 } else { 127 }
  let x-end = if reserve { 127 } else { 247 }
  box(width: w, height: 100 * u)[
    #boundary(u, 1, 1, 246, 98)
    #segment(u, 127, 1, 127, 99)
    #segment(u, x-start, 58, x-end, 58, dashed: true)
    #segment(u, x-start, 78, x-end, 78, dashed: true)
    #label-at(u, 1, 13, 126, 32, [A], size: 12pt)
    #label-at(u, 127, 13, 120, 32, [B], size: 12pt)
  ]
}

#let panel-title(letter, title) = block(above: 0pt, below: 7pt)[
  #text(size: 10.5pt, weight: "bold")[(#letter) #title]
]

#let note(body) = block(above: 6pt, below: 0pt)[
  #text(size: 8.4pt, body)
]

#let common-easements(width: 100%) = {
  set figure(gap: 9pt)
  figure(
    block(width: width, breakable: false)[
      // Inherit the document font; keep drawing-specific spacing local.
      #set text(
        size: 9pt, lang: "en",
        spacing: 100%, tracking: 0pt, style: "normal", weight: "regular",
      )
      #set par(justify: false, first-line-indent: 0pt, spacing: 0pt, leading: 0.45em)
      #set align(left)

      #text(size: 17pt, weight: "bold")[Common forms of easement]
      #v(4pt)
      #text(size: 9pt)[Solid lines: lot boundaries. Paired dashed lines: easement site.]
      #v(15pt)

      #grid(
        columns: (1fr, 1fr), column-gutter: 9mm, row-gutter: 14pt,
        align: left + top,
        [
          #panel-title("a", [Standard form of easement])
          #box(height: 31mm, width: 100%)[
            #align(center + horizon)[#layout(s => standard-form(s.width))]
          ]
          #note[The site is on the burdened land; the adjoining dominant land benefits.]
        ],
        [
          #panel-title("b", [Easement in Gross])
          #box(height: 31mm, width: 100%)[
            #align(center + horizon)[#layout(s => in-gross(s.width))]
          ]
          #note[No dominant tenement title. A statutory authority or prescribed corporation holds the benefit.]
        ],
        grid.cell(colspan: 2)[
          #panel-title("c", [Easement over several lots])
          #layout(s => several-lots(s.width))
          #note[
            *Possible benefits (dominant → servient):*
            #v(3pt)
            #grid(
              columns: (22mm, 1fr), column-gutter: 3mm, row-gutter: 2pt,
              [A only], [A → B-E],
              [Progressive], [A → B-E; B → C-E; C → D-E; D → E],
              [Adjoining], [A → B; B → C; C → D; D → E],
            )
            #v(3pt)
            Combinations are also possible. Lots in different ownership require separate instruments.
          ]
        ],
        [
          #panel-title("d", [Granting an easement])
          #layout(s => grant-or-reserve(s.width))
          #note[X conveys A to Y and keeps B. Y gains the benefit for A; the easement burdens B.]
        ],
        [
          #panel-title("e", [Reserving an easement])
          #layout(s => grant-or-reserve(s.width, reserve: true))
          #note[X conveys A to Y and keeps B. X retains the benefit for B; the easement burdens A.]
        ],
      )

      #v(11pt)
      #text(size: 7.6pt, fill: rgb("#444444"))[
        Source: #link(source-url)[NSW Registrar General’s Guidelines, “Easements”],
        “Common forms of easement”. \
        Page updated July 2026; checked 6 December 2026.
      ]
    ],
    caption: [Common forms of easement, redrawn from the NSW Registrar General’s Guidelines. Not to scale.],
    kind: image,
    supplement: [Figure],
  )
}
