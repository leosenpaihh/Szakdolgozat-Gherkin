"""
A teljes kísérlet elemzése (fő kísérlet + kontrollkísérlet).

Mit csinál:
  1. Előállítja a második, "teljes" szabályalapú referenciát, amely minden lépés
     elvárt eredményét megtartja (referencia/teljes/). Az eredeti referencia
     (referencia/szabaly/) csak az utolsó elvárt eredményt tartotta meg.
  2. Fő kísérlet: mind a 199 klaszter, három modell, két megközelítés
     (tesztenként / klaszterenként). A páros összehasonlítás a legalább kéttesztes
     113 klaszteren történik.
  3. Kontrollkísérlet: 113 csoport, öt feltétel + az eredeti klaszterezett futás.
  4. Leíró statisztika: átlag, szórás, ferdeség, páros hatásméret (Cohen-féle d_z),
     a kimutatható legkisebb hatás 80%-os statisztikai erő mellett.
     Szignifikanciatesztet szándékosan nem végez.
  5. Klaszterminőség: klaszterenkénti sziluett és belső koszinusz-hasonlóság
     összevetése a megtakarítással (Spearman-féle rangkorreláció, leíró jelleggel).

Futtatás az ai_generate_code mappából:
  python elemzes.py
Kimenet: eredmenyek/elemzes/*.csv és referencia/teljes/ (az ábrákat az abrak.py készíti)
"""

import ast
import glob
import os
import re
import sys
from collections import defaultdict

import numpy as np
import pandas as pd

CLUSTERS_PATH = "../cluster_analysis/clusters.txt"
TESTS_PATH = "../cluster_analysis/test_cases.txt"
EMB_PATH = "../cluster_analysis/doc2vec_embeddings.txt"
EREDMENY = "eredmenyek"
KI = os.path.join(EREDMENY, "elemzes")
REF_V1 = "referencia/szabaly"
REF_V2 = "referencia/teljes"

MODELLEK = ["openai", "gemini", "deepseek"]
MODELL_NEV = {"openai": "GPT-4o mini", "gemini": "Gemini 3.1 Flash-Lite", "deepseek": "DeepSeek Flash"}
ARAK = {"openai": (0.15, 0.60), "gemini": (0.25, 1.50), "deepseek": (0.30, 1.20)}  # USD / 1M token

KONTROLL_FELTETELEK = ["hasonlo_utasitassal_r2", "hasonlo_utasitassal_r3", "veletlen_utasitassal",
                       "hasonlo_utasitas_nelkul", "veletlen_utasitas_nelkul"]

# ============================================================
# Szöveges mérőfüggvények (ezeket a tesztek/test_elemzes.py ellenőrzi)
# ============================================================

LEPES = re.compile(r"^\s*(Given|When|Then|And|But)\b\s*(.*)$")
FORGATOKONYV = re.compile(r"^\s*Scenario( Outline)?:")
OUTLINE = re.compile(r"^\s*Scenario Outline:")
SIMA_FK = re.compile(r"^\s*Scenario:")
EXAMPLES = re.compile(r"^\s*Examples:")
BACKGROUND = re.compile(r"^\s*Background:")
FEATURE = re.compile(r"^\s*Feature:")
TABLA = re.compile(r"^\s*\|")

GHERKIN_SZAVAK = {"given", "when", "then", "and", "but", "scenario", "feature",
                  "outline", "examples", "background"}
STOPSZAVAK = {"the", "with", "for", "from", "that", "this", "are", "was", "were",
              "should", "shall", "its", "into", "all", "any", "per", "you", "your"}
TAGADO_SZAVAK = {"not", "no", "never", "cannot", "without", "none"}


def normalizalt_lepes(szoveg):
    """Kisbetű; idézőjeles értékek, <paraméterek> és számok helyettesítve; a kulcsszó nem számít."""
    s = szoveg.strip().lower()
    s = re.sub(r'"[^"]*"', "<p>", s)
    s = re.sub(r"'[^']*'", "<p>", s)
    s = re.sub(r"<[^>]+>", "<p>", s)
    s = re.sub(r"\d+(\.\d+)?", "<n>", s)
    s = re.sub(r"\s+", " ", s).rstrip(" .:;,")
    return s


def lepesek(szoveg):
    """A fájl összes lépése normalizálva (kommentek és táblázatsorok nélkül)."""
    lista = []
    for sor in szoveg.splitlines():
        if sor.lstrip().startswith("#") or TABLA.match(sor):
            continue
        m = LEPES.match(sor)
        if m and m.group(2).strip():
            lista.append(normalizalt_lepes(m.group(2)))
    return lista


