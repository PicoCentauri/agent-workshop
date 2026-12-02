"""Generate the synthetic measurement files for exercise 01.

Everything here is simulated, not measured. The physics is simple but honest:

- cv_ferrocene.csv   reversible one-electron cyclic voltammetry (implicit finite
                     differences, Nernst boundary), four scan rates, exported the
                     way a German-locale potentiostat would: semicolons, decimal
                     commas, a metadata header, current in mA.
- xrd_*.xy           Cu K-alpha powder patterns: anatase, and an anatase/rutile mix,
                     pseudo-Voigt peaks on a background with counting noise.
- eis_*C.csv         Randles-type cell (R_s + CPE || (R_ct + Warburg)) plus a small
                     cable inductance, at three temperatures, Arrhenius-activated.

Run:  python make_data.py        (numpy only, fixed seed, ~2 s)
"""

from pathlib import Path

import numpy as np

OUT = Path(__file__).parent / "data"
RNG = np.random.default_rng(20261202)

F = 96485.332  # C/mol
R = 8.314462  # J/(mol K)
KB_EV = 8.617333e-5  # eV/K


# ── cyclic voltammetry ────────────────────────────────────────────────────


def simulate_cv(v, e_start=-0.1, e_vertex=0.9, e0=0.40, d=2.4e-9, c_bulk=1.0,
                area=7.07e-6, temp=298.15, step=1e-3, n_grid=400):
    """Reversible R -> O + e- (ferrocene-like). Returns potential (V), current (A).

    Bulk contains only R. Equal diffusion coefficients, so C_O = c_bulk - C_R.
    Backward Euler in time, Dirichlet (Nernst) at the electrode, bulk at x = L.
    """
    f = F / (R * temp)
    up = np.arange(e_start, e_vertex, step)
    down = np.arange(e_vertex, e_start - step / 2, -step)
    potential = np.concatenate([up, down])
    dt = step / v
    t_total = dt * len(potential)
    length = 6.0 * np.sqrt(d * t_total)
    dx = length / n_grid
    lam = d * dt / dx**2

    # interior nodes 1..n_grid-1; node 0 = surface, node n_grid = bulk
    m = n_grid - 1
    a = np.diag(np.full(m, 1 + 2 * lam)) + np.diag(np.full(m - 1, -lam), 1) + np.diag(np.full(m - 1, -lam), -1)
    a_inv = np.linalg.inv(a)

    c = np.full(m, c_bulk)
    current = np.empty_like(potential)
    for k, e in enumerate(potential):
        c_surf = c_bulk / (1.0 + np.exp(f * (e - e0)))
        rhs = c.copy()
        rhs[0] += lam * c_surf
        rhs[-1] += lam * c_bulk
        c = a_inv @ rhs
        # three-point gradient at the surface; anodic current positive
        grad = (-3 * c_surf + 4 * c[0] - c[1]) / (2 * dx)
        current[k] = F * area * d * grad

    # double-layer charging (20 uF/cm2 on 0.0707 cm2) and a little noise
    c_dl = 20e-6 * 0.0707
    direction = np.concatenate([np.ones_like(up), -np.ones_like(down)])
    current = current + c_dl * v * direction
    current = current + RNG.normal(0, 4e-8, current.size)
    return potential, current


def write_cv():
    rates = [0.025, 0.05, 0.1, 0.2]  # V/s
    lines = [
        "Instrument;generic potentiostat (synthetic data)",
        "Technique;Cyclic Voltammetry",
        "Sample;1 mM ferrocene, 0.1 M TBAPF6 in acetonitrile",
        "Working electrode;glassy carbon, d = 3 mm",
        "Reference electrode;Ag/AgCl (3 M KCl)",
        "Counter electrode;Pt wire",
        "Temperature;25 °C",
        "Date;2026-11-24",
        "Operator;n.n.",
        "",
        "Scan rate / mV s-1;Cycle;E / V;I / mA",
    ]
    for v in rates:
        e, i = simulate_cv(v)
        for ek, ik in zip(e, i):
            lines.append(f"{v * 1e3:.0f};1;{ek:.4f};{ik * 1e3:.6f}".replace(".", ","))
    (OUT / "cv_ferrocene.csv").write_text("\n".join(lines) + "\n", encoding="utf-8")


