# Resume Template — Plain-English Guide to the Typst Syntax

This file explains every Typst concept used in `template.typ` in simple, everyday language. No prior knowledge of Typst is required.

---

## What is Typst?

Typst is a modern document-writing language (like LaTeX, but friendlier). You write plain text with special `#` commands to control how the document looks, and Typst turns it into a polished PDF.

---

## 1. `#let` — Defining a Reusable Thing

```typst
#let resume(...) = { ... }
```

`#let` is how you **name and save something** so you can use it later — just like defining a function in Python or JavaScript.

- The name here is `resume`.
- Everything inside `{ ... }` is what happens when you *call* `resume(...)` in your document.
- The `= { ... }` part means "this name equals this block of code".

You'll see `#let` used for every component: `resume`, `subheading`, `label`, `work`, `edu`, etc.

---

## 2. Named Parameters with Default Values

```typst
#let resume(
  author: "",
  font: "New Computer Modern",
  font-size: 10.5pt,
  ...
  body,
) = { ... }
```

Inside the parentheses are the **inputs** the function accepts:

| Syntax | Meaning |
|--------|---------|
| `author: ""` | A named input called `author`, defaulting to an empty string if not provided |
| `font-size: 10.5pt` | Defaults to 10.5 points if you don't pass a size |
| `body` | A special positional input — this captures everything written *inside* `#resume[...]` |

When you use the template, you only have to provide the values you actually want to change; everything else falls back to the defaults.

---

## 3. `set` — Changing the Default Style

```typst
set text(font: font, size: font-size, lang: lang, ligatures: false)
set page(margin: (0.5in), paper: paper)
set par(justify: false, leading: 0.5em)
set list(spacing: 1em)
```

`set` is Typst's way of saying **"from this point on, use these settings"**. It's like changing the defaults in Word's paragraph or font dialog, but in code.

- `set text(...)` — controls the font, size, language, and whether ligatures (fancy joined letters) are on.
- `set page(...)` — controls page size and margins.
- `set par(...)` — controls paragraph behaviour: `leading` is the gap between lines.
- `set list(...)` — controls bullet-list spacing.

---

## 4. `show` — Redefining How Something Looks

```typst
show heading.where(level: 2): it => [
  #pad(top: 0pt, bottom: -10pt, [#text(weight: "light")[#smallcaps(it.body)]])
  #line(length: 100%, stroke: 1pt)
]
```

`show` is a **style rule**. It says: *"whenever Typst encounters this kind of element, render it like THIS instead of the default"*.

- `heading.where(level: 2)` — targets only level-2 headings (written as `==` in a Typst document).
- `it => [ ... ]` — `it` is the heading that was matched; the arrow `=>` means "turn it into this".
- Inside the rule, the heading is shown in small caps with light weight, and a full-width horizontal line is drawn underneath it.
- Level-1 headings (`= ...`) are similarly restyled: centred (or left-aligned), very bold, and large — used for the author's name.

---

## 5. Content Blocks `[ ... ]` vs Code Blocks `{ ... }`

| Block | Purpose |
|-------|---------|
| `[ ... ]` | **Content block** — contains text and formatting that will appear in the document |
| `{ ... }` | **Code block** — contains logic (variables, conditions, function calls) |

You'll often see them mixed. For example:

```typst
[= #(author)]
```

This is a content block that creates a level-1 heading (`=`) and fills it with the value of the `author` variable.

---

## 6. `#` Inside Content — Dropping into Code

Anywhere inside `[ ... ]`, a `#` lets you **run a snippet of code** inline:

```typst
[#text(weight: "semibold")[#content]]
```

- `#text(weight: "semibold")` — calls the `text` function.
- `[#content]` — passes the variable `content` as the body of that text.

Think of `#` as an escape hatch: "stop treating this as plain text and evaluate it as code".

---

## 7. `h(1fr)` and `v(...)` — Spacing Helpers

```typst
#top-left #h(1fr) #top-right
```

