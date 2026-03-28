#import "@preview/oxifmt:1.0.0": strfmt

#let eftas = state("eftas", ())

#let jmail-link(efta) = {
  eftas.update(current => {
    current.push(efta)
    current
  })
  link("https://jmail.world/thread/" + efta + "?view=inbox")[#efta]
}

#let jmail-quote(efta, body) = {
  quote(attribution: [#jmail-link(efta)], body)
}

#let efta-list() = {
  heading()[EFTAs]

  context {
    let final-eftas = eftas.get()
        .sorted()
        .dedup()
        .map(efta => {
          jmail-link(efta)
        })

    columns(3)[
      #list(..final-eftas)
    ]
  }
}

#let usd(amt) = {
  set text(
    weight: "bold",
    fill: black,
  )

  strfmt("${}", str(calc.round(amt, digits: 2)), fmt-thousands-separator: ",")
}

#let btc(amt) = {
  set text(
    weight: "bold",
    fill: black,
  )

  strfmt("{} 󰠓", str(calc.round(amt, digits: 0)), fmt-thousands-separator: ",")
}

#let wikipedia(url, body) = {
  set text(style: "italic")
  quote(attribution: [#link(url)[Wikipedia]])[
    ``#text(body)``
  ]
}

#let news-article(url, title, source, date, body) = {
  set text(style: "italic")
  quote(attribution: [#link(url)[#title] - #source, #date])[
    ``#text(body)``
  ]
}

#let elipses-separator() = {
  text(weight: "bold")[
    .....
  ]
}

#let email-subquote(sender, body) = {
  set text(
    fill: black,
    style: "italic",
  )
  text(weight: "bold")[
    #sender
  ]

  text[
    :``#body``
  ]
}

#let people-list(people) = {
  heading()[People]

  let wiki-bio(bio) = {
    wikipedia("https://en.wikipedia.org/wiki/" + (bio.wikipedia))[
      #bio.quote
    ]
  }

  for (anchor, person) in people {
    [
      #heading(level: 2, numbering: none, outlined: false)[#person.name]
      #label(anchor)

      #wiki-bio(person)
    ]
  }
}

