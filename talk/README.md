# talk

```bash
typst compile slides.typ          # -> slides.pdf
```

| file | what |
| --- | --- |
| `config.typ` | everything audience-specific: title, team, date, repo, `short`, the break, which case studies |
| `theme.typ` | the look: colours, `slide`, `b`, `excerpt`, `prompt`, `task`, `divider`, `pause`, `demo`, `dialogue`, ... |
| `slides.typ` | the deck, in blocks 00–07 |
| `cases/` | swappable case-study slides (my simulation loop, my proposal, three near-misses) |
| `img/` | two memes, the github and gitlab marks (simple icons, CC0), and da vinci's vitruvian man (public domain, via wikimedia commons) |

`short: true` in `config.typ` removes every slide wrapped in `opt[...]` for the
90-minute version, and `mins(long, short)` in `slides.typ` switches the minutes on the task slides; set `pause: none` there too, or the break slide stays. A case study is switched off with `cases: (sim_loop: false, ...)`.

`#slide(section: "...", refs: (12, 15))[...]` prints "refs" and the numbers of entries in
`../resources.md` in the footer, next to the page number. When you add or reorder entries there,
update the `refs:` on the slides and the numbers on the further-reading slide.

To add an audience-specific example, put it in `cases/<name>.typ` (start the file
with `#import "../theme.typ": *`), add a switch to `config.typ`, and include it in
`slides.typ` with `#if cfg.cases.<name> { include "cases/<name>.typ" }`.
