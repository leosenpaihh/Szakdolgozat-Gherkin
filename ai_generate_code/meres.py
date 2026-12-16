import os
import re
import sys
import glob
import argparse
import pandas as pd

# ============================================================
# BEÁLLÍTÁSOK
# ============================================================

CLUSTER_FAJL = "../cluster_analysis/clusters.txt"
EREDMENY = "eredmenyek"
MEGKOZELITESEK = ["without_clustering", "with_clustering"]
REFERENCIA_MAPPA = "referencia/szabaly"   # referencia_generalo.py kimenete

# Rendszerek. "ar": USD / 1M token. None = nincs ár megadva.
# A modellek és árak forrásait a dolgozat forrásjegyzékében kell rögzíteni.
RENDSZEREK = {
    "OPENAI":   {"ai": "openai",   "mappa": "output/openai",
                 "ar": {"be": 0.15, "ki": 0.60}},   # gpt-4o-mini, standard
    "GEMINI":   {"ai": "gemini",   "mappa": "output/gemini",
                 "ar": {"be": 0.25, "ki": 1.50}},   # gemini-3.1-flash-lite, standard
    "DEEPSEEK": {"ai": "deepseek", "mappa": "output/deepseek",
                 "ar": {"be": 0.30, "ki": 1.20}},   # deepseek-flash, csúcsidős (konzervatív)
}

KULCSSZAVAK = {
    "Feature":  r"^\s*Feature:",
    "Scenario": r"^\s*Scenario:",
    "Outline":  r"^\s*Scenario Outline:",
    "Given":    r"^\s*Given\b",
    "When":     r"^\s*When\b",
    "Then":     r"^\s*Then\b",
}

LEPES = re.compile(r"^\s*(Given|When|Then|And|But)\b\s*(.*)$")
FORGATOKONYV = re.compile(r"^\s*Scenario( Outline)?:")


# ============================================================
# SEGÉDFÜGGVÉNYEK
# ============================================================

def argumentumok():
    p = argparse.ArgumentParser(description="Gherkin-generálás mérése")
    p.add_argument("--tartomany", default="all",
                   help="Klaszterek: 'all', tartomány (pl. 0-50) vagy lista (pl. 0,1,2)")
    p.add_argument("--rendszerek", default="openai,gemini,deepseek",
                   help="Mérendő rendszerek, vesszővel elválasztva (pl. openai,gemini)")
    return p.parse_args()


def tartomany_ertelmez(szoveg):
    szoveg = szoveg.strip().lower()
    if szoveg == "all":
        return None
    if "-" in szoveg and "," not in szoveg:
        a, b = szoveg.split("-")
        return set(range(int(a), int(b) + 1))
    return {int(x) for x in szoveg.split(",") if x.strip()}


def klaszter_meretek():
    if not os.path.exists(CLUSTER_FAJL):
        sys.exit(f"Nincs klaszterfájl: {CLUSTER_FAJL}. Az ai_generate_code mappából futtasd.")
    df = pd.read_csv(CLUSTER_FAJL)
    return df.groupby("Cluster").size().to_dict()


def elerheto(cfg, megk):
    """A generált klaszterek halmaza egy rendszer és megközelítés mappájában."""
    mappa = os.path.join(cfg["mappa"], megk)
    if not os.path.isdir(mappa):
        return set()
    halmaz = set()
    for f in glob.glob(os.path.join(mappa, "cluster_*.feature")):
        m = re.search(r"cluster_(\d+)\.feature$", f)
        if m:
            halmaz.add(int(m.group(1)))
    return halmaz


def osszevont_naplo(ai):
    """
    Összevonja a rendszer összes naplófutását. Klaszterenként és megközelítésenként
    a legfrissebb futás sorai maradnak, így minden klaszterhez pontosan egy futás tartozik.
    """
    fajlok = sorted(glob.glob(f"{EREDMENY}/token_log_{ai}_*.csv"))
    dfs = []
    for f in fajlok:
        m = re.search(r"_(\d{8}_\d{6})\.csv$", f)
        if not m:
            continue
        d = pd.read_csv(f)
        d["futas"] = m.group(1)
        dfs.append(d)
    if not dfs:
        return pd.DataFrame()
    d = pd.concat(dfs, ignore_index=True)
    legfrissebb = d.groupby(["megkozelites", "klaszter"])["futas"].transform("max")
    return d[d["futas"] == legfrissebb].copy()


