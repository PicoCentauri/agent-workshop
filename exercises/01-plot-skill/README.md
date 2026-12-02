# 01: a plotting skill

25 minutes, in pairs. At least one working agent per pair.

> **Make one good figure from a raw file. Then teach your agent to make it again.**

## The data

`data/` holds simulated measurements, written the way instruments write them, with
metadata headers and the usual quirks. Nothing in them is real.

| file | what |
| --- | --- |
| `cv_ferrocene.csv` | cyclic voltammetry, 1 mM ferrocene, four scan rates |
| `xrd_TiO2_anatase.xy`, `xrd_TiO2_mixed.xy` | Cu Kα powder patterns, two TiO₂ samples |
| `eis_25C.csv`, `eis_40C.csv`, `eis_60C.csv` | impedance spectra of one cell at three temperatures |

Your own data is better. Use it if you have something on your laptop that you are
allowed to put into the tool you are using.

`make_data.py` regenerates everything (numpy only). You do not need it.

## Steps

1. **Pick one file and get a first figure.** Do not specify much yet. See what you get.
2. **Argue until it is right.** Your group's style: fonts, sizes, colours, units, the
   legend, the reference electrode. Every correction you type is a line in the skill.
3. **Turn the conversation into a skill.** Ask the agent to write it, then read it.
   - *Claude Code:* a folder `~/.claude/skills/<name>/` with a `SKILL.md`, and
     optionally a `.mplstyle` and a helper script. It is picked up in new sessions.
   - *claude.ai / desktop:* the same folder as a zip, uploaded in the settings.
     Your admin may first have to allow custom skills.
4. **Test it on a second file in a fresh session.** Different data type if you dare.
   If you have to correct it again, the skill is not done. Fix the skill, not the plot.

Stretch, if you are fast: turn the figure into an **artifact** (hover for values,
zoom, a slider for the scan rate) and send the link to your partner.

## The skill does not have to be good

A finished example is in [`../../skills/sci-plot`](../../skills/sci-plot). Look at it
*after* you have written your own. Yours encodes your group's taste, not mine.

## Things worth noticing

Write these down, we collect a few at the end.

- what it did to the file before plotting: did it tell you how it read it?
- the first thing it changed in your data without asking
- the correction you had to make twice
- whether the description in `SKILL.md` would actually trigger when you need it
