// Mark a term where it is discussed: #index("Term"), or
// #index("Root", "subterm") for a nested entry.
#import "@preview/in-dexter:0.7.2": make-index

// The index uses the full page width: no margin notes here.
#set page(margin: (x: 2.4cm, y: 2.5cm))

= Index

#let entries = {
  set text(size: 9pt)
  set par(justify: false, first-line-indent: 0pt, leading: 0.9em, spacing: 0.9em)
  make-index(
    title: none,
    entry-casing: key => key,
    surround: body => body,
    section-title: (letter, _) => block(above: 1.2em, below: 0.6em, strong(letter)),
  )
}

// Typst does not balance columns by itself. If the index fits on one page,
// give both columns the same height; otherwise let them flow.
#layout(size => {
  let gutter = 1cm
  let height = measure(block(width: (size.width - gutter) / 2, entries)).height
  let balanced = height / 2 + 2em.to-absolute()
  if balanced < size.height {
    block(height: balanced, columns(2, gutter: gutter, entries))
  } else {
    columns(2, gutter: gutter, entries)
  }
})
