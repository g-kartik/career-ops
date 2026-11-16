#let resume(
  author: "",
  author-position: left,
  personal-info-position: left,
  location: "",
  email: "",
  github: "",
  linkedin: "",
  phone: "",
  personal-site: "",
  font: "New Computer Modern",
  paper: "a4",
  author-font-size: 20pt,
  font-size: 10.5pt,
  lang: "en",
  body,
) = {
  set document(author: author, title: author)
  set text(
    font: font,
    size: font-size,
    lang: lang,
    ligatures: false
  )
  set page(
    margin: (0.5in),
    paper: paper,
  )
  show heading.where(level: 2): it => [
    #pad(top: 0pt, bottom: -10pt, [#text(weight: "light")[#smallcaps(it.body)]])
    #line(length: 100%, stroke: 1pt)
  ]
  show heading.where(level: 1): it => [
    #set align(author-position)
    #set text(
      weight: "black",
      size: author-font-size,
    )
    #pad(it.body)
  ]
  [= #(author)]

  let contact-item(value, prefix: "", link-type: "") = {
    if value != "" {
      if link-type != "" {
        link(link-type + value)[#value]
      } else {
        value
      }
    }
  }

  // Personal Info
  pad(
    top: 0.25em,
    align(personal-info-position)[
      #{
        let items = (
          contact-item(phone),
          contact-item(location),
          contact-item(email, link-type: "mailto:"),
          contact-item(github, link-type: "https://"),
          contact-item(linkedin, link-type: "https://"),
          contact-item(personal-site, link-type: "https://"),
        )
        items.filter(x => x != none).join("  |  ")
      }
    ],
  )

  // Main body.
  set par(justify: false, leading: 0.5em)
  set list(spacing: 1em)

  body
}

#let subheading(content) = [
  #text(weight: "semibold")[#content]
  #v(-0.5em) // Adjust this negative number to pull the bullets up or down
]
#let label(content) = text(weight: "semibold")[#content]

// Generic two by two component for resume
#let generic-two-by-two(
  top-left: "",
  top-right: "",
  bottom-left: "",
  bottom-right: "",
) = {
  [
    #top-left #h(1fr) #top-right \
    #bottom-left #h(1fr) #bottom-right
  ]
}

// Generic one by two component for resume
#let generic-one-by-two(
  left: "",
  right: "",
) = {
  [
    #left #h(1fr) #right
  ]
}

// Cannot just use normal --- ligature becuase ligatures are disabled for good reasons
#let dates-helper(
  start-date: "",
  end-date: "",
) = {
  if start-date == ""{
    end-date
  }
  else{
    start-date + " " + $dash.en$ + " " + end-date
  }
}

// Section components below
#let edu(
  institution: "",
  degree: "",
  gpa: "",
  location: "",
) = {
    generic-two-by-two(
      top-left: text(weight: "semibold")[#institution],
      top-right: location,
      bottom-left: degree,
    )
}

#let work(
  title: "",
  dates: "",
  company: "",
  location: "",
) = {
  generic-two-by-two(
    top-left: text(weight: "bold")[#company],
    top-right: location,
    bottom-left: title,
    bottom-right: dates,
  )
}
