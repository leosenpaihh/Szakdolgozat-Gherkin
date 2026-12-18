"""A dolgozat ábrái az elemzes.py kimenetéből. Futtatás: python abrak.py"""
import os

import matplotlib
matplotlib.use("Agg")
import matplotlib.ticker
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd

KI = "eredmenyek/elemzes"
AB = os.path.join(KI, "abrak")
os.makedirs(AB, exist_ok=True)

SZIN = {"openai": "#257de0", "deepseek": "#f47230", "gemini": "#00b894"}
NEV = {"openai": "GPT-4o mini", "gemini": "Gemini 3.1 Flash-Lite", "deepseek": "DeepSeek Flash"}
SZOVEG, MASOD, RACS = "#191919", "#666666", "#e6e6e6"
FELT_NEV = {
    "tesztenkent": "tesztenként (nincs kötegelés)",
    "hasonlo_utasitas_nelkul": "hasonló csoport, utasítás nélkül",
    "veletlen_utasitas_nelkul": "véletlen csoport, utasítás nélkül",
    "veletlen_utasitassal": "véletlen csoport, utasítással",
    "hasonlo_utasitassal_r1": "hasonló csoport, utasítással (eredeti)",
    "hasonlo_utasitassal_r2": "hasonló csoport, utasítással (2. ism.)",
    "hasonlo_utasitassal_r3": "hasonló csoport, utasítással (3. ism.)",
}
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 10, "axes.edgecolor": MASOD,
                     "axes.labelcolor": SZOVEG, "xtick.color": MASOD, "ytick.color": MASOD,
                     "axes.spines.top": False, "axes.spines.right": False})


def ezres(x, _=None):
    return f"{int(x):,}".replace(",", " ")


def mentes(fig, nev):
    fig.savefig(os.path.join(AB, nev), dpi=200, bbox_inches="tight", facecolor="white")
    plt.close(fig)


ko = pd.read_csv(f"{KI}/kontroll_osszesites.csv")
kc = pd.read_csv(f"{KI}/kontroll_csoportonkent.csv")
fo = pd.read_csv(f"{KI}/fo_klaszterenkent.csv")

# 1. Kimeneti tokenek feltételenként (kontrollkísérlet)
sorrend = list(FELT_NEV)
modellek = [m for m in ["openai", "deepseek", "gemini"] if m in ko.modell.unique()]
fig, ax = plt.subplots(figsize=(8, 5.2))
h = 0.8 / len(modellek)
for i, m in enumerate(modellek):
    d = ko[ko.modell == m].set_index("feltetel").reindex(sorrend)
    y = np.arange(len(sorrend)) + i * h
    ax.barh(y, d.ki_token, height=h - 0.04, color=SZIN[m], label=NEV[m])
    for yy, v in zip(y, d.ki_token):
        if not np.isnan(v):
            ax.text(v + 800, yy, ezres(v), va="center", fontsize=7.5, color=MASOD)
ax.set_yticks(np.arange(len(sorrend)) + h * (len(modellek) - 1) / 2)
ax.set_yticklabels([FELT_NEV[f] for f in sorrend])
ax.invert_yaxis()
ax.xaxis.set_major_formatter(ezres)
ax.grid(axis="x", color=RACS); ax.set_axisbelow(True)
ax.set_xlabel("kimeneti tokenek összesen (113 csoport, 489 teszt)")
ax.set_xlim(0, 118000)
ax.legend(frameon=False, loc="lower right")
mentes(fig, "abra_kontroll_kimeneti_tokenek.png")

# 2. Kölcsönhatás: tesztenkénti átlagos kimeneti token, csoportosítás × utasítás
fig, axs = plt.subplots(1, 3, figsize=(9.5, 3.6), sharey=True)
for ax, m in zip(axs, ["openai", "gemini", "deepseek"]):
    d = kc[kc.modell == m].copy()
    d["tpt"] = d.ki_token / d.meret
    sorok = [("hasonló csoportok", ("hasonlo_utasitas_nelkul", "hasonlo_utasitassal_r1"), "#257de0", "o"),
             ("véletlen csoportok", ("veletlen_utasitas_nelkul", "veletlen_utasitassal"), "#f47230", "s")]
    ert = [[d[d.feltetel == f].tpt.mean() for f in s_[1]] for s_ in sorok]
    for (csop, felt, szin, jel), ertek in zip(sorok, ert):
        ax.plot([0, 1], ertek, color=szin, lw=2, marker=jel, ms=8, label=csop)
    for oldal, x, ha in [(0, -0.07, "right"), (1, 1.07, "left")]:
        a, b = ert[0][oldal], ert[1][oldal]
        ya, yb = a, b
        if abs(a - b) < 6:
            ya, yb = (a + 3, b - 3) if a >= b else (a - 3, b + 3)
        ax.text(x, ya, f"{a:.0f}", va="center", ha=ha, color=MASOD, fontsize=8)
        ax.text(x, yb, f"{b:.0f}", va="center", ha=ha, color=MASOD, fontsize=8)
    ax.set_xticks([0, 1]); ax.set_xticklabels(["utasítás nélkül", "utasítással"])
    ax.set_xlim(-0.35, 1.35); ax.set_title(NEV[m], fontsize=10, color=SZOVEG)
    ax.grid(axis="y", color=RACS); ax.set_axisbelow(True)
axs[0].set_ylabel("egy tesztre jutó kimeneti token\n(a 113 csoport átlaga)")
axs[0].legend(frameon=False, loc="lower left")
mentes(fig, "abra_kolcsonhatas.png")