def ismetlodesi_arany(lista):
    """R = 1 - egyedi / összes. Üres listára None."""
    return round(1 - len(set(lista)) / len(lista), 4) if lista else None


def szerkezet(szoveg):
    """Forgatókönyvek, vázlatok, Examples-adatsorok, lépések és kifejtett lépések száma.

    A kifejtett lépésszám azt adja meg, hány lépés futna le végrehajtáskor:
    egy Scenario Outline lépései annyiszor számítanak, ahány adatsor van az Examples
    táblázataiban; a Background lépései minden forgatókönyvben lefutnak.
    """
    sorok = [s for s in szoveg.splitlines() if not s.lstrip().startswith("#")]
    fk = vazlat = adatsor = lepes_db = 0
    hatter_lepes = 0
    kifejtett = 0
    allapot = None          # 'hatter', 'sima', 'vazlat'
    akt_lepes = 0
    akt_sorok = 0
    tablaban = False
    fejlec_volt = False

    def lezar():
        nonlocal kifejtett
        if allapot == "sima":
            kifejtett += akt_lepes + hatter_lepes
        elif allapot == "vazlat":
            kifejtett += (akt_lepes + hatter_lepes) * max(akt_sorok, 1)

    for sor in sorok:
        if FEATURE.match(sor):
            continue
        if BACKGROUND.match(sor):
            lezar(); allapot = "hatter"; akt_lepes = 0; tablaban = False
            continue
        if OUTLINE.match(sor):
            lezar(); allapot = "vazlat"; fk += 1; vazlat += 1
            akt_lepes = 0; akt_sorok = 0; tablaban = False
            continue
        if SIMA_FK.match(sor):
            lezar(); allapot = "sima"; fk += 1
            akt_lepes = 0; akt_sorok = 0; tablaban = False
            continue
        if EXAMPLES.match(sor):
            tablaban = True; fejlec_volt = False
            continue
        if TABLA.match(sor):
            if tablaban and allapot == "vazlat":
                if fejlec_volt:
                    akt_sorok += 1; adatsor += 1
                else:
                    fejlec_volt = True
            continue
        m = LEPES.match(sor)
        if m and m.group(2).strip():
            lepes_db += 1
            if allapot == "hatter":
                hatter_lepes += 1
            else:
                akt_lepes += 1
    lezar()
    return {"forgatokonyv": fk, "vazlat": vazlat, "adatsor": adatsor,
            "lepes": lepes_db, "kifejtett_lepes": kifejtett}


def tartalmi_szavak(szoveg):
    """Kisbetűs tartalmi szavak; a tagadószavakat MEGTARTJA (a "n't" alakot is "not"-tá alakítja)."""
    s = szoveg.lower().replace("n't", " not").replace("cannot", "can not")
    szavak = set()
    for t in re.findall(r"[a-z0-9]+", s):
        if t in TAGADO_SZAVAK:
            szavak.add(t)
        elif len(t) >= 3 and t not in STOPSZAVAK and t not in GHERKIN_SZAVAK:
            szavak.add(t)
    return szavak


def lefedes(ref, gen):
    """A referencia tartalmi szavainak hányada szerepel a generált szövegben (recall)."""
    return len(ref & gen) / len(ref) if ref else None


def jaccard(ref, gen):
    """Jaccard-hasonlóság: közös szavak / összes szó a két halmazban."""
    u = ref | gen
    return len(ref & gen) / len(u) if u else None


def komment_nelkul(szoveg):
    """A '#'-tal kezdődő sorok (fejlécek, forrásjelölők) eltávolítása."""
    return "\n".join(s for s in szoveg.splitlines() if not s.lstrip().startswith("#"))


def tagadas_van(szoveg):
    return bool(tartalmi_szavak(szoveg) & TAGADO_SZAVAK)


def szintaxis_rendben(szoveg):
    from gherkin.parser import Parser
    from gherkin.token_scanner import TokenScanner
    try:
        Parser().parse(TokenScanner(szoveg))
        return True
    except Exception:
        return False


def blokk_szintaxis(szoveg):
    """A '# Source:' blokkokra bontott (tesztenkénti) fájlban az önmagukban elemezhető blokkok aránya.
    A tesztenkénti fájl egészként azért nem elemezhető, mert a generátor több Feature-t fűz egymás után."""
    bl = blokkok(szoveg)
    if not bl:
        return None
    return sum(szintaxis_rendben(t) for t in bl.values()) / len(bl)


