
// This is an example typst template (based on the default template that ships
// with Quarto). It defines a typst function named 'article' which provides
// various customization options. This function is called from the
// 'typst-show.typ' file (which maps Pandoc metadata function arguments)
//
// If you are creating or packaging a custom typst template you will likely
// want to replace this file and 'typst-show.typ' entirely. You can find
// documentation on creating typst templates and some examples here:
//   - https://typst.app/docs/tutorial/making-a-template/
//   - https://github.com/typst/templates


#let article(
  title: none,
  authors: none,
  date: none,
  abstract: none,
  abstract-title: none,
  cols: 1,
  margin: (x: 1.25in, y: 1.25in),
  paper: "us-letter",
  lang: "en",
  region: "US",
  b-font: (),
  h-font: (),
  fontsize: 11pt,
  leading: 0.875em,
  par-below: 1.6em,
  sectionnumbering: none,
  toc: false,
  toc_title: none,
  toc_depth: none,
  toc_indent: 1.5em,
  doc,
) = {
  set page(
    paper: paper,
    margin: margin,
    numbering: "1",
  )
  set par(justify: true, leading: leading)
  set block(below: par-below)
  set text(lang: lang, region: region, font: b-font, size: fontsize)

  if title != none {
    align(center)[#block(above: 0em, below: 2em)[
      #text(weight: "bold", size: 2em, font: h-font)[#upper[#title]]
    ]]
  }

  if authors != none {
    let count = authors.len()
    let ncols = calc.min(count, 3)
    grid(
      columns: (1fr,) * ncols,
      row-gutter: 1.5em,
      ..authors.map(author => align(center)[
        #author.name \
        #author.affiliation \
        #author.email
      ])
    )
  }

  if date != none {
    align(center)[#block(inset: 1em)[
      #date
    ]]
  }

  if abstract != none {
    block(inset: 2em)[
      #text(weight: "semibold")[#abstract-title] #h(1em) #abstract
    ]
  }

  if toc {
    let title = if toc_title == none {
      auto
    } else {
      toc_title
    }
    block(above: 0em, below: 2em)[
      #outline(
        title: toc_title,
        depth: toc_depth,
        indent: toc_indent,
      );
    ]
  }
  set heading(numbering: sectionnumbering)
  show heading: it => {
    set text(
      font: h-font,
      weight: 700,
    )
    set block(above: 1.5em, below: 1em)
    it
  }
  // Level 1 (= Title)
  show heading.where(level: 1): it => {
    set align(center)
    set block(below: 1.25em)
    set text(
      size: 18pt,
    )
    upper(it)
  }

  // Level 2 (== Subtitle)
  show heading.where(level: 2): it => {
    set text(size: 1.25em)
    underline[#upper(it)]
  }
  // Level 3 (=== Section)
  show heading.where(level: 3): it => {
    set text(size: 1.5em)
    it
  }
  show heading.where(level: 4): set text(size: 1.3em)
  show heading.where(level: 5): set text(size: 1.1em)
  show heading.where(level: 6): it => {
    set text(size: 1em, fill: rgb("#666666"))
    it
  }
  show heading.where(level: 7): it => {
    set text(
      size: 1em, 
      fill: rgb("#666666"), 
      weight: "regular", 
      style: "italic"
    )
    underline(it)
  }

  show figure.caption: set text(
    size: 0.85em, // 85% of normal text size
    style: "italic", // Make it italic
  )

  show table: set text(
    size: 9pt,
  )
  // 1. THE WRAPPER (Handles Top & Bottom Lines)
  // This wraps every table in a box with heavy top/bottom borders.
  show table: it => block(
    stroke: (
      top: 1pt + black, // Heavy Top Line
      bottom: 1pt + black, // Heavy Bottom Line
    ),
    // We remove the block's internal padding so the lines touch the table
    inset: 0pt,
    it,
  )

  // 2. THE INTERNALS (Handles the Header Line)
  set table(
    inset: 6pt,
    align: horizon,
    stroke: (x, y) => (
      x: none, // No vertical lines
      // KEY FIX: Turn off ALL bottom lines to prevent the "double line" at the end
      bottom: none,
      // Draw separators at the TOP of cells instead
      top: if y == 0 {
        // Row 0 Top: Handled by wrapper (so none here)
        none
      } else if y == 1 {
        // Row 1 Top: This is the line UNDER the header
        1pt + black
      } else {
        // Row 2+ Top: These are the separators between data rows
        0.5pt + gray.lighten(50%)
      },
    ),
  )

  // 2. HEADER ROW SPECIFIC STYLING
  //    Target the first row (y: 0) to make it bold and distinct
  show table.cell.where(y: 0): set text(weight: "bold")

  // Figure configuration with closer spacing and bold labels
  show figure.where(kind: image): it => {
    align(center)[
      #it.body
      #v(-1em)  // Bring caption closer to figure
      #it.caption
    ]
  }

  // Make "Figure 1." bold in captions
  show figure.caption: it => {
    let supplement = if it.has("supplement") { it.supplement } else { "Figure" }
    let number = it.counter.display(it.numbering)
    [*#supplement #number.* #it.body]
  }

  if cols == 1 {
    doc
  } else {
    columns(cols, doc)
  }
}

#set table(
  inset: 6pt,
  stroke: none,
)