# 3. Klaszterenkénti relatív változás eloszlása (fő kísérlet, 113 klaszter)
f2 = fo[fo.tobbtesztes]
fig, axs = plt.subplots(1, 3, figsize=(9, 3.2), sharey=True)
for ax, m in zip(axs, ["openai", "gemini", "deepseek"]):
    w = f2[(f2.modell == m) & (f2.megkozelites == "without_clustering")].set_index("klaszter").ki_token
    c = f2[(f2.modell == m) & (f2.megkozelites == "with_clustering")].set_index("klaszter").ki_token
    rel = 100 * (c - w) / w
    ax.hist(rel, bins=np.arange(-100, 160, 10), color=SZIN[m], edgecolor="white", linewidth=1)
    ax.axvline(0, color=MASOD, lw=1, ls="--")
    ax.axvline(rel.median(), color=SZOVEG, lw=1.5)
    ax.text(0.97, 0.95, f"medián: {rel.median():.0f}%".replace("-", "−"), transform=ax.transAxes, ha="right", va="top",
            fontsize=8.5, color=SZOVEG, bbox=dict(boxstyle="round,pad=0.25", fc="white", ec="#cccccc"))
    ax.set_title(NEV[m], fontsize=10, color=SZOVEG)
    ax.set_xlabel("kimeneti token változása (%)")
    ax.grid(axis="y", color=RACS); ax.set_axisbelow(True)
axs[0].set_ylabel("klaszterek száma")
mentes(fig, "abra_relativ_valtozas_eloszlas.png")

# 4. Klaszterméret és relatív változás
fig, axs = plt.subplots(1, 3, figsize=(9, 3.2), sharey=True)
for ax, m in zip(axs, ["openai", "gemini", "deepseek"]):
    w = f2[(f2.modell == m) & (f2.megkozelites == "without_clustering")].set_index("klaszter")
    c = f2[(f2.modell == m) & (f2.megkozelites == "with_clustering")].set_index("klaszter")
    rel = 100 * (c.ki_token - w.ki_token) / w.ki_token
    jit = np.random.default_rng(42).uniform(-0.12, 0.12, len(rel))
    ax.scatter(w.meret * np.exp(jit), rel, s=22, color=SZIN[m], edgecolor="white", linewidth=0.8)
    ax.axhline(0, color=MASOD, lw=1, ls="--")
    ax.set_xscale("log"); ax.xaxis.set_minor_formatter(matplotlib.ticker.NullFormatter()); ax.set_xticks([2, 3, 5, 10, 20, 34]); ax.set_xticklabels(["2", "3", "5", "10", "20", "34"])
    ax.set_title(NEV[m], fontsize=10, color=SZOVEG); ax.set_xlabel("klaszterméret (teszt)")
    ax.grid(color=RACS); ax.set_axisbelow(True)
axs[0].set_ylabel("kimeneti token változása (%)")
mentes(fig, "abra_meret_es_valtozas.png")

# 5. Kimenet és lefedés: feltételenként
fig, ax = plt.subplots(figsize=(7.5, 4.6))
jel = {"tesztenkent": "o", "hasonlo_utasitas_nelkul": "^", "veletlen_utasitas_nelkul": "v",
       "veletlen_utasitassal": "D", "hasonlo_utasitassal_r1": "s", "hasonlo_utasitassal_r2": "s",
       "hasonlo_utasitassal_r3": "s"}
for m in modellek:
    d = ko[ko.modell == m]
    for r in d.itertuples():
        if r.feltetel.startswith("hasonlo_utasitassal"):
            continue
        ax.scatter(r.ki_token, r.lefedes_v2_atl, marker=jel[r.feltetel], s=70, color=SZIN[m],
                   edgecolor="white", linewidth=1.2, zorder=3)
    rep = d[d.feltetel.str.startswith("hasonlo_utasitassal")]
    x, y = rep.ki_token.mean(), rep.lefedes_v2_atl.mean()
    ax.errorbar(x, y, xerr=[[x - rep.ki_token.min()], [rep.ki_token.max() - x]],
                yerr=[[y - rep.lefedes_v2_atl.min()], [rep.lefedes_v2_atl.max() - y]],
                fmt="none", ecolor=SZIN[m], elinewidth=1.2, capsize=3, zorder=2)
    ax.scatter(x, y, marker="s", s=70, color=SZIN[m], edgecolor="white", linewidth=1.2, zorder=3)
    t = d[d.feltetel == "tesztenkent"].iloc[0]
    ax.annotate(NEV[m], (t.ki_token, t.lefedes_v2_atl), xytext=(-8, 8), textcoords="offset points",
                ha="right", fontsize=8.5, color=SZOVEG)
from matplotlib.lines import Line2D
ax.legend(handles=[Line2D([], [], marker=jel[f], ls="", color=MASOD, ms=7, label=(FELT_NEV[f] if f != "hasonlo_utasitassal_r1" else "hasonló csoport, utasítással (3 futás átlaga és tartománya)"))
                   for f in ["tesztenkent", "hasonlo_utasitas_nelkul", "veletlen_utasitas_nelkul",
                             "veletlen_utasitassal", "hasonlo_utasitassal_r1"]],
          frameon=False, fontsize=7.5, loc="lower right")
ax.xaxis.set_major_formatter(ezres)
ax.set_xlabel("kimeneti tokenek összesen"); ax.set_ylabel("átlagos szólefedés (teljes referencia)")
ax.grid(color=RACS); ax.set_axisbelow(True)
mentes(fig, "abra_kimenet_es_lefedes.png")
print("Ábrák:", sorted(os.listdir(AB)))
