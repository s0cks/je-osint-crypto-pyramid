
#let reddit-user(name, user-link: none) = {
  let reddit-link = "https://www.reddit.com/user/" + (
    if user-link != none {
      user-link
    } else {
      name
    })
  link(reddit-link)[u/#name]
}

#align(center + horizon)[
  #text(size: 24pt, weight: "bold")[The Crypto Pyramid v0.1.0] \
  #v(2em)
  #text(size: 16pt)[by #reddit-user("Honest_Medium_2872/")] \
  #v(8em)
  2026
]

