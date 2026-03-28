#import "../../utils.typ": wikipedia

#let wiki-bio(name, wiki-sublink, wiki-quote) = {
  box(fill: gray)[
    #wikipedia("https://en.wikipedia.org/wiki/" + (wiki-sublink))[
      #wiki-quote
    ]
  ]
}

#let people = yaml("people.yml")

#for (anchor, data) in people {
  [
    #label(anchor)
    #heading(data.name)

    #wiki-bio(data.name, data.wikipedia, data.quote)
  ]
}
