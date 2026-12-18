import os
import re
import pandas as pd

# A hivatalos kimenetek helye rendszerenként. Ezeket szükség szerint módosítsd.
FORRASOK = {
    "OPENAI": "output/openai",
}
APPROACHES = ["without_clustering", "with_clustering"]

# Melyik klaszterekre számolunk: klaszter_halmaz.txt, ha van, különben 0-6
if os.path.exists("klaszter_halmaz.txt"):
    with open("klaszter_halmaz.txt", encoding="utf-8") as f:
        HALMAZ = set(int(x) for x in re.split(r"[,\s]+", f.read().strip()) if x)
else:
    HALMAZ = set(range(7))

MINTA = re.compile(r"cluster_(\d+)\.feature$")

def elemzes(utvonal):
    with open(utvonal, encoding="utf-8", errors="ignore") as f:
        sorok = [s.strip() for s in f.read().splitlines()]

    fejlec = None
    for s in sorok:
        m = re.match(r"# Tesztesetek száma:\s*(\d+)", s)
        if m:
            fejlec = int(m.group(1))
            break

    forras = sum(1 for s in sorok if s.startswith("# Source:"))
    return {
        "Teszteset": fejlec if fejlec is not None else forras,
        "Forgatokonyv": sum(1 for s in sorok if re.match(r"Scenario:", s)),
        "Forgatokonyv_outline": sum(1 for s in sorok if re.match(r"Scenario Outline:", s)),
        "Given": sum(1 for s in sorok if s.startswith("Given ")),
        "When": sum(1 for s in sorok if s.startswith("When ")),
        "Then": sum(1 for s in sorok if s.startswith("Then ")),
        "Hibas_blokk": sum(1 for s in sorok if s.startswith("# HIBA")),
    }

sorok = []
talalt = {}

for rendszer, mappa in FORRASOK.items():
    for megk in APPROACHES:
        utvonal_mappa = os.path.join(mappa, megk)
        if not os.path.isdir(utvonal_mappa):
            print(f"Hiányzik a mappa: {utvonal_mappa}")
            continue
        for fajl in sorted(os.listdir(utvonal_mappa)):
            m = MINTA.search(fajl)
            if not m:
                continue
            k = int(m.group(1))
            if k not in HALMAZ:
                continue
            adat = elemzes(os.path.join(utvonal_mappa, fajl))
            sorok.append({"Rendszer": rendszer, "Megkozelites": megk, "Klaszter": k, **adat})
            talalt.setdefault((rendszer, megk), set()).add(k)

if not sorok:
    print("Nincs feldolgozható fájl.")
    raise SystemExit

df = pd.DataFrame(sorok)
os.makedirs("eredmenyek", exist_ok=True)
df.to_csv("eredmenyek/metrics_results.csv", index=False, encoding="utf-8")

print("\nLefedettség klaszterkészletenként (cél:", sorted(HALMAZ), ")")
for (rendszer, megk), k_halmaz in talalt.items():
    hianyzik = sorted(HALMAZ - k_halmaz)
    print(f"{rendszer:7} {megk:20} megvan: {len(k_halmaz)}/{len(HALMAZ)}  hiányzik: {hianyzik}")

kozos = set.intersection(*talalt.values()) if talalt else set()
print(f"\nKözös klaszterek minden rendszerben és megközelítésben: {sorted(kozos)}")
print("Mentve: eredmenyek/metrics_results.csv")