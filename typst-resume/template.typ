// Minimalist Black & White Resume Template
// Replicating the clean structure of the career-ops HTML CV without unnecessary formatting.

#let resume(
  name: "",
  title: "",
  email: "",
  linkedin: "",
  location: "",
  phone: "",
  github: "",
  paper: "a4",
  font: ("Liberation Sans", "DejaVu Sans", "Lato"),
  body,
) = {
  // Page setup
  set page(
    paper: paper,
    margin: (x: 0.5in, top: 0.45in, bottom: 0.45in),
  )

  // Typography & Paragraphs
  set text(
    font: font,
    size: 9pt,
    fill: luma(20),
    spacing: 100%,
    lang: "en",
  )

  set par(
    leading: 0.5em,
    justify: false,
  )

  // List formatting
  set list(
    indent: 0pt,
    body-indent: 5pt,
    spacing: 4.5pt,
    marker: [•],
  )

  // --- Header ---
  v(-6pt)
  align(left)[
    #text(size: 19pt, weight: "bold", fill: luma(0))[#name]
    
    #if title != "" [
      #v(1.5pt)
      #text(size: 10pt, weight: "medium", fill: luma(60))[#upper(title)]
    ]
    
    #v(3pt)
    #line(length: 100%, stroke: 0.7pt + luma(180))
    #v(1.5pt)
    
    #text(size: 8.5pt, fill: luma(70))[
      #{
        let items = ()
        if email != "" { items.push(link("mailto:" + email)[#text(fill: luma(70))[#email]]) }
        if linkedin != "" {
          let display = linkedin.replace("https://", "").replace("http://", "")
          items.push(link("https://" + display)[#text(fill: luma(70))[#display]])
        }
        if github != "" {
          let display = github.replace("https://", "").replace("http://", "")
          items.push(link("https://" + display)[#text(fill: luma(70))[#display]])
        }
        if phone != "" { items.push(phone) }
        if location != "" { items.push(location) }
        items.join([ #text(fill: luma(180))[ | ] ])
      }
    ]
  ]
  
  v(3pt)

  body
}

// --- Section Header ---
#let section(title) = {
  v(7.5pt)
  text(size: 9.5pt, weight: "bold", fill: luma(0))[#upper(title)]
  v(-4pt)
  line(length: 100%, stroke: 0.6pt + luma(190))
  v(3pt)
}

// --- Competencies Tags (Clean border, black & white) ---
#let competencies(tags) = {
  v(1pt)
  tags.map(tag => box(
    stroke: 0.5pt + luma(170),
    radius: 2pt,
    inset: (x: 5pt, y: 3pt),
    baseline: 0%,
    [#text(size: 7.8pt, weight: "medium", fill: luma(30))[#tag]]
  )).join([#h(4pt)])
  v(1pt)
}

// --- Work Experience Entry ---
#let job(
  company: "",
  role: "",
  location: "",
  dates: "",
  body,
) = {
  v(3pt)
  grid(
    columns: (1fr, auto),
    align: (left, right),
    [
      #text(weight: "bold", size: 9.5pt, fill: luma(10))[#company]
    ],
    [
      #text(size: 8.5pt, fill: luma(90))[#dates]
    ]
  )
  v(-3.5pt)
  grid(
    columns: (1fr, auto),
    align: (left, right),
    [
      #text(weight: "semibold", size: 8.8pt, fill: luma(40))[#role]
    ],
    [
      #if location != "" [
        #text(size: 8.2pt, fill: luma(100))[#location]
      ]
    ]
  )
  v(1.5pt)
  body
  v(2pt)
}

// --- Education Entry ---
#let edu(
  degree: "",
  institution: "",
  location: "",
  year: "",
) = {
  v(2pt)
  grid(
    columns: (1fr, auto),
    align: (left, right),
    [
      #text(weight: "semibold", size: 8.8pt, fill: luma(20))[#degree]
      #if institution != "" [
        #h(4pt) — #h(4pt) #text(fill: luma(60))[#institution]
      ]
    ],
    [
      #if year != "" [
        #text(size: 8.5pt, fill: luma(90))[#year]
      ]
    ]
  )
  if location != "" {
    v(-3pt)
    text(size: 8.2pt, fill: luma(100))[#location]
  }
  v(1pt)
}

// --- Skills Line ---
#let skill-item(category, items) = {
  v(1.5pt)
  [#text(weight: "semibold", size: 8.8pt, fill: luma(20))[#category: ] #text(size: 8.8pt, fill: luma(50))[#items]]
}
