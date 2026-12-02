// everything that changes between audiences lives here.
// to give this workshop to another group: edit this file, recompile.

#let cfg = (
  title:   "agents at the bench",
  speaker: "philip loche",
  team:    "data intelligence, e-conversion",
  footer:  "e-conversion // tum",
  shell:   "philip@e-conversion:~$",
  date:    "2026-12-xx",            // TODO: set the workshop date
  repo:    "github.com/PicoCentauri/agents-at-the-bench",

  // the 90-minute version: drops every slide wrapped in opt[...]
  short:   false,

  // case-study slides in cases/, switch off what does not fit the room
  cases: (
    sim_loop:    true,   // my simulation loop: the easy version of experiment control
    near_misses: true,   // three things that nearly shipped
  ),
)
