#import "../template.typ": part-counter

= Contents

// Parts and chapters in bold with their page; sections indented below.
#show outline.entry: it => {
  let element = it.element
  if element.level == 2 { return it }
  let number = if element.supplement == [Part] {
    numbering("I", ..part-counter.at(element.location()))
  } else { it.prefix() }
  let page = if number != none { it.page() }
  let entry = link(element.location(), it.indented(number, [
    #strong(it.body()) #box(width: 1fr, it.fill) #page
  ]))
  // Extra space above each part.
  if element.supplement == [Part] { block(above: 1.2em, entry) } else { entry }
}
#outline(title: none, depth: 2, indent: 1.1em)