def blokkok(szoveg):
    """'# Source: név' szerint szétválasztja a fájlt. A komment-sorok kimaradnak."""
    tartalom = {}
    aktualis = None
    for sor in szoveg.splitlines():
        if sor.startswith("# Source:"):
            aktualis = sor.split(":", 1)[1].strip()
            tartalom[aktualis] = []
        elif aktualis is not None and not sor.lstrip().startswith("#"):
            tartalom[aktualis].append(sor)
    return {nev: "\n".join(sorok) for nev, sorok in tartalom.items()}


def fajl_szoveg(utvonal):
    with open(utvonal, encoding="utf-8", errors="ignore") as f:
        return f.read()


# ============================================================
# SZERKEZETI MÉRÉS (GHERKIN-KIMENETEK)
# ============================================================

def szerkezet_merese(aktiv, halmaz, meret):
    sorok = []
    for nev, cfg in aktiv.items():
        for megk in MEGKOZELITESEK:
            for k in sorted(elerheto(cfg, megk) & halmaz):
                utvonal = os.path.join(cfg["mappa"], megk, f"cluster_{k}.feature")
                szoveg = fajl_szoveg(utvonal)
                sorok_lista = szoveg.splitlines()

                fejlec = re.search(r"# Tesztesetek száma:\s*(\d+)", szoveg)
                teszteset = int(fejlec.group(1)) if fejlec else szoveg.count("# Source:")

                sor = {
                    "Rendszer": nev,
                    "Megkozelites": megk,
                    "Klaszter": k,
                    "Klaszterezheto": meret.get(k, 0) >= 2,
                    "Teszteset": teszteset,
                    "Hiba": sum(1 for s in sorok_lista if s.startswith("# HIBA")),
                    "Egy_teszt_masolat": "Single test case" in szoveg,
                }
                for kulcs, minta in KULCSSZAVAK.items():
                    sor[kulcs] = sum(1 for s in sorok_lista if re.match(minta, s))
                sorok.append(sor)

    if not sorok:
        return pd.DataFrame()
    return (pd.DataFrame(sorok)
              .sort_values(["Rendszer", "Klaszter", "Megkozelites"])
              .reset_index(drop=True))


# ============================================================
# EGYEDI LÉPÉSEK (IMPLEMENTÁCIÓS MUNKA)
# ============================================================
# Egy lépés normalizálva: kisbetű, idézőjeles értékek és számok helyettesítve,
# a kulcsszó nem számít. Két lépés ugyanaz, ha a normalizált szövegük azonos.
# Ez a paraméterezett lépésekhez egy megvalósítást rendel, a szövegbeli
# apró eltérésekhez (egy betű) már külön megvalósítást.

def normalizalt_lepes(szoveg):
    s = szoveg.strip().lower()
    s = re.sub(r'"[^"]*"', "<p>", s)
    s = re.sub(r"'[^']*'", "<p>", s)
    s = re.sub(r"<[^>]+>", "<p>", s)
    s = re.sub(r"\d+(\.\d+)?", "<n>", s)
    s = re.sub(r"\s+", " ", s).rstrip(" .:;,")
    return s


def lepesek_fajlbol(szoveg):
    """(normalizált lépés) lista, a kommentek és a forgatókönyv-fejlécek kimaradnak."""
    lista = []
    for sor in szoveg.splitlines():
        if sor.lstrip().startswith("#") or FORGATOKONYV.match(sor):
            continue
        m = LEPES.match(sor)
        if m and m.group(2).strip():
            lista.append(normalizalt_lepes(m.group(2)))
    return lista


