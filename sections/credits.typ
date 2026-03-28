#let reddit-user(name, user-link: none) = {
  let reddit-link = "https://www.reddit.com/user/" + (
    if user-link != none {
      user-link
    } else {
      name
    })
  link(reddit-link)[u/#name]
}

#align(center)[
  I would like to thank the following people for helping, discussing, etc:

  #[
    #set list(marker: none)

    #columns(3)[
      - #reddit-user("Shizzilx")
    ]
  ]

  #align(bottom)[
    #link("https://typst.app/")[Typst] has been used to create the document, along w/ the following typst universe plugins:

    #[
      #set list(marker: none)
        - #link("https://typst.app/universe/package/glossy/")[glossy]
    ]

    #linebreak()

    This document's source code can be found at the following GitHub repository:

    #link("https://github.com/s0cks/je-osint-crypto-pyramid")[s0cks/je-osint-crypto-pyramid]
  ]
]
