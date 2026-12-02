# CLAUDE.md: <project>, <your name>

<!-- A starting point for an experimental project. Delete what does not apply,
     and add a line every time you correct the agent twice about the same thing. -->

## What this is

<one paragraph: sample system, technique(s), the question this project answers>

## Ground truth and where it lives

- `raw/`: instrument exports, exactly as written by the instrument. **Read-only.**
- `notebook`: eLabFTW experiment <id/link> is the record of what was done.
- `analysis/`: scripts, in run order. Results and figures are generated, not edited.

## Rules

- Raw instrument files are read-only. Never edit, rename or "clean" them in place.
  Write derived data to `results/`.
- Every number in a figure, table or text traces back to a raw file. Say which.
- Units in every column name and every axis label. Potentials always with the
  reference electrode.
- Never smooth, baseline-correct, normalise, crop or drop points without saying so
  in the output and in a code comment. Report removed points with position and value.
- Unsure what a column, flag or unit means? Ask. Do not guess from the header.
- Distinguish measured / computed / assumed / recalled, inline.
- Never invent literature values, references or instrument settings. Mark
  "unverified" and ask.
- Do not touch: <files or folders that are mine, e.g. the manuscript .tex, .bib>.

## How I like to work

- Plan first for anything longer than a few steps; I read the plan before you start.
- At the end of a session: `/journal`.
- Before I hand this over: `/handover`.
