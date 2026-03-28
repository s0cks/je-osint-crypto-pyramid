#import "@preview/oxifmt:1.0.0": strfmt
#import "@preview/glossy:0.9.0": *

#import "utils.typ": *

#set page(paper: "us-letter", numbering: "1")
#set heading(numbering: "1.1")
#set text(
  size: 12pt,
)
#set quote(block: true)

#show link: set text(fill: blue.darken(60%))

#show: init-glossary.with(yaml("glossary.yml"))

#show heading.where(level: 1): it => {
  pagebreak(weak: true) 
  set align(center)
  it
}

#show ref: it => {
  let el = it.element
  // Check if the referenced element is a heading
  if el != none and el.func() == heading {
    // If it is, create a link to its location using only its body as the text
    link(el.location(), el.body)
  } else {
    // Otherwise, use the default display for other types of references
    it
  }
}

#include "sections/title.typ"

#pagebreak()
#include "/sections/beginning-quote.typ"

#pagebreak()
#include "/sections/abstract.typ"

#outline(indent: auto)

= Introduction

#include "/sections/introduction.typ"

= A Timeline of Events

#include "/sections/timeline.typ"

= More to Come

There is more to come, stay tuned. This is just the beginning.

#efta-list()

#glossary(
  sort: true,
  show-all: true,
)

#people-list(yaml("people.yml"))

= Credits

#include "sections/credits.typ"
