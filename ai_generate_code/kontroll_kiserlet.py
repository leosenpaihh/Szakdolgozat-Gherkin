"""
Kontrollkísérlet: a klaszterezés hatásának elkülönítése.

Az eredeti kísérletben a két megközelítés egyszerre több dologban különbözött
(kötegelt feldolgozás, hasonlóság szerinti csoportosítás, plusz utasítás a promptban).
Ez a szkript 2 x 2 elrendezésben külön-külön változtatja ezeket:

  csoportosítás:  hasonlo  = a korábbi munka klaszterei (mind a 113 legalább kéttesztes klaszter a 199-ből)
                  veletlen = ugyanannyi, ugyanakkora csoport, véletlenszerűen összeállítva
  prompt:         utasitassal  = "Avoid redundancy and use Scenario Outline where possible"
                  utasitas_nelkul = ugyanaz a prompt e sor nélkül

A hasonlo + utasitassal feltétel az eredeti klaszterezett futás; ennek két ismétlését
is lefuttatjuk (r2, r3), hogy a futtatások közötti ingadozás mérhető legyen.

Futtatás (az ai_generate_code mappából, a .env fájllal a projekt gyökerében):
  python kontroll_kiserlet.py --ai openai
  python kontroll_kiserlet.py --ai gemini
  python kontroll_kiserlet.py --ai deepseek
Megszakadás után ugyanazzal a paranccsal folytatható: a kész csoportokat kihagyja.

Csak a csoportok összeállítása, hívás nélkül:
  python kontroll_kiserlet.py --csak-csoportok
"""

import argparse
import csv
import datetime
import os
import random
import time

import pandas as pd

CLUSTERS_PATH = "../cluster_analysis/clusters.txt"
TESTS_PATH = "../cluster_analysis/test_cases.txt"
CSOPORTOK_PATH = "eredmenyek/kontroll_csoportok_teljes.csv"
KIMENET_MAPPA = "output_kontroll_teljes"
SEED = 42

FELTETELEK = {
    # név: (csoportosítás, utasítás a promptban)
    "veletlen_utasitassal":     ("veletlen", True),
    "hasonlo_utasitas_nelkul":  ("hasonlo", False),
    "veletlen_utasitas_nelkul": ("veletlen", False),
    "hasonlo_utasitassal_r2":   ("hasonlo", True),
    "hasonlo_utasitassal_r3":   ("hasonlo", True),
}

MODELLEK = {
    "gemini": "gemini-3.1-flash-lite",
    "openai": "gpt-4o-mini",
    "deepseek": "deepseek-flash",
}

SZABALYOK = """STRICT RULES:
- Output ONLY valid Gherkin code, nothing else
- Start directly with "Feature:"
- Do NOT add any explanations, notes, or comments after the Gherkin code
- Do NOT use markdown formatting (no ###, ####, **text**)
- Do NOT add "Here is...", "Note that...", "This representation..." or similar text
- Use only: Feature, Background, Scenario, Scenario Outline, Given, When, Then, And, But, Examples"""
UTASITAS = "- Avoid redundancy and use Scenario Outline where possible"


def prompt_keszites(nyers_tesztek, utasitassal):
    combined = "\n\n".join(f"Test case {i+1}:\n{t}" for i, t in enumerate(nyers_tesztek))
    szabalyok = SZABALYOK + ("\n" + UTASITAS if utasitassal else "")
    return f"Convert the following test cases to Gherkin format.\n\n{szabalyok}\n\nTest cases:\n{combined}"


# ------------------------------------------------------------
# Csoportok: hasonlóság szerinti (eredeti klaszterek) és véletlen
# ------------------------------------------------------------
def csoportok_keszitese():
    clusters = pd.read_csv(CLUSTERS_PATH)
    meretek = clusters.groupby("Cluster").size()
    tobbtesztes = sorted(int(k) for k in meretek[meretek >= 2].index)
    hasonlo = []
    for k in tobbtesztes:
        idx = clusters.loc[clusters["Cluster"] == k, "Word"].astype(int).tolist()
        hasonlo.append((k, idx))
    osszes = [i for _, idx in hasonlo for i in idx]
    rng = random.Random(SEED)
    keverve = osszes[:]
    rng.shuffle(keverve)
    veletlen, poz = [], 0
    for k, idx in hasonlo:                 # ugyanazok a csoportméretek, ugyanabban a sorrendben
        veletlen.append((k, keverve[poz:poz + len(idx)]))
        poz += len(idx)
    os.makedirs("eredmenyek", exist_ok=True)
    with open(CSOPORTOK_PATH, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["csoportositas", "csoport", "meret", "teszt_indexek"])
        for nev, lista in (("hasonlo", hasonlo), ("veletlen", veletlen)):
            for k, idx in lista:
                w.writerow([nev, k, len(idx), " ".join(map(str, idx))])
    return {"hasonlo": hasonlo, "veletlen": veletlen}