def konvencio_elteresek(szoveg):
    """Given-When-Then konvenciótól való eltérések forgatókönyvenként (NEM szintaktikai hiba).
    Visszaad: (forgatókönyvek száma, eltérő forgatókönyvek száma)."""
    fk_lista, akt, hatter, hatterben = [], None, [], False
    for sor in szoveg.splitlines():
        if sor.lstrip().startswith("#"):
            continue
        if FEATURE.match(sor):
            hatter, hatterben = [], False
            continue
        if BACKGROUND.match(sor):
            hatterben = True
            continue
        if FORGATOKONYV.match(sor):
            hatterben = False
            if akt is not None:
                fk_lista.append(akt)
            akt = list(hatter)
            continue
        m = LEPES.match(sor)
        if m:
            (hatter if hatterben else (akt if akt is not None else [])).append(m.group(1))
    if akt is not None:
        fk_lista.append(akt)
    elteres = 0
    for kulcsok in fk_lista:
        tenyl = []
        for k in kulcsok:
            tenyl.append(tenyl[-1] if k in ("And", "But") and tenyl else k)
        rossz = (not tenyl or tenyl[0] != "Given"
                 or any(a in ("When", "Then") and b == "Given" for a, b in zip(tenyl, tenyl[1:]))
                 or tenyl[-1] == "When")
        elteres += rossz
    return len(fk_lista), elteres


def blokkok(szoveg, jelolo="# Source:"):
    """A fájl szétválasztása a '# Source: név' sorok mentén."""
    tart, akt = {}, None
    for sor in szoveg.splitlines():
        if sor.startswith(jelolo):
            akt = sor.split(":", 1)[1].strip()
            tart[akt] = []
        elif akt is not None and not sor.lstrip().startswith("#"):
            tart[akt].append(sor)
    return {k: "\n".join(v) for k, v in tart.items()}


# ============================================================
# Referenciák
# ============================================================

METADATA_ACTIONS = {"Manual", "Automated", "Automatic", "Requirements", "None"}
METADATA_PREFIXES = ("Importance", "Test Focus", "Testsuite set", "Expected Result",
                     "Feature first available")


def _clean(t):
    return " ".join(str(t).replace("\xa0", " ").split())


def lepes_parok(raw):
    """A 'Steps' mező [akció, elvárás] párjai, a referencia_generalo.py szabályaival szűrve."""
    if pd.isna(raw):
        return []
    try:
        steps = ast.literal_eval(raw)
    except (ValueError, SyntaxError):
        return []
    out = []
    for st in steps:
        if not isinstance(st, (list, tuple)) or not st:
            continue
        a = _clean(st[0]); e = _clean(st[1]) if len(st) > 1 else ""
        if not a or a in METADATA_ACTIONS or a.startswith(METADATA_PREFIXES):
            continue
        if e.startswith(METADATA_PREFIXES) or e == "None":
            continue
        out.append((a, e))
    return out


def teljes_referencia_forgatokonyv(nev, parok):
    """Második referencia: minden lépés elvárt eredménye Then-ként megmarad."""
    cim = nev.replace(".html", "").replace("_", " ")
    sorok = [f"    Scenario: {cim}"]
    for i, (a, e) in enumerate(parok):
        sorok.append(f"        {'Given' if i == 0 else 'When'} {a}")
        if e:
            sorok.append(f"        Then {e}")
    if len(sorok) == 2 or not any(s.strip().startswith("Then") for s in sorok):
        sorok.append("        Then the step should succeed")
    return "\n".join(sorok)


def referenciak_betoltese(tests, clusters):
    """Tesztnév -> (v1 szöveg, v2 szöveg). A v2 fájlokat ki is írja."""
    v1 = {}
    for f in glob.glob(os.path.join(REF_V1, "cluster_*.feature")):
        v1.update(blokkok(open(f, encoding="utf-8").read()))
    v2 = {}
    os.makedirs(REF_V2, exist_ok=True)
    for cid in sorted(clusters["Cluster"].unique()):
        idx = clusters.loc[clusters["Cluster"] == cid, "Word"].astype(int).tolist()
        bl = []
        for i in idx:
            r = tests.iloc[i]
            p = lepes_parok(r["Steps"])
            if not p:
                continue
            sz = teljes_referencia_forgatokonyv(r["Name"], p)
            v2[r["Name"]] = sz
            bl.append(f"# Source: {r['Name']}\n{sz}\n")
        with open(os.path.join(REF_V2, f"cluster_{cid}.feature"), "w", encoding="utf-8") as f:
            f.write(f"# Cluster: {cid}\n# Referencia: teljes (minden elvart eredmeny)\n"
                    f"# Tesztesetek száma: {len(bl)}\n\nFeature: Cluster {cid}\n\n" + "\n".join(bl))
    return v1, v2


# ============================================================
# Naplók
# ============================================================