def egyedi_lepesek_merese(aktiv, halmaz):
    """
    Rendszerenként és megközelítésenként: összes lépés, egyedi lépés, ismétlődési arány.
    Az egyedi lépések a teljes halmazra vonatkoznak, nem fájlonként.
    A referencia sorát is kiszámoljuk, mint viszonyítási alapot.
    """
    sorok = []
    klaszterenkent = []

    def gyujt(nev, megk, utvonalak):
        osszes, egyedi, forgatokonyv_db = [], set(), 0
        for utvonal, k in utvonalak:
            szoveg = fajl_szoveg(utvonal)
            l = lepesek_fajlbol(szoveg)
            osszes += l
            egyedi.update(l)
            forgatokonyv_db += len(re.findall(r"(?m)^\s*Scenario( Outline)?:", szoveg))
            klaszterenkent.append({
                "Rendszer": nev, "Megkozelites": megk, "Klaszter": k,
                "Lepesek": len(l), "Egyedi_lepesek": len(set(l)),
            })
        n = len(osszes)
        sorok.append({
            "Rendszer": nev,
            "Megkozelites": megk,
            "Forgatokonyvek": forgatokonyv_db,
            "Lepesek_osszes": n,
            "Egyedi_lepesek": len(egyedi),
            "Ismetlodesi_arany": round(1 - len(egyedi) / n, 4) if n else None,
        })

    # Referencia
    ref = []
    for k in sorted(halmaz):
        p = os.path.join(REFERENCIA_MAPPA, f"cluster_{k}.feature")
        if os.path.exists(p):
            ref.append((p, k))
    if ref:
        gyujt("REFERENCIA", "szabaly", ref)

    for nev, cfg in aktiv.items():
        for megk in MEGKOZELITESEK:
            fajlok = [(os.path.join(cfg["mappa"], megk, f"cluster_{k}.feature"), k)
                      for k in sorted(elerheto(cfg, megk) & halmaz)]
            if fajlok:
                gyujt(nev, megk, fajlok)

    return pd.DataFrame(sorok), pd.DataFrame(klaszterenkent)


# ============================================================
# LEFEDETTSÉG A SZABÁLYALAPÚ REFERENCIÁHOZ
# ============================================================
# Szószintű, nem szemantikus mérték. Két szintje van:
#  - tesztenként (csak a nem klaszterezett módra, mert a klaszterezett kimenetben
#    a tesztek nem párosíthatók névvel),
#  - klaszterenként (mindkét módra): a teljes referencia-klaszter szavai és a teljes AI-klaszterfájl.
# A kontroll mindkét szinten a véletlen átfedés alapszintje.

GHERKIN_SZAVAK = {"given", "when", "then", "and", "but", "scenario", "feature",
                  "outline", "examples"}
KIZART_SZAVAK = {"the", "with", "for", "from", "that", "this", "are", "was", "were",
                 "should", "shall", "its", "into", "not", "all", "any", "per",
                 "you", "your"} | GHERKIN_SZAVAK


def tartalmi_szavak(szoveg):
    """Kisbetűs, legalább 3 karakteres szavak, a Gherkin-kulcsszavak és stopszavak nélkül."""
    return {t for t in re.findall(r"[a-z0-9]+", szoveg.lower())
            if len(t) >= 3 and t not in KIZART_SZAVAK}


def lefedettseg_tesztenkent(aktiv, halmaz):
    sorok = []
    for k in sorted(halmaz):
        ref_utvonal = os.path.join(REFERENCIA_MAPPA, f"cluster_{k}.feature")
        if not os.path.exists(ref_utvonal):
            print(f"FIGYELEM: nincs referencia a {k}. klaszterhez ({ref_utvonal}).")
            continue
        ref = blokkok(fajl_szoveg(ref_utvonal))

        for nev, cfg in aktiv.items():
            ai_utvonal = os.path.join(cfg["mappa"], "without_clustering", f"cluster_{k}.feature")
            if not os.path.exists(ai_utvonal):
                continue
            ai = blokkok(fajl_szoveg(ai_utvonal))

            for teszt, ref_szoveg in ref.items():
                ref_szavak = tartalmi_szavak(ref_szoveg)
                if not ref_szavak:
                    continue
                megvan = teszt in ai
                ai_szavak = tartalmi_szavak(ai[teszt]) if megvan else set()
                lefedettseg = len(ref_szavak & ai_szavak) / len(ref_szavak)

                kontrollok = [len(ref_szavak & tartalmi_szavak(ai[t])) / len(ref_szavak)
                              for t in ai if t != teszt]
                kontroll = sum(kontrollok) / len(kontrollok) if kontrollok else None

                sorok.append({
                    "Rendszer": nev,
                    "Megkozelites": "without_clustering",
                    "Klaszter": k,
                    "Teszt": teszt,
                    "Forras_megvan": megvan,
                    "Lefedettseg": round(lefedettseg, 4),
                    "Kontroll": round(kontroll, 4) if kontroll is not None else None,
                })
    return pd.DataFrame(sorok)