# ------------------------------------------------------------
# Modellhívás (az eredeti gherkin_generator.py-val azonos beállítások)
# ------------------------------------------------------------
def kliens(ai):
    from dotenv import load_dotenv, find_dotenv
    load_dotenv(find_dotenv())
    if ai == "gemini":
        from google import genai
        return genai.Client(api_key=os.environ["GEMINI_API_KEY"])
    from openai import OpenAI
    if ai == "openai":
        return OpenAI(api_key=os.environ["OPENAI_API_KEY"])
    return OpenAI(api_key=os.environ["DEEPSEEK_API_KEY"], base_url="https://api.deepseek.com")


def hivas(ai, cl, prompt):
    """Visszaadja: (szöveg, bemeneti token, kimeneti token, másodperc)."""
    varakozas = 60 if ai == "gemini" else 30
    for kiserlet in range(3):
        try:
            t0 = time.time()
            if ai == "gemini":
                r = cl.models.generate_content(model=MODELLEK[ai], contents=prompt)
                szoveg = r.text
                be, ki = r.usage_metadata.prompt_token_count, r.usage_metadata.candidates_token_count
            else:
                extra = {"extra_body": {"thinking": {"type": "disabled"}}} if ai == "deepseek" else {}
                r = cl.chat.completions.create(model=MODELLEK[ai],
                                               messages=[{"role": "user", "content": prompt}], **extra)
                szoveg = r.choices[0].message.content
                be, ki = r.usage.prompt_tokens, r.usage.completion_tokens
            mp = time.time() - t0
            szoveg = szoveg.replace("```gherkin", "").replace("```", "").strip()
            return szoveg, be, ki, mp
        except Exception as e:
            if "429" in str(e) or "503" in str(e):
                print(f"      korlát, várakozás {varakozas * (kiserlet + 1)} mp...")
                time.sleep(varakozas * (kiserlet + 1))
            else:
                raise
    raise RuntimeError("háromszori próbálkozás után sem sikerült")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ai", choices=list(MODELLEK))
    ap.add_argument("--feltetelek", default="all", help="vesszővel elválasztott feltételnevek vagy 'all'")
    ap.add_argument("--csak-csoportok", action="store_true")
    args = ap.parse_args()

    csop = csoportok_keszitese()
    print(f"Csoportok mentve: {CSOPORTOK_PATH} ({len(csop['hasonlo'])} csoport, "
          f"{sum(len(i) for _, i in csop['hasonlo'])} teszt)")
    if args.csak_csoportok:
        return
    if not args.ai:
        ap.error("add meg: --ai openai | gemini | deepseek")

    tests = pd.read_csv(TESTS_PATH, sep=";")
    def nyers(i):
        r = tests.iloc[i]
        return f"{r['Name']};{r['Summary']};{r['Preconditions']};{r['Steps']}"

    nevek = list(FELTETELEK) if args.feltetelek == "all" else args.feltetelek.split(",")
    cl = kliens(args.ai)
    run_id = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
    naplo = f"eredmenyek/kontroll_token_log_{args.ai}_{run_id}.csv"
    with open(naplo, "w", newline="", encoding="utf-8") as f:
        csv.writer(f).writerow(["ido", "ai", "feltetel", "csoport", "meret",
                                "bemeneti_token", "kimeneti_token", "masodperc"])

    for feltetel in nevek:
        csoportositas, utasitassal = FELTETELEK[feltetel]
        mappa = os.path.join(KIMENET_MAPPA, args.ai, feltetel)
        os.makedirs(mappa, exist_ok=True)
        print(f"\n=== {args.ai} / {feltetel} ===")
        for k, idx in csop[csoportositas]:
            ut = os.path.join(mappa, f"group_{k}.feature")
            if os.path.exists(ut) and "# HIBA" not in open(ut, encoding="utf-8").read():
                continue
            print(f"  csoport {k} ({len(idx)} teszt)")
            try:
                szoveg, be, ki, mp = hivas(args.ai, cl, prompt_keszites([nyers(i) for i in idx], utasitassal))
            except Exception as e:
                szoveg, be, ki, mp = f"# HIBA: {e}", 0, 0, 0
            with open(ut, "w", encoding="utf-8") as f:
                f.write(f"# Csoport: {k}\n# Feltetel: {feltetel}\n# AI: {args.ai.upper()}\n")
                for i in idx:
                    f.write(f"# Teszt: {tests.iloc[i]['Name']}\n")
                f.write("\n" + szoveg + "\n")
            if be:
                with open(naplo, "a", newline="", encoding="utf-8") as f:
                    csv.writer(f).writerow([datetime.datetime.now().isoformat(timespec="seconds"),
                                            args.ai, feltetel, k, len(idx), be, ki, round(mp, 2)])
            time.sleep(1)
    print("\nKész.")


if __name__ == "__main__":
    main()