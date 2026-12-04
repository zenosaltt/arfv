// The book's page layout and typography.
//
// main.typ applies it once with `#show: book`. Chapters never import this
// file: they import lib.typ, which holds the helpers used while writing.
//
// Heading levels:
//   #part[Title]  part page (Roman numeral, not a heading level of its own)
//   = Title       chapter (1, 2, ...), always starts on an odd page
//   == Title      section (1.1, 1.2, ...)
//   === Title     subsection (unnumbered)

#import "@preview/marginalia:0.3.1" as marginalia
#import "@preview/algorithmic:1.0.7" as algorithmic

// ---------------------------------------------------------------------------
// Colors and sizes (lib.typ uses them too)

#let ink = rgb("25344a") // body text, titles, rules
#let text-size = 8pt
#let caption-size = 7.25pt
#let rule-thickness = 0.55pt

// A4 page with a wide right margin for notes and marginal figures.
#let page-margin = (left: 2cm, right: 7cm, top: 2.5cm, bottom: 2.5cm)
#let note-width = 5.85cm
#let note-gap = 0.6cm

// ---------------------------------------------------------------------------
// Numbering

#let part-counter = counter("part")

// Figures, tables, algorithms and equations are numbered within the chapter:
// Fig. 2.3 is the third figure of chapter 2.
#let in-chapter(pattern) = n => numbering(
  pattern,
  counter(heading).get().first(),
  n,
)

// Chapters and sections are numbered; subsections are not.
#let heading-numbering(..n) = if n.pos().len() <= 2 {
  numbering("1.1", ..n)
}

// ---------------------------------------------------------------------------
// Page breaks

// Start a new page, and add one more if needed so that the next content
// starts on an odd page. The marker lets the footer recognize the pages
// left blank in between.
#let odd-page-break() = {
  [#metadata(none) <odd-page-break>]
  pagebreak(weak: true, to: "odd")
}

#let is-blank-page(page) = query(<odd-page-break>).any(marker => {
  let next = query(heading.where(level: 1).after(marker.location()))
    .first(default: none)
  (
    next != none
      and marker.location().page() < page
      and page < next.location().page()
  )
})

#let page-footer = context {
  set align(center)
  if is-blank-page(here().page()) {
    text(size: 6.5pt, style: "italic", fill: gray)[intentionally left blank]
  } else {
    counter(page).display()
  }
}

// ---------------------------------------------------------------------------
// Heading styles

// Part page, e.g. "PART II / Formal Verification".
#let show-part(it) = {
  odd-page-break()
  set par(first-line-indent: 0pt)
  v(6cm)
  text(size: 8.5pt, weight: "bold")[PART #part-counter.display("I")]
  v(0.5cm)
  block(text(size: 24pt, weight: "bold", it.body))
}

// Chapter opening: number, title, and a rule.
#let show-chapter(it) = {
  odd-page-break()
  // Each chapter numbers its figures, tables and equations from 1.
  counter(figure.where(kind: image)).update(0)
  counter(figure.where(kind: table)).update(0)
  counter(figure.where(kind: "algorithm")).update(0)
  counter(math.equation).update(0)
  set par(first-line-indent: 0pt)
  block(below: 0pt, {
    text(size: 9pt, weight: "bold")[CHAPTER #counter(heading).display("1")]
    v(1.3cm)
    text(size: 16pt, weight: "bold", style: "italic", it.body)
    v(0.4cm)
    line(length: 100%, stroke: rule-thickness + ink)
  })
}

// Unnumbered titles: Preface, Contents, References, Index, ...
#let show-unnumbered-title(it) = {
  pagebreak(weak: true)
  block(below: 1cm, text(size: 19.5pt, weight: "bold", it.body))
}

// ---------------------------------------------------------------------------
// Captions

#let show-caption(it) = {
  set text(size: caption-size, fill: black)
  set align(if it.kind == table { center } else { left })
  [*#it.supplement #context it.counter.display(it.numbering):* #it.body]
}

// ---------------------------------------------------------------------------
// The whole book

#let book(body) = {
  set page(paper: "a4", margin: page-margin, footer: page-footer)
  set text(font: "New Computer Modern", size: text-size, lang: "en", fill: ink)

  // Classic book paragraphs: no blank line between paragraphs, and every
  // paragraph but the first after a heading, figure or list is indented.
  set par(justify: true, leading: 0.68em, spacing: 0.68em, first-line-indent: 1.3em)

  set list(indent: 1.3em)
  set enum(indent: 1.3em)
  show list: set block(above: 0.8em, below: 0.8em)
  show enum: set block(above: 0.8em, below: 0.8em)
  set footnote.entry(separator: line(length: 30%, stroke: rule-thickness))

  // Headings
  set heading(numbering: heading-numbering)
  show heading: set par(justify: false)
  show heading.where(level: 1): it => {
    if it.supplement == [Part] { show-part(it) }
    else if it.numbering == none { show-unnumbered-title(it) }
    else { show-chapter(it) }
  }
  show heading.where(level: 2): it => block(
    above: 0.7cm,
    below: 0.25cm,
    text(size: 10.5pt, weight: "bold")[#counter(heading).display() #it.body],
  )
  show heading.where(level: 3): it => block(
    above: 0.5cm,
    below: 0.25cm,
    text(size: text-size, weight: "bold", it.body),
  )

  // The wide right margin holds notes and marginal figures.
  show: marginalia.setup.with(
    inner: (far: page-margin.left, width: 0cm, sep: 0cm),
    outer: (far: 0.55cm, width: note-width, sep: note-gap),
    top: page-margin.top,
    bottom: page-margin.bottom,
    book: false,
    clearance: 0.5cm,
  )

  // Figures, tables and algorithms
  show figure: set block(above: 0.5cm, below: 0.5cm)
  set figure(numbering: in-chapter("1.1"))
  show figure.where(kind: image): set figure(supplement: [Fig.])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption.where(kind: image): show-caption
  show figure.caption.where(kind: table): show-caption
  show: algorithmic.style-algorithm.with(
    hlines: (grid.hline(stroke: rule-thickness),) * 3,
  )

  // Equations: only labeled display equations get a number, so that
  // numbers appear exactly where the text refers to them.
  show math.equation.where(block: true): set block(above: 0.5cm, below: 0.5cm)
  show: body => context {
    let labels = query(math.equation.where(block: true))
      .filter(eq => eq.has("label"))
      .map(eq => eq.label)
      .dedup()
    if labels.len() == 0 { return body }
    show selector.or(..labels): set math.equation(
      numbering: in-chapter("(1.1)"),
    )
    body
  }

  body
}

// A part page, called in main.typ before the part's first chapter.
#let part(title) = {
  part-counter.step()
  heading(level: 1, numbering: none, supplement: [Part], title)
}