def lefedettseg_klaszterenkent(aktiv, halmaz):
    sorok = []
    kl = sorted(halmaz)
    for i, k in enumerate(kl):
        ref_utvonal = os.path.join(REFERENCIA_MAPPA, f"cluster_{k}.feature")
        if not os.path.exists(ref_utvonal):
            continue
        ref_szavak = tartalmi_szavak(fajl_szoveg(ref_utvonal))
        if not ref_szavak:
            continue

        # Kontroll: ugyanazon rendszer másik klaszterének kimenete (a következő a listában)
        kontroll_k = kl[(i + 1) % len(kl)] if len(kl) > 1 else None

        for nev, cfg in aktiv.items():
            for megk in MEGKOZELITESEK:
                ai_utvonal = os.path.join(cfg["mappa"], megk, f"cluster_{k}.feature")
                if not os.path.exists(ai_utvonal):
                    continue
                ai_szavak = tartalmi_szavak(fajl_szoveg(ai_utvonal))
                lef = len(ref_szavak & ai_szavak) / len(ref_szavak)

                kontroll = None
                if kontroll_k is not None:
                    kp = os.path.join(cfg["mappa"], megk, f"cluster_{kontroll_k}.feature")
                    if os.path.exists(kp):
                        kontroll = len(ref_szavak & tartalmi_szavak(fajl_szoveg(kp))) / len(ref_szavak)

                sorok.append({
                    "Rendszer": nev,
                    "Megkozelites": megk,
                    "Klaszter": k,
                    "Lefedettseg": round(lef, 4),
                    "Kontroll": round(kontroll, 4) if kontroll is not None else None,
                })
    return pd.DataFrame(sorok)


def lefedettseg_osszesit(df, csoport):
    if df.empty:
        return df
    return (df.groupby(["Rendszer", "Megkozelites"], as_index=False)
              .agg(Darab=(csoport, "count"),
                   Lefedettseg_atlag=("Lefedettseg", "mean"),
                   Kontroll_atlag=("Kontroll", "mean")))


# ============================================================
# TOKEN ÉS KÖLTSÉG
# ============================================================

def tokenek_merese(aktiv):
    tabla = []
    for nev, cfg in aktiv.items():
        d = osszevont_naplo(cfg["ai"])
        if d.empty:
            print(f"[{nev}] nincs naplózott adat, a token-oszlopok üresek lesznek.")
            continue
        d = d.assign(Rendszer=nev)
        ar = cfg["ar"]
        if ar:
            d["koltseg"] = (d["bemeneti_token"] / 1e6 * ar["be"]
                            + d["kimeneti_token"] / 1e6 * ar["ki"])
        else:
            d["koltseg"] = float("nan")
        tabla.append(d)
    return pd.concat(tabla, ignore_index=True) if tabla else pd.DataFrame()


# ============================================================
# ÖSSZESÍTÉSEK
# ============================================================

def osszesit(szerk, tok, halmaz):
    """Rendszerenként és megközelítésenként összesít a megadott klaszterhalmazon."""
    s = szerk[szerk["Klaszter"].isin(halmaz)] if not szerk.empty else szerk
    a = (s.groupby(["Rendszer", "Megkozelites"], as_index=False)
           .agg(Klaszterek=("Klaszter", "nunique"),
                Teszteset=("Teszteset", "sum"),
                Feature=("Feature", "sum"),
                Scenario=("Scenario", "sum"),
                Outline=("Outline", "sum"),
                Given=("Given", "sum"),
                When=("When", "sum"),
                Then=("Then", "sum"),
                Hiba=("Hiba", "sum"))) if not s.empty else pd.DataFrame()

    if tok.empty:
        return a
    t = tok[tok["klaszter"].isin(halmaz)]
    b = (t.groupby(["Rendszer", "megkozelites"], as_index=False)
           .agg(Hivas=("ido", "count"),
                Bemeneti=("bemeneti_token", "sum"),
                Kimeneti=("kimeneti_token", "sum"),
                Ido_mp=("masodperc", "sum"),
                Koltseg_usd=("koltseg", lambda x: x.sum(min_count=1))))
    b = b.rename(columns={"megkozelites": "Megkozelites"})

    if a.empty:
        return b
    return a.merge(b, on=["Rendszer", "Megkozelites"], how="outer")