# ── x-ray diffraction ─────────────────────────────────────────────────────

ANATASE = [(25.28, 100), (37.80, 20), (48.05, 35), (53.89, 20), (55.06, 20),
           (62.69, 14), (68.76, 6), (70.31, 6), (75.03, 10)]
RUTILE = [(27.45, 100), (36.09, 50), (41.23, 25), (54.32, 60), (56.64, 20),
          (62.75, 10), (64.04, 10), (69.01, 20)]


def pseudo_voigt(x, x0, fwhm, eta=0.5):
    g = np.exp(-4 * np.log(2) * (x - x0) ** 2 / fwhm**2)
    lo = 1.0 / (1.0 + 4 * (x - x0) ** 2 / fwhm**2)
    return eta * lo + (1 - eta) * g


def xrd_pattern(phases, scale=2500.0, fwhm=0.35):
    tt = np.round(np.arange(10.0, 80.0 + 1e-9, 0.02), 2)
    y = 120 + 900 * np.exp(-(tt - 10) / 6) + 60 * np.exp(-((tt - 24) / 9) ** 2)
    for refl, frac in phases:
        for x0, rel in refl:
            y += frac * scale * rel / 100 * pseudo_voigt(tt, x0, fwhm + 0.004 * (x0 - 25))
    counts = RNG.poisson(y).astype(float)
    return tt, counts


def write_xrd():
    head = "# Cu K-alpha, 40 kV / 40 mA, step 0.02 deg, 1 s/step (synthetic data)\n# 2theta/deg  intensity/counts\n"
    tt, y = xrd_pattern([(ANATASE, 1.0)])
    body = "\n".join(f"{a:.2f} {b:.0f}" for a, b in zip(tt, y))
    (OUT / "xrd_TiO2_anatase.xy").write_text(head + body + "\n")

    tt, y = xrd_pattern([(ANATASE, 0.7), (RUTILE, 0.3)])
    spike = np.argmin(np.abs(tt - 43.18))
    y[spike] += 4200  # one detector glitch, a single point
    body = "\n".join(f"{a:.2f} {b:.0f}" for a, b in zip(tt, y))
    (OUT / "xrd_TiO2_mixed.xy").write_text(head + body + "\n")


# ── impedance ─────────────────────────────────────────────────────────────


def randles(freq, rs, rct, q, alpha, sigma, induct=1.2e-7):
    w = 2 * np.pi * freq
    z_cpe = 1.0 / (q * (1j * w) ** alpha)
    z_w = sigma * (1 - 1j) / np.sqrt(w)
    z_far = rct + z_w
    return rs + 1j * w * induct + 1.0 / (1.0 / z_cpe + 1.0 / z_far)


def write_eis():
    freq = np.logspace(6, -2, 81)  # 1 MHz -> 10 mHz, 10 points per decade
    t_ref = 298.15
    for t_c in (25, 40, 60):
        t = t_c + 273.15
        arr = lambda ea: np.exp(ea / KB_EV * (1 / t - 1 / t_ref))
        z = randles(freq, rs=12.0 * arr(0.12), rct=85.0 * arr(0.45),
                    q=2.0e-5, alpha=0.88, sigma=18.0 * arr(0.20))
        z = z * (1 + RNG.normal(0, 0.004, z.size)) + RNG.normal(0, 0.05, z.size) * (1 + 1j)
        lines = [f"# potentiostatic EIS, 10 mV rms at OCV, {t_c} C (synthetic data)",
                 "freq/Hz,Re(Z)/Ohm,Im(Z)/Ohm"]
        lines += [f"{fk:.6g},{zk.real:.4f},{zk.imag:.4f}" for fk, zk in zip(freq, z)]
        (OUT / f"eis_{t_c}C.csv").write_text("\n".join(lines) + "\n")


if __name__ == "__main__":
    OUT.mkdir(exist_ok=True)
    write_cv()
    write_xrd()
    write_eis()
    for p in sorted(OUT.iterdir()):
        print(f"{p.name:28s} {p.stat().st_size / 1024:7.1f} kB")
