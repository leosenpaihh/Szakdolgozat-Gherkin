"""
Kézi minőségi minta: 30 tétel, klaszterméret szerint rétegezve, rögzített seeddel.

A minta az első generálási szakasz (0–50. klaszter) kimeneteiből készült, ezért a
szkript csak ezeket a klasztereket veszi figyelembe (MINTA_MAX_KLASZTER). Így a
teljes, 199 klaszteres kimenetek mellett is ugyanazt a mintát adja vissza.

Egy sor = egy (klaszter, rendszer, megközelítés) hármas + egy konkrét teszt.
- Nem klaszterezett módnál a tesztet a '# Source:' nevek közül választjuk ki,
  a sorszámot (kimeneti_sor) is megadjuk.
- Klaszterezett módnál az AI-fájlban nincs tesztenkénti '# Source:' azonosító,
  ezért a sor az egész klaszterfájlra vonatkozik.

A kimeneti fájl útvonala a sorból levezethető (a teszt neve a fájlban keresendő):
  output/<rendszer>/<megkozelites>/cluster_<klaszter>.feature

Rétegek (klaszterméret szerint):
  nagy: legalább 10 teszt
  közepes: 4–9 teszt
  kis: 2–3 teszt
Rétegenként 10 sor, összesen 30.

Futtatás az ai_generate_code mappából (egyszer, a kitöltés előtt):
  python mintavetel.py
"""

import csv
import os
import random

import pandas as pd

CLUSTER_FAJL = "../cluster_analysis/clusters.txt"
REFERENCIA_MAPPA = "referencia/szabaly"
KIMENET = "eredmenyek/kezi_minta.csv"
SEED = 42
MINTA_MAX_KLASZTER = 50       # az első generálási szakasz utolsó klasztere
RETEGEK = [("nagy", 10, None), ("kozepes", 4, 9), ("kis", 2, 3)]
SOROK_RETEGENKENT = 10
EGESZ_FAJL = "(teljes klaszterfájl)"

RENDSZEREK = {"openai": "output/openai", "gemini": "output/gemini", "deepseek": "output/deepseek"}
MEGKOZELITESEK = ["without_clustering", "with_clustering"]


def reteg(meret):
    for nev, also, felso in RETEGEK:
        if meret >= also and (felso is None or meret <= felso):
            return nev
    return None


def forras_sorok(utvonal):
    """Tesztnév -> sorszám (1-based) a '# Source:' sorok alapján."""
    eredmeny = {}
    with open(utvonal, encoding="utf-8", errors="ignore") as f:
        for i, sor in enumerate(f, start=1):
            if sor.startswith("# Source:"):
                eredmeny[sor.split(":", 1)[1].strip()] = i
    return eredmeny


def main():
    df = pd.read_csv(CLUSTER_FAJL)
    meret = df.groupby("Cluster").size().to_dict()

    # Csak azok a klaszterek, amelyekhez a referencia és a kimenet megvan
    jelolt = []
    for k, m in sorted(meret.items()):
        if m < 2 or k > MINTA_MAX_KLASZTER:
            continue
        ref = os.path.join(REFERENCIA_MAPPA, f"cluster_{k}.feature")
        if not os.path.exists(ref):
            continue
        for rendszer, mappa in RENDSZEREK.items():
            for megk in MEGKOZELITESEK:
                p = os.path.join(mappa, megk, f"cluster_{k}.feature")
                if os.path.exists(p):
                    jelolt.append((k, m, rendszer, megk))

    rng = random.Random(SEED)
    sorok = []
    for nev, _, _ in RETEGEK:
        kesz = [t for t in jelolt if reteg(t[1]) == nev]
        if not kesz:
            print(f"FIGYELEM: a(z) {nev} rétegben nincs jelölt tétel.")
            continue
        for k, m, rendszer, megk in rng.sample(kesz, min(SOROK_RETEGENKENT, len(kesz))):
            ref_fajl = os.path.join(REFERENCIA_MAPPA, f"cluster_{k}.feature")
            ai_fajl = os.path.join(RENDSZEREK[rendszer], megk, f"cluster_{k}.feature")

            if megk == "without_clustering":
                ref_nevek = set(forras_sorok(ref_fajl))
                ai_nevek = set(forras_sorok(ai_fajl))
                kozos = sorted(ref_nevek & ai_nevek)
                teszt = rng.choice(kozos) if kozos else EGESZ_FAJL
            else:
                teszt = EGESZ_FAJL

            sorok.append([k, reteg(m), rendszer, megk, teszt])

    os.makedirs(os.path.dirname(KIMENET), exist_ok=True)
    fejlec = ["sorszam", "klaszter", "reteg", "rendszer", "megkozelites", "teszt_nev",
              "pontossag_1_5", "teljesseg_1_5", "ertelmezhetoseg_1_5",
              "osszevonhato_igen_nem", "megjegyzes"]
    with open(KIMENET, "w", newline="", encoding="utf-8-sig") as f:
        w = csv.writer(f)
        w.writerow(fejlec)
        for i, s in enumerate(sorok, start=1):
            w.writerow([i] + s + ["", "", "", "", ""])

    print(f"{len(sorok)} sor mentve: {KIMENET} (seed={SEED})")


if __name__ == "__main__":
    main()