def klaszterenkent(szerk, tok, halmaz):
    s = szerk[szerk["Klaszter"].isin(halmaz)] if not szerk.empty else szerk
    if tok.empty:
        return s
    t = tok[tok["klaszter"].isin(halmaz)]
    tt = (t.groupby(["Rendszer", "megkozelites", "klaszter"], as_index=False)
            .agg(Hivas=("ido", "count"),
                 Bemeneti=("bemeneti_token", "sum"),
                 Kimeneti=("kimeneti_token", "sum"),
                 Ido_mp=("masodperc", "sum"),
                 Koltseg_usd=("koltseg", lambda x: x.sum(min_count=1))))
    tt = tt.rename(columns={"megkozelites": "Megkozelites", "klaszter": "Klaszter"})
    if s.empty:
        return tt
    return s.merge(tt, on=["Rendszer", "Megkozelites", "Klaszter"], how="left")


def hianyzo_klaszterek(aktiv, halmaz):
    sorok = []
    for nev, cfg in aktiv.items():
        for megk in MEGKOZELITESEK:
            megvan = elerheto(cfg, megk) & halmaz
            hi = sorted(halmaz - megvan)
            sorok.append({
                "Rendszer": nev,
                "Megkozelites": megk,
                "Megvan": len(megvan),
                "Cel": len(halmaz),
                "Hianyzik": ", ".join(map(str, hi)) if hi else "-",
            })
    return pd.DataFrame(sorok)


def futasok_listaja(tok):
    if tok.empty:
        return pd.DataFrame(columns=["Rendszer", "Futasok"])
    return (tok.groupby("Rendszer")["futas"]
               .agg(lambda x: ", ".join(sorted(x.unique())))
               .reset_index()
               .rename(columns={"futas": "Futasok"}))


# ============================================================
# FŐPROGRAM
# ============================================================

