---
name: sci-plot
description: Use whenever making, fixing or restyling a figure from experimental or simulation data for a paper, thesis, talk or group meeting (matplotlib), including cyclic voltammograms, XRD patterns, impedance (Nyquist/Bode) plots, spectra and time series. Applies the group's house style and the rules below.
---

# sci-plot: figures the way our group wants them

This file is the conversation with the prof, written down once. Every rule here
was a correction someone received at least twice.

Files next to this one:

- `house.mplstyle`: sizes, fonts, ticks, colours. Load with `plot_helpers.use_style()`.
- `plot_helpers.py`: `load_table()` (reads messy instrument exports and *says* what
  it detected), `label()`, `save()`, `SINGLE`/`DOUBLE` widths, `OKABE_ITO` colours.

## Before plotting

1. **Look at the raw file first.** Print the header lines and the first rows. Report
   delimiter, decimal separator, units and sign conventions you found. If a column's
   meaning or unit is unclear, ask; do not guess from the name.
2. **Raw files are read-only.** Never edit, rename or "fix" them in place. Write
   figures and any derived data to `figures/` (or where the user says).
3. **Convert units explicitly** in code with a comment (e.g. `# mA -> uA`). Plot in
   the units a reader expects (µA for a CV on a 3 mm disk, not 0.00003 A).

## The rules

- Axis labels: `quantity / unit`, symbols in italics where conventional
  (`$E$ / V vs Ag/AgCl`, `$I$ / µA`, `2θ / °`, `$Z'$ / Ω`). Always state the
  reference electrode for potentials.
- Colours: Okabe-Ito for categories (the style's default cycle). Never red next to green.
  Colours with a meaning (reference, sample, control) follow the rule below. For an ordered series (scan rate, temperature) use one sequential colormap
  (`viridis`/`cividis`) and say so in the legend or a colorbar.
- Size: design at final size: `SINGLE` (3.35 in) or `DOUBLE` (7.0 in) wide. Fonts
  7–8 pt at that size. Never scale a figure afterwards.
- Legend never covers data. Prefer direct labels; otherwise `loc="best"` and check.
- No titles on paper figures (the caption is the title). Panel letters (a), (b)
  in bold at top-left when there are several panels.
- Same quantity, same axis range across panels that are compared.
- Export both: `save(fig, "figures/name")` writes PDF (vector) and PNG (300 dpi).

## Layout and colour (from my own CLAUDE.md)

- **One script per figure.** Its docstring says what question the figure answers,
  where every data set comes from, and the caveats a reader needs (temperature
  mismatches, superseded runs, digitised data).
- Take the width from the style and choose only the height. Be compact: when panels
  share a quantity, show each axis label once. `fig.align_labels()` on multi-panel
  figures.
- Legends inside the panel, in a region with no data, `frameon=False`. Label methods
  plainly ("experiment", "fit", "literature"), never with internal run names.
- Inset text and annotation boxes must sit fully inside the frame. Never overlapping it.
- Colours with a meaning: the reference (literature, a standard) is **black**; your
  sample or model gets **one strong hue** (dark blue); a control gets **orange**;
  other published data are **grey**. If a panel only shows agreement, one colour, no
  legend.

## Data integrity (never silently)

- No smoothing, baseline subtraction, normalisation, cropping or point removal
  without saying so in the reply **and** in a code comment. If you remove an
  outlier (e.g. a single-point detector spike), report its position and value.
- Keep the sign convention of the source unless the plot convention requires
  otherwise, and then say what you flipped (e.g. Nyquist plots use −Im(Z)).
- Every number you quote from the figure (peak positions, currents, resistances)
  comes from the data, with the code that computed it.

## Common plot types

- **Cyclic voltammogram:** E on x, I on y, anodic current positive (state the
  convention). One colour per scan rate, sequential colormap. Mark E½ only if asked.
- **XRD:** 2θ on x, intensity in counts (or a.u. if normalised: say so). Offset
  stacked patterns vertically with the offset stated. Reference reflections as ticks
  below, labelled with phase and source (e.g. ICDD card or COD id), never invented.
- **Impedance:** Nyquist with `ax.set_aspect("equal")`, axes `Z'` and `−Z''`,
  frequency direction annotated or a few frequencies labelled. Bode as two panels
  (|Z| log-log, phase vs log f). Points with positive Im(Z) at high frequency are
  usually cable inductance: keep them, mention them.

## After plotting

Look at the PNG yourself before reporting. Check: labels readable at final size,
legend clear of data, units present, nothing cut off. Then list what you assumed.
