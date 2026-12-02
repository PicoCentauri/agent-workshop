#import "../theme.typ": *

// two failures from my msca proposal (journal, 3 sep 2026). same shape as the
// near-misses: confident, plausible, and only measurement settled it.

#slide(section: "07. my proposal, this autumn")[
  #v(0.2cm)
  #b([it shrank my figures to win back lines],
    sub: [the template's floor is 8 pt. one figure's text was already at 7.4 when it started; its squeeze took it to 6.6. a later pass caught it by reading the font sizes out of the pdf], size: 14pt)
  #b([its footnote fix compiled, and changed nothing],
    sub: [i said the urls still looked smaller. it measured glyph heights: 8.16 vs 7.25, a ratio of 9/8 exactly. three latex hooks tried, none had any effect], size: 14pt)
  #b([what fixed both: measuring instead of looking],
    sub: [qpdf for font sizes, pdftotext -bbox for glyphs. and a comment in the preamble so the next session does not repeat it], size: 14pt)
  #v(0.4cm)
  #rule()
  #v(0.3cm)
  #note[both looked fine on screen. my eyes caught one, a measurement caught the other.\ the instinct to check is still yours.]
]