def generalasi_naplo(ai, meretek):
    """A fő kísérlet tokennaplói. Klaszterenként és megközelítésenként a legfrissebb
    futástól visszafelé gyűjti a sorokat, amíg az elvárt hívásszám össze nem jön
    (tesztenként: a klaszter mérete; klaszterenként: 1). Így a megszakított és
    folytatott futások részei is helyesen összeállnak, duplikáció nélkül."""
    fajlok = []
    for f in glob.glob(f"{EREDMENY}/token_log_{ai}_*.csv"):
        m = re.search(r"_(\d{8}_\d{6})\.csv$", f)
        if m:
            d = pd.read_csv(f); d["futas"] = m.group(1); fajlok.append(d)
    d = pd.concat(fajlok, ignore_index=True)
    ki, hiany = [], []
    for (megk, k), g in d.groupby(["megkozelites", "klaszter"]):
        cel = meretek.get(k, 0) if megk == "without_clustering" else 1
        gyujt = []
        for fut in sorted(g["futas"].unique(), reverse=True):
            sor = g[g["futas"] == fut]
            if sum(len(x) for x in gyujt) + len(sor) <= cel:
                gyujt.append(sor)
            if sum(len(x) for x in gyujt) == cel:
                break
        n = sum(len(x) for x in gyujt)
        if n != cel:
            hiany.append((ai, megk, k, n, cel))
        ki.extend(gyujt)
    return pd.concat(ki, ignore_index=True), hiany


def kontroll_naplo(ai, idoszak="uj"):
    fajlok = []
    for f in glob.glob(f"{EREDMENY}/kontroll_token_log_{ai}_*.csv"):
        m = re.search(r"_(\d{8}_\d{6})\.csv$", f)
        if not m:
            continue
        regi = m.group(1) < "20261218_000000"   # a 2026-12-17-i, 43 csoportos előfutás
        if (idoszak == "uj" and regi) or (idoszak == "regi" and not regi):
            continue
        d = pd.read_csv(f)
        if len(d):
            d["futas"] = m.group(1); fajlok.append(d)
    if not fajlok:
        return pd.DataFrame()
    d = pd.concat(fajlok, ignore_index=True)
    d = d.sort_values("futas").drop_duplicates(["feltetel", "csoport"], keep="last")
    return d


def koltseg(ai, be, ki):
    p = ARAK[ai]
    return (be * p[0] + ki * p[1]) / 1e6


# ============================================================
# Statisztika (leíró)
# ============================================================

def leiro(x):
    x = pd.Series(x, dtype=float).dropna()
    return {"n": len(x), "atlag": x.mean(), "szoras": x.std(ddof=1), "median": x.median(),
            "ferdeseg": x.skew(), "min": x.min(), "max": x.max()}


def paros(a, b):
    """b - a páros különbsége: átlag, szórás, ferdeség, d_z, kimutatható legkisebb d_z (80%)."""
    from statsmodels.stats.power import TTestPower
    a = pd.Series(a, dtype=float); b = pd.Series(b, dtype=float)
    ok = a.notna() & b.notna()
    d = (b - a)[ok]
    n = len(d)
    sd = d.std(ddof=1)
    dz = d.mean() / sd if sd and sd > 0 else np.nan
    tp = TTestPower()
    mde = tp.solve_power(nobs=n, alpha=0.05, power=0.8, alternative="two-sided") if n > 2 else np.nan
    ero = tp.power(effect_size=abs(dz), nobs=n, alpha=0.05) if n > 2 and not np.isnan(dz) else np.nan
    return {"n": n, "kulonbseg_atlag": d.mean(), "kulonbseg_szoras": sd,
            "kulonbseg_ferdeseg": d.skew(), "javult_db": int((d < 0).sum()), "romlott_db": int((d > 0).sum()),
            "d_z": dz, "kimutathato_legkisebb_dz_80": mde, "ero_a_mert_hatasra": ero}


# ============================================================
# Főprogram
# ============================================================

def fajl(p):
    return open(p, encoding="utf-8", errors="ignore").read() if os.path.exists(p) else None


def szoveg_metrikak(szoveg, ref1, ref2):
    if szoveg is None:
        return {}
    l = lepesek(szoveg)
    sz = szerkezet(szoveg)
    gw = tartalmi_szavak(komment_nelkul(szoveg))   # a '# Source:' / '# Teszt:' fejlécsorok tesztneveit nem számoljuk
    r1, r2 = tartalmi_szavak(ref1), tartalmi_szavak(ref2)
    fk, elt = konvencio_elteresek(szoveg)
    return {"lepesek": len(l), "egyedi_lepesek": len(set(l)), "ismetlodes": ismetlodesi_arany(l),
            **sz, "lefedes_v1": lefedes(r1, gw), "lefedes_v2": lefedes(r2, gw),
            "jaccard_v1": jaccard(r1, gw), "jaccard_v2": jaccard(r2, gw),
            "feature_db": len(re.findall(r"(?m)^\s*Feature:", komment_nelkul(szoveg))),
            "szintaxis_ok": szintaxis_rendben(szoveg), "blokk_szintaxis_arany": blokk_szintaxis(szoveg),
            "fk_konv": fk, "fk_konv_elteres": elt,
            "hiba": "# HIBA" in szoveg}


