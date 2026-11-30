//#import "@preview/charged-ieee:0.1.3": ieee

#import "lib.typ": ieee
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import "@preview/gantty:0.4.0": gantt

#let bent-edge(from, to, ..args) = {
  let midpoint = (from, 50%, to)
  let vertices = (
    from,
    (from, "|-", midpoint),
    (midpoint, "-|", to),
    to,
  )
  edge(..vertices, "-|>", ..args)
}

//Set Page Column
#set page(
  columns: 1  
)

#show table.cell.where(y: 0): strong


#set page(numbering: none)

#show: ieee.with(
  subtitleheading: [
    #smallcaps[
         #text("Survey Urban Examination Notes", size: 12pt, tracking: 2pt)
        ]
  ],
  title: [Urban Registration Exam Notes],
 abstract: [
    #set align(center + bottom)
    This document is created in preparation for the BOSSI Urban Exam. This document was published on the #datetime.today().display().
  ],

  authors: (
    (
      name: "Kye Rodenberg",
      
      organization: [ADW Johnson],
      location: [NSW, Australia],
      email: "kyero1357@gmail.com",
    ),
    
  ),
  // The local CSL keeps the Harvard format and appends each entry's
  // BibTeX `note` field to its bibliography reference.
  bibliography: bibliography("refs.bib", style: "harvard-cite-them-right-notes.csl"),
  figure-supplement: [Figure.],


  
 
)




#set page(numbering: none)

#pagebreak()

//Set Page Numbering
#set page(numbering: "1 of 1")

#outline()

#pagebreak()

// Include all pages below
  #include "1_Introduction.typ"

