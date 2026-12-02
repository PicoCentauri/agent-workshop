// everything that changes between audiences lives here.
// to give this workshop to another group: edit this file, recompile.

#let cfg = (
  title:   "agents at the bench",
  speaker: "philip loche",
  team:    "data intelligence, e-conversion",
  footer:  "e-conversion // tum",
  shell:   "philip@e-conversion:~$",
  date:    "2026-12-08",
  repo:    "github.com/PicoCentauri/agent-workshop",
  mail:    "<your mail>",         // TODO: on the thanks slide
  matrix:  "<@you:matrix.org>",   // TODO: on the thanks slide

  // the 90-minute version: drops every slide wrapped in opt[...]
  short:   false,

  // case-study slides in cases/, switch off what does not fit the room
  cases: (
    sim_loop:    true,   // my simulation loop: the easy version of experiment control
    proposal:    true,   // two failures from my msca proposal, autumn 2026
    near_misses: false,  // three things that nearly shipped (data pipelines); on for theory groups
  ),
)