def main():
    os.makedirs(os.path.join(KI, "abrak"), exist_ok=True)
    clusters = pd.read_csv(CLUSTERS_PATH)
    tests = pd.read_csv(TESTS_PATH, sep=";")
    meretek = clusters.groupby("Cluster").size().to_dict()
    tagok = {k: [tests.iloc[i]["Name"] for i in g["Word"].astype(int)]
             for k, g in clusters.groupby("Cluster")}
    tobb = sorted(k for k, n in meretek.items() if n >= 2)
    v1, v2 = referenciak_betoltese(tests, clusters)
    ref_cl = lambda nevek, v: "\n".join(v.get(n, "") for n in nevek)

    # ---------------- Fő kísérlet ----------------
    sorok, hianyok = [], []
    for ai in MODELLEK:
        nap, h = generalasi_naplo(ai, meretek)
        hianyok += h
        tok = nap.groupby(["megkozelites", "klaszter"]).agg(
            hivas=("ido", "count"), be=("bemeneti_token", "sum"),
            ki=("kimeneti_token", "sum"), mp=("masodperc", "sum")).reset_index()
        for megk in ["without_clustering", "with_clustering"]:
            for k in sorted(meretek):
                sz = fajl(f"output/{ai}/{megk}/cluster_{k}.feature")
                m = szoveg_metrikak(sz, ref_cl(tagok[k], v1), ref_cl(tagok[k], v2))
                t = tok[(tok.megkozelites == megk) & (tok.klaszter == k)]
                be = int(t.be.sum()) if len(t) else 0
                kk = int(t.ki.sum()) if len(t) else 0
                sorok.append({"modell": ai, "megkozelites": megk, "klaszter": k, "meret": meretek[k],
                              "tobbtesztes": meretek[k] >= 2, "szakasz": "0-50" if k <= 50 else "51-198",
                              "hivas": int(t.hivas.sum()) if len(t) else 0, "be_token": be,
                              "ki_token": kk, "koltseg_usd": koltseg(ai, be, kk),
                              "ido_mp": float(t.mp.sum()) if len(t) else 0.0, **m})
    fo = pd.DataFrame(sorok)
    fo.to_csv(f"{KI}/fo_klaszterenkent.csv", index=False)
    pd.DataFrame(hianyok, columns=["modell", "megk", "klaszter", "talalt", "elvart"]).to_csv(
        f"{KI}/naplo_hianyok.csv", index=False)
    print(f"Fő kísérlet: {len(fo)} sor; naplóhiány: {len(hianyok)}")

    # tesztenkénti lefedés és tagadás-megőrzés (csak a tesztenkénti módban párosítható névvel)
    tsor = []
    for ai in MODELLEK:
        for k in tobb:
            sz = fajl(f"output/{ai}/without_clustering/cluster_{k}.feature")
            if sz is None:
                continue
            bl = blokkok(sz)
            for n in tagok[k]:
                if n not in v2 or n not in bl:
                    continue
                g = tartalmi_szavak(bl[n])
                r2 = tartalmi_szavak(v2[n])
                tsor.append({"modell": ai, "klaszter": k, "teszt": n,
                             "lefedes_v1": lefedes(tartalmi_szavak(v1.get(n, "")), g),
                             "lefedes_v2": lefedes(r2, g), "jaccard_v2": jaccard(r2, g),
                             "ref_tagadas": bool(r2 & TAGADO_SZAVAK), "gen_tagadas": bool(g & TAGADO_SZAVAK)})
    pd.DataFrame(tsor).to_csv(f"{KI}/fo_tesztenkent.csv", index=False)

    # összesítés: 113 többtesztes klaszter, modellenként és megközelítésenként
    f2 = fo[fo.tobbtesztes]
    def osszesit(df, kulcsok):
        out = []
        for key, g in df.groupby(kulcsok):
            ls = []
            for ai_, megk_, k_ in zip(g.modell, g.megkozelites, g.klaszter):
                sz = fajl(f"output/{ai_}/{megk_}/cluster_{k_}.feature")
                ls += lepesek(sz) if sz else []
            out.append({**dict(zip(kulcsok, key if isinstance(key, tuple) else (key,))),
                        "klaszter_db": len(g), "teszt_db": int(g.meret.sum()), "hivas": int(g.hivas.sum()),
                        "be_token": int(g.be_token.sum()), "ki_token": int(g.ki_token.sum()),
                        "koltseg_usd": g.koltseg_usd.sum(), "ido_mp": g.ido_mp.sum(),
                        "forgatokonyv": int(g.forgatokonyv.sum()), "vazlat": int(g.vazlat.sum()),
                        "lepes": int(g.lepes.sum()), "kifejtett_lepes": int(g.kifejtett_lepes.sum()),
                        "egyedi_lepes_halmaz": len(set(ls)), "ismetlodes_halmaz": ismetlodesi_arany(ls),
                        "lefedes_v1_atl": g.lefedes_v1.mean(), "lefedes_v2_atl": g.lefedes_v2.mean(),
                        "jaccard_v2_atl": g.jaccard_v2.mean(),
                        "szintaxis_ok_arany": g.szintaxis_ok.mean(),
                        "blokk_szintaxis_atl": g.blokk_szintaxis_arany.mean(),
                        "konv_elteres_arany": g.fk_konv_elteres.sum() / max(g.fk_konv.sum(), 1),
                        "hibas_fajl": int(g.hiba.sum())})
        return pd.DataFrame(out)
    osszesit(f2, ["modell", "megkozelites"]).to_csv(f"{KI}/fo_osszesites_113.csv", index=False)
    osszesit(f2, ["modell", "megkozelites", "szakasz"]).to_csv(f"{KI}/fo_osszesites_szakaszonkent.csv", index=False)
    osszesit(fo, ["modell", "megkozelites"]).to_csv(f"{KI}/fo_osszesites_199.csv", index=False)

    # páros statisztika klaszterenként (113)
    ps = []
    for ai in MODELLEK:
        w = f2[(f2.modell == ai) & (f2.megkozelites == "without_clustering")].set_index("klaszter")
        c = f2[(f2.modell == ai) & (f2.megkozelites == "with_clustering")].set_index("klaszter")
        for met in ["ki_token", "be_token", "koltseg_usd", "ismetlodes", "lefedes_v1", "lefedes_v2",
                    "jaccard_v2", "kifejtett_lepes", "lepes"]:
            r = paros(w[met], c[met])
            r.update({"modell": ai, "metrika": met,
                      "tesztenkent_atlag": w[met].mean(), "tesztenkent_szoras": w[met].std(),
                      "tesztenkent_ferdeseg": w[met].skew(),
                      "klaszterezve_atlag": c[met].mean(), "klaszterezve_szoras": c[met].std(),
                      "klaszterezve_ferdeseg": c[met].skew()})
            ps.append(r)
        rel = (c["ki_token"] - w["ki_token"]) / w["ki_token"]
        ps.append({"modell": ai, "metrika": "ki_token_relativ_valtozas", **{f"rel_{k}": v for k, v in leiro(rel).items()}})
    pd.DataFrame(ps).to_csv(f"{KI}/fo_paros_statisztika.csv", index=False)

    # ---------------- Kontrollkísérlet ----------------
    cs = pd.read_csv(f"{EREDMENY}/kontroll_csoportok_teljes.csv")
    csop = {(r.csoportositas, r.csoport): [tests.iloc[int(i)]["Name"] for i in str(r.teszt_indexek).split()]
            for r in cs.itertuples()}
    ksor = []
    for ai in MODELLEK:
        kn = kontroll_naplo(ai)
        gn, _ = generalasi_naplo(ai, meretek)
        for k in tobb:
            # tesztenkénti és eredeti klaszterezett (r1) a fő kísérletből
            for felt, megk in [("tesztenkent", "without_clustering"), ("hasonlo_utasitassal_r1", "with_clustering")]:
                t = gn[(gn.megkozelites == megk) & (gn.klaszter == k)]
                sz = fajl(f"output/{ai}/{megk}/cluster_{k}.feature")
                nev = csop[("hasonlo", k)]
                ksor.append({"modell": ai, "feltetel": felt, "csoport": k, "meret": meretek[k],
                             "be_token": int(t.bemeneti_token.sum()), "ki_token": int(t.kimeneti_token.sum()),
                             "koltseg_usd": koltseg(ai, t.bemeneti_token.sum(), t.kimeneti_token.sum()),
                             **szoveg_metrikak(sz, ref_cl(nev, v1), ref_cl(nev, v2))})
            for felt in KONTROLL_FELTETELEK:
                sz = fajl(f"output_kontroll_teljes/{ai}/{felt}/group_{k}.feature")
                if sz is None or "# HIBA" in sz:
                    continue
                t = kn[(kn.feltetel == felt) & (kn.csoport == k)] if len(kn) else pd.DataFrame()
                if not len(t):
                    continue
                nev = csop[("veletlen" if felt.startswith("veletlen") else "hasonlo", k)]
                ksor.append({"modell": ai, "feltetel": felt, "csoport": k, "meret": meretek[k],
                             "be_token": int(t.bemeneti_token.sum()), "ki_token": int(t.kimeneti_token.sum()),
                             "koltseg_usd": koltseg(ai, t.bemeneti_token.sum(), t.kimeneti_token.sum()),
                             **szoveg_metrikak(sz, ref_cl(nev, v1), ref_cl(nev, v2))})
    ko = pd.DataFrame(ksor)
    ko.to_csv(f"{KI}/kontroll_csoportonkent.csv", index=False)

    ko_ossz = []
    for (ai, felt), g in ko.groupby(["modell", "feltetel"]):
        ls = []
        for k in g.csoport:
            p = (f"output/{ai}/{'without_clustering' if felt == 'tesztenkent' else 'with_clustering'}/cluster_{k}.feature"
                 if felt in ("tesztenkent", "hasonlo_utasitassal_r1")
                 else f"output_kontroll_teljes/{ai}/{felt}/group_{k}.feature")
            ls += lepesek(fajl(p))
        tpt = g.ki_token / g.meret
        ko_ossz.append({"modell": ai, "feltetel": felt, "csoport_db": len(g), "teszt_db": int(g.meret.sum()),
                        "be_token": int(g.be_token.sum()), "ki_token": int(g.ki_token.sum()),
                        "koltseg_usd": g.koltseg_usd.sum(),
                        "ki_token_per_teszt_atlag": tpt.mean(), "ki_token_per_teszt_szoras": tpt.std(),
                        "ki_token_per_teszt_ferdeseg": tpt.skew(),
                        "lepes": int(g.lepes.sum()), "kifejtett_lepes": int(g.kifejtett_lepes.sum()),
                        "vazlat": int(g.vazlat.sum()), "ismetlodes_halmaz": ismetlodesi_arany(ls),
                        "ismetlodes_csoport_atl": g.ismetlodes.mean(),
                        "lefedes_v2_atl": g.lefedes_v2.mean(), "jaccard_v2_atl": g.jaccard_v2.mean(),
                        "szintaxis_ok_arany": g.szintaxis_ok.mean(),
                        "tobb_feature_fajl": int((g.feature_db > 1).sum())})
    pd.DataFrame(ko_ossz).to_csv(f"{KI}/kontroll_osszesites.csv", index=False)

    # páros kontrasztok csoportonként (a véletlen csoport méretben párosított)
    kontrasztok = [
        ("kotegeles (azonos tesztek, utasitas nelkul)", "tesztenkent", "hasonlo_utasitas_nelkul"),
        ("utasitas hatasa hasonlo csoportban", "hasonlo_utasitas_nelkul", "hasonlo_utasitassal_r1"),
        ("utasitas hatasa veletlen csoportban", "veletlen_utasitas_nelkul", "veletlen_utasitassal"),
        ("csoportositas hatasa utasitassal", "veletlen_utasitassal", "hasonlo_utasitassal_r1"),
        ("csoportositas hatasa utasitas nelkul", "veletlen_utasitas_nelkul", "hasonlo_utasitas_nelkul"),
        ("ismetles r1 -> r2", "hasonlo_utasitassal_r1", "hasonlo_utasitassal_r2"),
        ("ismetles r2 -> r3", "hasonlo_utasitassal_r2", "hasonlo_utasitassal_r3"),
        ("teljes klaszterezett vs tesztenkent", "tesztenkent", "hasonlo_utasitassal_r1"),
    ]
    kp = []
    for ai in MODELLEK:
        g = ko[ko.modell == ai]
        for met in ["ki_token", "ismetlodes", "lefedes_v2", "kifejtett_lepes"]:
            piv = g.pivot_table(index="csoport", columns="feltetel", values=met)
            for nev, a, b in kontrasztok:
                if a in piv and b in piv:
                    kp.append({"modell": ai, "metrika": met, "kontraszt": nev, "a": a, "b": b, **paros(piv[a], piv[b])})
            if all(c in piv for c in ["hasonlo_utasitassal_r1", "veletlen_utasitassal",
                                      "hasonlo_utasitas_nelkul", "veletlen_utasitas_nelkul"]):
                inter = ((piv["hasonlo_utasitassal_r1"] - piv["veletlen_utasitassal"])
                         - (piv["hasonlo_utasitas_nelkul"] - piv["veletlen_utasitas_nelkul"]))
                kp.append({"modell": ai, "metrika": met, "kontraszt": "kolcsonhatas (csoportositas x utasitas)",
                           "a": "0", "b": "interakcio", **paros(pd.Series(0.0, index=inter.index), inter)})
        # ismétlések közötti ingadozás: csoportonkénti variációs együttható
        piv = g.pivot_table(index="csoport", columns="feltetel", values="ki_token")
        rr = [c for c in ["hasonlo_utasitassal_r1", "hasonlo_utasitassal_r2", "hasonlo_utasitassal_r3"] if c in piv]
        if len(rr) == 3:
            cv = piv[rr].std(axis=1, ddof=1) / piv[rr].mean(axis=1)
            kp.append({"modell": ai, "metrika": "ki_token", "kontraszt": "ismetlesek variacios egyutthatoja (r1-r3)",
                       **{f"cv_{k}": v for k, v in leiro(cv).items()}})
    pd.DataFrame(kp).to_csv(f"{KI}/kontroll_kontrasztok.csv", index=False)

    # 2026-12-17-i, 43 csoportos OpenAI-előfutás összevetése ugyanazokkal a csoportokkal (ismétlési stabilitás)
    regi = kontroll_naplo("openai", idoszak="regi")
    uj = kontroll_naplo("openai")
    if len(regi):
        osz = []
        for felt in KONTROLL_FELTETELEK:
            a = regi[regi.feltetel == felt].set_index("csoport")["kimeneti_token"]
            b = uj[uj.feltetel == felt].set_index("csoport")["kimeneti_token"]
            if felt.startswith("veletlen"):
                # a régi futás véletlen csoportjai a 43-as halmazból készültek, más tesztekkel: csak összeg
                osz.append({"feltetel": felt, "csoport_db": len(a), "regi_ossz": a.sum(),
                            "uj_ossz_ugyanezen_csoportokon": b.reindex(a.index).sum(), "megjegyzes": "mas tesztosszetetel"})
            else:
                osz.append({"feltetel": felt, "csoport_db": len(a), "regi_ossz": a.sum(),
                            "uj_ossz_ugyanezen_csoportokon": b.reindex(a.index).sum(), **paros(a, b.reindex(a.index))})
        pd.DataFrame(osz).to_csv(f"{KI}/kontroll_elofutas_osszevetes.csv", index=False)

    # ---------------- Klaszterminőség ----------------
    if os.path.exists(EMB_PATH):
        from sklearn.metrics import silhouette_samples, silhouette_score
        from scipy.stats import spearmanr
        emb = {}
        for l in open(EMB_PATH):
            w, v = l.strip().split(": ")
            emb[int(w)] = np.array([float(x) for x in v.strip("()").split(", ")])
        X = np.array([emb[i] for i in range(len(tests))])
        lab = np.empty(len(tests), int)
        lab[clusters["Word"].astype(int)] = clusters["Cluster"]
        sil = silhouette_samples(X, lab)
        Xn = X / np.linalg.norm(X, axis=1, keepdims=True)
        kq = []
        for k in tobb:
            idx = np.where(lab == k)[0]
            S = Xn[idx] @ Xn[idx].T
            kq.append({"klaszter": k, "meret": len(idx), "sziluett": sil[idx].mean(),
                       "belso_koszinusz": S[np.triu_indices(len(idx), 1)].mean()})
        kq = pd.DataFrame(kq)
        kor = []
        for ai in MODELLEK:
            w = f2[(f2.modell == ai) & (f2.megkozelites == "without_clustering")].set_index("klaszter")
            c = f2[(f2.modell == ai) & (f2.megkozelites == "with_clustering")].set_index("klaszter")
            q = kq.set_index("klaszter")
            q[f"{ai}_ki_rel"] = (c.ki_token - w.ki_token) / w.ki_token
            q[f"{ai}_ism_kul"] = c.ismetlodes - w.ismetlodes
            kq = q.reset_index()
            for m in ["sziluett", "belso_koszinusz", "meret"]:
                for cel in [f"{ai}_ki_rel", f"{ai}_ism_kul"]:
                    ok = kq[[m, cel]].dropna()
                    rho = spearmanr(ok[m], ok[cel]).statistic
                    kor.append({"modell": ai, "minoseg": m, "cel": cel, "n": len(ok), "spearman_rho": rho})
        kq.to_csv(f"{KI}/klaszterminoseg.csv", index=False)
        pd.DataFrame(kor).to_csv(f"{KI}/klaszterminoseg_korrelacio.csv", index=False)
        with open(f"{KI}/klaszterminoseg_osszesites.txt", "w", encoding="utf-8") as f:
            f.write(f"sziluett_euklideszi_199={silhouette_score(X, lab):.4f}\n")
            f.write(f"sziluett_koszinusz_199={silhouette_score(X, lab, metric='cosine'):.4f}\n")

    print("Kész:", KI)


if __name__ == "__main__":
    sys.exit(main())
