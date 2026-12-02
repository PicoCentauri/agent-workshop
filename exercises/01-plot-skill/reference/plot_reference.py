"""Reference figures for exercise 01, made with skills/sci-plot.

For the facilitator: what "done" can look like. Not handed out before the exercise.
Run from the repo root:  python exercises/01-plot-skill/reference/plot_reference.py
"""

import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "skills" / "sci-plot"))
from plot_helpers import DOUBLE, SINGLE, label, load_table, save, use_style  # noqa: E402

DATA = ROOT / "exercises" / "01-plot-skill" / "data"
OUT = Path(__file__).parent / "figures"
use_style()

# ── cyclic voltammogram ──────────────────────────────────────────────────
names, cv, _ = load_table(DATA / "cv_ferrocene.csv")
rates = np.unique(cv[:, 0])
fig, ax = plt.subplots(figsize=(SINGLE, 2.6))
colors = plt.cm.viridis(np.linspace(0, 0.85, len(rates)))
for rate, col in zip(rates, colors):
    sel = cv[:, 0] == rate
    ax.plot(cv[sel, 2], cv[sel, 3] * 1e3, color=col, label=f"{rate:.0f}")  # mA -> uA
ax.set_xlabel(label("$E$", "V vs Ag/AgCl"))
ax.set_ylabel(label("$I$", "µA"))
ax.legend(title="$v$ / mV s$^{-1}$", loc="upper left")
ax.text(0.98, 0.04, "anodic current positive", transform=ax.transAxes, ha="right", fontsize=6, color="0.4")
save(fig, OUT / "cv_ferrocene")

# ── xrd, stacked ─────────────────────────────────────────────────────────
fig, ax = plt.subplots(figsize=(SINGLE, 2.8))
offset = 3000
for k, (fname, lab) in enumerate([("xrd_TiO2_anatase.xy", "anatase"), ("xrd_TiO2_mixed.xy", "mixed")]):
    _, d, _ = load_table(DATA / fname)
    ax.plot(d[:, 0], d[:, 1] + k * offset, lw=0.7, label=lab)  # raw counts, spike kept
    ax.text(79, k * offset + 900, lab, ha="right", fontsize=7)
ax.set_xlabel(label("2θ", "°"))
ax.set_ylabel(label("intensity", "counts") + f" (offset {offset})")
ax.set_xlim(10, 80)
save(fig, OUT / "xrd_TiO2")

# ── impedance: nyquist + bode ────────────────────────────────────────────
fig, (a1, a2) = plt.subplots(1, 2, figsize=(DOUBLE, 2.8))
temps = [25, 40, 60]
colors = plt.cm.cividis(np.linspace(0, 0.85, len(temps)))
for t, col in zip(temps, colors):
    _, z, _ = load_table(DATA / f"eis_{t}C.csv")
    f, zr, zi = z[:, 0], z[:, 1], z[:, 2]
    a1.plot(zr, -zi, "o-", ms=2, lw=0.6, color=col, label=f"{t} °C")  # nyquist convention: -Im
    a2.loglog(f, np.hypot(zr, zi), color=col)
a1.set_aspect("equal")
a1.set_xlabel(label("$Z'$", "Ω"))
a1.set_ylabel(label("$-Z''$", "Ω"))
a1.legend(loc="upper left")
a2.set_xlabel(label("$f$", "Hz"))
a2.set_ylabel(label("$|Z|$", "Ω"))
for ax, letter in ((a1, "a"), (a2, "b")):
    ax.text(-0.18, 1.02, f"({letter})", transform=ax.transAxes, fontweight="bold")
save(fig, OUT / "eis_temperature")