if __name__ == "__main__":
    args = argumentumok()
    os.makedirs(EREDMENY, exist_ok=True)

    meret = klaszter_meretek()
    osszes = set(meret.keys())

    kert = tartomany_ertelmez(args.tartomany)
    tartomany = osszes if kert is None else (kert & osszes)
    if kert is not None and (kert - osszes):
        print(f"FIGYELEM: a clusters.txt nem tartalmazza: {sorted(kert - osszes)}")

    kert_rendszerek = {x.strip().upper() for x in args.rendszerek.split(",") if x.strip()}
    aktiv = {}
    for nev, cfg in RENDSZEREK.items():
        if nev not in kert_rendszerek:
            continue
        if any(elerheto(cfg, m) for m in MEGKOZELITESEK):
            aktiv[nev] = cfg
        else:
            print(f"[{nev}] nincs generált kimenet, kihagyva.")
    if not aktiv:
        sys.exit("Nincs mérhető rendszer.")

    # Főhalmaz: a tartományban, minden kiválasztott rendszerre és megközelítésre
    # meglévő klaszterek, amelyekben legalább két teszteset van.
    kozos = set(tartomany)
    for nev, cfg in aktiv.items():
        for m in MEGKOZELITESEK:
            kozos &= elerheto(cfg, m)
    fo = {k for k in kozos if meret.get(k, 0) >= 2}
    kizart = sorted(kozos - fo)

    with open(f"{EREDMENY}/fohalmaz.txt", "w", encoding="utf-8") as f:
        f.write("\n".join(str(k) for k in sorted(fo)))

    print("=" * 60)
    print(f"Tartomány: {len(tartomany)} klaszter | Főhalmaz: {len(fo)} | "
          f"Egytesztes (kizárt): {len(kizart)}")
    print(f"Rendszerek: {', '.join(aktiv.keys())}")
    print("=" * 60)

    szerk = szerkezet_merese(aktiv, tartomany, meret)
    tok = tokenek_merese(aktiv)
    hi = hianyzo_klaszterek(aktiv, tartomany)
    fut = futasok_listaja(tok)

    fo_osszes = osszesit(szerk, tok, fo)
    kieg_osszes = osszesit(szerk, tok, tartomany)
    fo_kl = klaszterenkent(szerk, tok, fo)
    kieg_kl = klaszterenkent(szerk, tok, tartomany)

    egyedi_ossz, egyedi_kl = egyedi_lepesek_merese(aktiv, fo)

    if os.path.isdir(REFERENCIA_MAPPA):
        lef_test = lefedettseg_tesztenkent(aktiv, fo)
        lef_kl = lefedettseg_klaszterenkent(aktiv, fo)
    else:
        print(f"FIGYELEM: nincs referencia ({REFERENCIA_MAPPA}). "
              f"Előbb futtasd a referencia_generalo.py-t a tartományra.")
        lef_test = pd.DataFrame()
        lef_kl = pd.DataFrame()
    lef_test_ossz = lefedettseg_osszesit(lef_test, "Teszt")
    lef_kl_ossz = lefedettseg_osszesit(lef_kl, "Klaszter")

    # Ellenőrzés: a főhalmaz minden rendszernél és megközelítésnél teljes-e
    for nev in aktiv:
        for m in MEGKOZELITESEK:
            if (fo - elerheto(aktiv[nev], m)):
                print(f"HIBA: a főhalmaz nem teljes [{nev} / {m}]")
    if not szerk.empty and szerk["Hiba"].sum() > 0:
        print(f"FIGYELEM: {int(szerk['Hiba'].sum())} hibás blokk van a kimenetekben.")

    # Mentés
    with pd.ExcelWriter(f"{EREDMENY}/meres.xlsx", engine="openpyxl") as xl:
        fo_osszes.to_excel(xl, sheet_name="fo_osszesites", index=False)
        kieg_osszes.to_excel(xl, sheet_name="kiegeszito_osszesites", index=False)
        fo_kl.to_excel(xl, sheet_name="fo_klaszterenkent", index=False)
        kieg_kl.to_excel(xl, sheet_name="kiegeszito_klaszterenkent", index=False)
        hi.to_excel(xl, sheet_name="hianyzo_klaszterek", index=False)
        fut.to_excel(xl, sheet_name="felhasznalt_futasok", index=False)
        egyedi_ossz.to_excel(xl, sheet_name="egyedi_lepesek_osszesites", index=False)
        egyedi_kl.to_excel(xl, sheet_name="egyedi_lepesek_klaszterenkent", index=False)
        lef_kl_ossz.to_excel(xl, sheet_name="lefedettseg_klaszter_osszesites", index=False)
        lef_kl.to_excel(xl, sheet_name="lefedettseg_klaszterenkent", index=False)
        lef_test_ossz.to_excel(xl, sheet_name="lefedettseg_teszt_osszesites", index=False)
        lef_test.to_excel(xl, sheet_name="lefedettseg_tesztenkent", index=False)

    fo_osszes.to_csv(f"{EREDMENY}/meres_fo_osszesites.csv", index=False, encoding="utf-8")
    kieg_osszes.to_csv(f"{EREDMENY}/meres_kiegeszito_osszesites.csv", index=False, encoding="utf-8")
    fo_kl.to_csv(f"{EREDMENY}/meres_fo_klaszterenkent.csv", index=False, encoding="utf-8")
    egyedi_ossz.to_csv(f"{EREDMENY}/meres_egyedi_lepesek.csv", index=False, encoding="utf-8")

    # Konzol
    print("\n--- Főtáblázat ---")
    print(fo_osszes.to_string(index=False))
    print("\n--- Egyedi lépések (főhalmaz) ---")
    print(egyedi_ossz.to_string(index=False) if not egyedi_ossz.empty else "nincs adat")
    print("\n--- Lefedettség, klaszterenként (főhalmaz) ---")
    print(lef_kl_ossz.to_string(index=False) if not lef_kl_ossz.empty else "nincs adat")
    print("\n--- Lefedettség, tesztenként, csak nem klaszterezett (főhalmaz) ---")
    print(lef_test_ossz.to_string(index=False) if not lef_test_ossz.empty else "nincs adat")
    print("\n--- Hiányzó klaszterek (tartomány) ---")
    print(hi.to_string(index=False))
    print("\n--- Felhasznált futások ---")
    print(fut.to_string(index=False))
    print(f"\nMentve: {EREDMENY}/meres.xlsx és a CSV fájlok")