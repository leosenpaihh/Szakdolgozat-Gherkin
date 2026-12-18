import os
import sys
import shutil
import datetime
import pandas as pd

LOG_FILE = "token_log.csv"
VALASZTAS = {"1": "gemini", "2": "groq", "3": "openai"}

# Védelem: csak az ai_generate_code mappából lehet futtatni
if not os.path.isdir("output"):
    print("Hiba: az 'output' mappa nem található.")
    print("Ezt a szkriptet az ai_generate_code mappából futtasd.")
    sys.exit(1)

print("Melyik AI kimenetét archiváljuk?")
for kulcs, nev in VALASZTAS.items():
    print(f"  {kulcs}. {nev}")
valasz = input("Válassz (1/2/3): ").strip()

if valasz not in VALASZTAS:
    print("Érvénytelen választás, a program leáll.")
    sys.exit(1)

AI = VALASZTAS[valasz]
stamp = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
cel = f"archivum_{AI}_{stamp}"
os.makedirs(cel, exist_ok=True)

# 1. A kimeneti mappa áthelyezése
kimenet = f"output/{AI}"
if os.path.exists(kimenet):
    shutil.move(kimenet, os.path.join(cel, AI))
    print("Áthelyezve:", kimenet)
else:
    print("Nincs ilyen mappa, kihagyva:", kimenet)

# 2. A napló: teljes biztonsági másolat, majd csak ennek az AI-nak a sorai mennek el
if os.path.exists(LOG_FILE):
    shutil.copy(LOG_FILE, os.path.join(cel, "token_log_biztonsagi_masolat.csv"))

    df = pd.read_csv(LOG_FILE)
    maszk = df["ai"] == AI
    if maszk.any():
        df[maszk].to_csv(os.path.join(cel, f"token_log_{AI}.csv"), index=False)
        df[~maszk].to_csv(LOG_FILE, index=False)
        print(f"Napló: {maszk.sum()} sor áthelyezve, a többi a helyén maradt.")
    else:
        print("A naplóban nincs ehhez az AI-hoz tartozó sor.")
else:
    print("Nincs token_log.csv, kihagyva.")

print("Archívum:", cel)