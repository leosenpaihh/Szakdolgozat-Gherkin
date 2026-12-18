"""
Gherkin-kimenetek ellenőrzése, két szempont szerint:
  1. szintaxis: a gherkin-official parser elemzi-e a fájlt / blokkot
  2. sorrendi konvenció: a lépések kulcsszavai a Given–When–Then sorrendet követik-e

A sorrendi eltérés nem szintaktikai hiba, csak a konvenciótól való eltérés.
Egy forgatókönyv eltér a konvenciótól, ha:
  - az első lépés nem Given (vagy And/But),
  - Given jön When vagy Then után,
  - When-re végződik, nincs utána Then.
(A Then utáni And/But használata szokásos Gherkin-stílus, nem eltérés.)

Futtatás az ai_generate_code mappából:
  python gherkin_ellenorzes.py
"""

import csv
import glob
import os
import re

from gherkin.parser import Parser
from gherkin.token_scanner import TokenScanner

MAPPAK = [f"output/{ai}/{megk}"
          for ai in ("openai", "gemini", "deepseek")
          for megk in ("without_clustering", "with_clustering")]
KIMENET = "eredmenyek/gherkin_ellenorzes.csv"
FOHALMAZ = "eredmenyek/fohalmaz.txt"

LEPES = re.compile(r"^\s*(Given|When|Then|And|But)\b\s*(.*)$")
FORGATOKONYV = re.compile(r"^\s*Scenario( Outline)?:")


def szintaxis(szoveg):
    """Igaz, ha a szöveg a Gherkin-parserrel elemezhető."""
    try:
        Parser().parse(TokenScanner(szoveg))
        return True, ""
    except Exception as e:
        # A teljes hibaüzenet kell: a parser a konkrét hibát a fejléc utáni sorokban írja.
        sorok = [s.strip() for s in str(e).splitlines() if s.strip()]
        return False, (" | ".join(sorok)[:400] if sorok else "ismeretlen hiba")


BACKGROUND = re.compile(r"^\s*Background:")
FEATURE = re.compile(r"^\s*Feature:")


def forgatokonyvek(szoveg):
    """Forgatókönyvenként a lépések kulcsszavainak listája.
    A Background lépései minden forgatókönyv elé kerülnek, így a Background-os
    fájlok első lépése a Given lesz (nem hamis hiba)."""
    eredmeny = []
    aktualis = None
    hatter = []
    hatterben = False
    for sor in szoveg.splitlines():
        if sor.lstrip().startswith("#"):
            continue
        if FEATURE.match(sor):
            hatter = []
            hatterben = False
            continue
        if BACKGROUND.match(sor):
            hatterben = True
            continue
        if FORGATOKONYV.match(sor):
            hatterben = False
            if aktualis is not None:
                eredmeny.append(aktualis)
            aktualis = list(hatter)
            continue
        m = LEPES.match(sor)
        if m:
            if hatterben:
                hatter.append(m.group(1))
            elif aktualis is not None:
                aktualis.append(m.group(1))
    if aktualis is not None:
        eredmeny.append(aktualis)
    return eredmeny


def sorrendi_hibak(kulcsszavak):
    """Egy forgatókönyv sorrendi hibáinak listája. Üres lista = rendben."""
    hibak = []
    if not kulcsszavak:
        return ["üres forgatókönyv"]

    if kulcsszavak[0] in ("And", "But"):
        hibak.append("And/But az első lépés")
    elif kulcsszavak[0] != "Given":
        hibak.append("az első lépés nem Given")

    fo = None
    for k in kulcsszavak:
        if k in ("Given", "When", "Then"):
            if k == "Given" and fo in ("When", "Then"):
                hibak.append("Given When/Then után")
            fo = k

    fo = None
    for k in kulcsszavak:
        if k in ("Given", "When", "Then"):
            fo = k

    if fo == "When":
        hibak.append("When-re végződik, nincs Then")
    return hibak


def blokkok(szoveg):
    """A '# Source:' blokkok, csak a Feature-t tartalmazók (a generált kimenetekre)."""
    darabok = re.split(r"(?m)^(?=# Source:)", szoveg)
    return [d for d in darabok if d.strip() and "Feature:" in d]


def main():
    with open(FOHALMAZ, encoding="utf-8") as f:
        fo = {int(x) for x in f.read().split()}
    sorok = []
    for mappa in MAPPAK:
        if not os.path.isdir(mappa):
            print(f"Hiányzik a mappa, kihagyva: {mappa}")
            continue
        for fajl in sorted(glob.glob(os.path.join(mappa, "cluster_*.feature"))):
            szam = int(re.search(r"cluster_(\d+)\.feature$", fajl).group(1))
            if szam not in fo:
                continue
            with open(fajl, encoding="utf-8", errors="ignore") as f:
                szoveg = f.read()

            fajl_ok, fajl_hiba = szintaxis(szoveg)
            if fajl_ok:
                blokk_db, blokk_ok = 1, 1
            else:
                bl = blokkok(szoveg)
                blokk_db = len(bl)
                blokk_ok = sum(1 for b in bl if szintaxis(b)[0])

            fk = forgatokonyvek(szoveg)
            hibas = [(i, sorrendi_hibak(k)) for i, k in enumerate(fk)]
            hibas = [h for h in hibas if h[1]]
            tipusok = sorted({t for _, hs in hibas for t in hs})

            sorok.append({
                "mappa": mappa,
                "fajl": os.path.basename(fajl),
                "teljes_fajl_ervenyes": fajl_ok,
                "blokkok": blokk_db,
                "ervenyes_blokkok": blokk_ok,
                "forgatokonyvek": len(fk),
                "hibas_forgatokonyvek": len(hibas),
                "sorrendi_hibatipusok": "; ".join(tipusok),
                "elso_szintaktikai_hiba": "" if fajl_ok else fajl_hiba,
            })

    os.makedirs(os.path.dirname(KIMENET), exist_ok=True)
    with open(KIMENET, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(sorok[0].keys()) if sorok else ["mappa"])
        w.writeheader()
        w.writerows(sorok)

    for mappa in MAPPAK:
        sel = [s for s in sorok if s["mappa"] == mappa]
        if not sel:
            continue
        fajl_ok = sum(1 for s in sel if s["teljes_fajl_ervenyes"])
        blokk_s = sum(s["blokkok"] for s in sel)
        blokk_ok = sum(s["ervenyes_blokkok"] for s in sel)
        fk_s = sum(s["forgatokonyvek"] for s in sel)
        fk_hiba = sum(s["hibas_forgatokonyvek"] for s in sel)
        print(f"{mappa}: blokk {blokk_ok}/{blokk_s} szintaktikailag érvényes | "
              f"forgatókönyv {fk_s - fk_hiba}/{fk_s} sorrendileg helyes "
              f"(fájl szintű szintaxis: {fajl_ok}/{len(sel)})")
    print(f"\nRészletes eredmény: {KIMENET}")


if __name__ == "__main__":
    main()