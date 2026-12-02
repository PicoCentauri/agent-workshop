// theme for the "agents in the lab" family of talks.
// dark, monospace, lowercase. extracted from the 2026-08 ai4ms deck.

#let bg     = rgb("#1e1a17")
#let fg     = rgb("#f7f7f5")
#let accent = rgb("#e8c2ab")
#let muted  = rgb("#8a8278")
#let dim    = rgb("#5f5952")
#let panel  = rgb("#26221e")

// ── page setup: `#show: setup.with(cfg)` ─────────────────────────────

#let setup(cfg, body) = {
  set document(title: cfg.title, author: cfg.speaker)
  set page(
    paper: "presentation-16-9",
    fill: bg,
    margin: (x: 2.0cm, top: 1.4cm, bottom: 1.2cm),
    footer: context {
      set text(size: 8pt, fill: dim)
      grid(
        columns: (1fr, 1fr),
        align(left)[#cfg.footer],
        align(right)[
          #let n = counter(page).get().at(0)
          #let m = counter(page).final().at(0)
          #let pad(k) = if k < 10 { "0" + str(k) } else { str(k) }
          #pad(n)/#pad(m)
        ],
      )
    },
  )
  set text(font: "JetBrains Mono", size: 15pt, fill: fg, lang: "en")
  set par(leading: 0.75em, justify: false)
  body
}

// ── building blocks ──────────────────────────────────────────────────

#let head(section) = {
  text(size: 10pt, fill: muted)[#section]
  v(-0.5em)
  line(length: 100%, stroke: 0.5pt + dim)
  v(0.7em)
}

#let slide(section: none, body) = {
  pagebreak(weak: true)
  if section != none { head(section) }
  body
}

// a bullet with an optional muted subline
#let b(main, sub: none, size: 15pt) = {
  grid(
    columns: (1.2em, 1fr),
    gutter: 0pt,
    text(fill: accent, size: size)[▸],
    {
      text(size: size)[#main]
      if sub != none {
        linebreak()
        text(size: size * 0.72, fill: muted)[#sub]
      }
    },
  )
  v(0.5em)
}

#let cmd(body) = text(fill: accent)[> #body]

#let note(body, size: 12.5pt) = text(size: size, fill: muted)[#body]

#let rule() = {
  line(length: 100%, stroke: 0.5pt + dim)
}

// a file excerpt in a dark panel
#let excerpt(file, size: 11.5pt, ..lines) = {
  block(
    fill: panel,
    inset: (x: 14pt, y: 11pt),
    radius: 2pt,
    width: 100%,
    {
      text(size: 9pt, fill: muted)[#file]
      v(0.45em)
      set text(size: size)
      for l in lines.pos() {
        block(above: 0.35em, below: 0.35em)[#l]
      }
    },
  )
}

// a prompt in a panel, accent coloured
#let prompt(body, size: 13pt) = block(
  fill: panel, inset: (x: 14pt, y: 12pt), radius: 2pt, width: 100%,
)[#text(size: size, fill: accent)[#body]]

// a two-column key/value table in a panel
#let table-panel(keyw: 7.6em, size: 11.5pt, ..rows) = block(
  fill: panel, inset: (x: 13pt, y: 11pt), radius: 2pt, width: 100%,
)[
  #set text(size: size)
  #grid(columns: (keyw, 1fr), row-gutter: 0.62em, column-gutter: 0.6em, ..rows.pos())
]

// a "what i actually did" slide: the prompt, then the outcomes
#let story(section, p, ..points) = {
  slide(section: section)[
    #v(0.1cm)
    #prompt(p, size: 12.5pt)
    #v(0.45cm)
    #for x in points.pos() {
      b(x, size: 13pt)
    }
  ]
}

#let big(body) = text(size: 22pt, fill: accent)[#body]

// a slide that hands the room over: what to do, how long, how it ends
#let task(section, brief, ..points, ends: none) = {
  slide(section: section)[
    #v(0.15cm)
    #prompt(brief, size: 13.5pt)
    #v(0.45cm)
    #for x in points.pos() { x }
    #if ends != none {
      v(0.2cm)
      note(ends, size: 12pt)
    }
  ]
}

// ── speech bubbles: student on the left, prof on the right ───────────

#let bubble(body, col) = block(
  fill: panel,
  stroke: 1.3pt + col,
  radius: 7pt,
  inset: (x: 12pt, y: 8pt),
  text(size: 14pt)[#body],
)

#let dialogue(..rows, avatar: 1.05cm, gap: 0.28cm) = {
  set block(spacing: gap)
  for row in rows.pos() {
    let (who, said) = row
    if who == "student" {
      grid(
        columns: (avatar + 0.2cm, auto, 1fr),
        column-gutter: 0.3cm,
        align: horizon,
        image("img/student.png", height: avatar), bubble(said, fg), [],
      )
    } else {
      grid(
        columns: (1fr, auto, avatar + 0.2cm),
        column-gutter: 0.3cm,
        align: horizon,
        [], bubble(said, accent), image("img/prof.png", height: avatar),
      )
    }
  }
}

// ── the meme sparkle, drawn as vectors so it stays crisp ─────────────
// measured off the source image: 12 spikes, colour #da7855.

#let sparkle(r, spikes: 12, phase: 27deg, col: rgb("#da7855")) = {
  let t = r * 0.16
  let l = r - t / 2
  box(width: 2 * r, height: 2 * r)[
    #for i in range(spikes) {
      let a = phase + i * (360deg / spikes)
      place(
        top + left,
        dx: r, dy: r,
        line(length: l, angle: a, stroke: (paint: col, thickness: t, cap: "round")),
      )
    }
  ]
}