- `h(1fr)` — **horizontal space** that stretches to fill all available room. This is how left-side text and right-side text end up on opposite ends of the same line (like a table with two columns, but simpler).
- `v(-0.5em)` — **vertical space**. A negative value *pulls* the next element upward, reducing the gap.

`em` is a relative unit equal to the current font size (so `0.5em` = half the font size).

---

## 8. `pad(...)` — Adding Padding

```typst
pad(top: 0.25em, align(...)[...])
```

`pad` adds **empty space around** whatever is inside it — like CSS `padding`. You can control each side independently (`top`, `bottom`, `left`, `right`).

---

## 9. `align(...)` — Positioning Content

```typst
align(personal-info-position)[...]
```

`align` positions its content horizontally: `left`, `center`, or `right`. Here the alignment is controlled by the `personal-info-position` parameter passed into the template.

---

## 10. `link(...)` — Clickable Hyperlinks

```typst
link(link-type + value)[#value]
```

`link(url)[visible text]` creates a **clickable hyperlink** in the PDF.

- `link-type + value` builds the full URL by concatenating strings, e.g. `"mailto:" + "you@example.com"` → `mailto:you@example.com`.
- `[#value]` is what the reader sees and clicks on.

---

## 11. `if` / `else` — Conditional Logic

```typst
if value != "" {
  if link-type != "" {
    link(link-type + value)[#value]
  } else {
    value
  }
}
```

Standard conditional branching:

- If the value is not an empty string, show it.
- If a `link-type` is also provided, wrap it in a hyperlink; otherwise just display the plain text.
- If the value *is* empty, nothing is shown at all (the contact field is simply omitted).

---

## 12. Arrays, `filter`, and `join`

```typst
let items = (
  contact-item(phone),
  contact-item(email, link-type: "mailto:"),
  ...
)
items.filter(x => x != none).join("  |  ")
```

- `( ... )` with commas is a **list (array)** of items.
- `.filter(x => x != none)` — removes any item that is `none` (i.e. fields left empty). The `x => x != none` part is a tiny anonymous function: "for each item `x`, keep it only if it's not `none`".
- `.join("  |  ")` — glues the remaining items together into a single line, separated by ` | `.

Result: only the contact details you actually filled in appear, neatly separated by pipes.

---

## 13. `smallcaps(...)` — Small Capitals

```typst
#smallcaps(it.body)
```

Renders the text in **small capitals** — uppercase letters sized like lowercase ones. Used here for section headings (level-2).

---

## 14. `line(length: 100%, stroke: 1pt)` — Drawing a Horizontal Rule

```typst
#line(length: 100%, stroke: 1pt)
```

Draws a **horizontal line** across the full width of the page, 1 point thick. Used as a visual divider under each section heading.

---

## 15. `$dash.en$` — Math Mode for a Special Character

```typst
start-date + " " + $dash.en$ + " " + end-date
```

`$...$` switches into **math mode**, where you can use named symbols. `dash.en` is an en-dash (–). Ligatures are disabled in this template (for good typographic reasons), so the normal `---` shortcut won't work — this is the workaround.

---

## 16. `\\` — Manual Line Break Inside Content

```typst
#top-left #h(1fr) #top-right \
#bottom-left #h(1fr) #bottom-right
```

A single backslash `\` at the end of a line forces a **line break** at that exact point. This is how the two-row layout (company name + date on top, title + location on bottom) is achieved without a table.

---

## Summary of Components

| Function | What it renders |
|----------|----------------|
| `resume(...)` | The whole document wrapper — sets fonts, page, headings, and name |
| `subheading(content)` | A bold label above a bullet list, pulled slightly closer to the list |
| `label(content)` | Inline bold text, for highlighting a word or phrase |
| `generic-two-by-two(...)` | A two-row block with left & right content on each row |
| `generic-one-by-two(...)` | A single row with left & right content |
| `dates-helper(...)` | Formats "Start – End" date ranges, or just "End" if no start date |
| `edu(...)` | An education entry (institution, degree, location) |
| `work(...)` | A work experience entry (company, title, dates, location) |
