"""Small helpers that go with house.mplstyle.

Deliberately boring: load a table without guessing silently, label axes the same way
every time, export the same formats every time. Import from the skill folder:

    import sys; sys.path.insert(0, "<path to sci-plot>")
    from plot_helpers import use_style, load_table, label, save
"""

from __future__ import annotations

import csv
import io
from pathlib import Path

import numpy as np

HERE = Path(__file__).parent
OKABE_ITO = ["#0072B2", "#D55E00", "#009E73", "#CC79A7", "#E69F00", "#56B4E9", "#F0E442", "#000000"]
SINGLE = 3.35  # in, one journal column
DOUBLE = 7.0  # in, full page width


def use_style() -> None:
    import matplotlib.pyplot as plt

    plt.style.use(HERE / "house.mplstyle")


def label(quantity: str, unit: str | None = None) -> str:
    """Axis label as 'quantity / unit' (IUPAC style). label('E', 'V vs Ag/AgCl')."""
    return quantity if not unit else f"{quantity} / {unit}"


def load_table(path: str | Path) -> tuple[list[str], np.ndarray, list[str]]:
    """Read a delimited text export. Returns (column names, data, header lines).

    Handles: comment/metadata lines above the column header, ';' ',' tab or space
    delimiters, and decimal commas. It reports what it detected instead of guessing
    quietly, so print the returned header and check it.
    """
    text = Path(path).read_text(encoding="utf-8", errors="replace").splitlines()
    numeric = [i for i, line in enumerate(text) if line.strip() and _is_numeric_row(line)]
    if not numeric:
        raise ValueError(f"{path}: no numeric rows found")
    first = numeric[0]
    header_idx = first - 1
    while header_idx >= 0 and not text[header_idx].strip():
        header_idx -= 1
    header = text[: max(header_idx, 0)]
    sample = "\n".join(text[first : first + 20])
    delim = _sniff_delimiter(sample)
    decimal_comma = delim != "," and "," in sample
    n_cols = len(_split(text[first], delim))
    names = _split(text[header_idx].lstrip().lstrip("#"), delim) if header_idx >= 0 else []
    names = [n.strip() for n in names]
    if len(names) != n_cols:
        names = [f"col{i}" for i in range(n_cols)]
    rows = []
    for line in text[first:]:
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        parts = _split(line, delim)
        if decimal_comma:
            parts = [p.replace(",", ".") for p in parts]
        rows.append([float(p) for p in parts])
    data = np.array(rows)
    print(f"[load_table] {Path(path).name}: {data.shape[0]} rows x {data.shape[1]} cols, "
          f"delimiter {delim!r}, decimal {'comma' if decimal_comma else 'point'}, columns {names}")
    return names, data, header


def save(fig, path: str | Path, formats=("pdf", "png")) -> list[Path]:
    """Save vector + raster with the same stem. Returns the written paths."""
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    out = []
    for ext in formats:
        p = path.with_suffix("." + ext)
        fig.savefig(p)
        out.append(p)
    print("[save] " + ", ".join(str(p) for p in out))
    return out


# ── internals ─────────────────────────────────────────────────────────────


def _is_numeric_row(line: str) -> bool:
    if line.lstrip().startswith("#"):
        return False
    for delim in (";", "\t", ",", None):
        parts = _split(line, delim)
        if len(parts) < 2:
            continue
        try:
            [float(p.replace(",", ".") if delim != "," else p) for p in parts]
            return True
        except ValueError:
            continue
    return False


def _sniff_delimiter(sample: str) -> str | None:
    if ";" in sample:
        return ";"
    if "\t" in sample:
        return "\t"
    try:
        return csv.Sniffer().sniff(io.StringIO(sample).read(), delimiters=", ").delimiter.replace(" ", "") or None
    except csv.Error:
        return None


def _split(line: str, delim: str | None) -> list[str]:
    return [p for p in (line.split(delim) if delim else line.split()) if p != ""]
