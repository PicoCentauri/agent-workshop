---
name: clean-export
description: Use when reading a raw export from <INSTRUMENT> (files named <PATTERN>) before any analysis or plotting. Explains the file format, units and known quirks of our exports.
---

# Reading <INSTRUMENT> exports

<!-- An example skeleton. Replace the placeholders, delete what does not apply.
     A skill is a how-to for the agent. If people should learn this too, write
     the tutorial on the wiki and link it here instead of duplicating it. -->

Tutorial for people: <link to the wiki page>

## Format

- Header: <n> metadata lines, then column names.
- Separator / decimal: <";" and decimal commas>.
- Units: <current in mA, potential vs. Ag/AgCl>.

## Known quirks

- <e.g. the first cycle is conditioning: keep it, but do not use it for analysis>
- <e.g. a timestamp column that resets at midnight>

## Rules

- Raw files are read-only. Write derived data to `results/`.
- Report how you read the file (header lines, separator, units) before analysing.
- Never drop, smooth or correct points without saying so.
