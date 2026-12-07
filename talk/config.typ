// everything that changes between audiences lives here.
// to give this workshop to another group: edit this file, recompile.

#let cfg = (
  title:   "agents at the bench",
  speaker: "philip loche",
  team:    "data intelligence, e-conversion",
  footer:  "e-conversion // tum",
  shell:   "philip@e-conversion:~$",
  date:    "2026-12-15",
  repo:    "github.com/picocentauri/agent-workshop",
  mail:    "philip.loche@tum.de",
  matrix:  "@go59git:tum.de",

  // the 90-minute version: drops every slide wrapped in opt[...]
  short:   false,

  // a break after block 03, in minutes. none: no break slide (the 90-minute version)
  pause:   10,

  // case-study slides in cases/, switch off what does not fit the room
  cases: (
    sim_loop:    true,   // my simulation loop: the easy version of experiment control
    proposal:    true,   // two failures from my msca proposal, autumn 2026
    near_misses: false,  // three things that nearly shipped (data pipelines); on for theory groups
  ),
)
