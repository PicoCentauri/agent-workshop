#import "../theme.typ": *

// three near-misses from my own projects, all the same shape.

#slide(section: "07. three that nearly shipped")[
  #v(0.25cm)
  #b([`rsync ... | tail -20` said success],
    sub: [a pipe returns the exit code of the last command. the vpn had dropped mid-transfer. md5sum disagreed, after a full training round], size: 14pt)
  #b([the first file that parsed was a stale copy],
    sub: [duplicated unchanged into 21 folders. it diffed two of them before trusting either, then checked all 1050 against the logs], size: 14pt)
  #b([a paper said "constrained near zero field"],
    sub: [grepping the released data: exactly 0.0 0.0 0.0 in every frame], size: 14pt)
  #v(0.5cm)
  #rule()
  #v(0.35cm)
  #note[a stale file, a broken pipe and a nature-family paper, held to the same standard of proof.\ it has no instinct that any of them deserves more trust. that instinct is yours.]
]
