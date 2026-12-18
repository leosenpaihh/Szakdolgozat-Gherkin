import pandas as pd

df = pd.read_csv("token_log.csv")
df["osszes_token"] = df["bemeneti_token"] + df["kimeneti_token"]

# Klaszterenként, rendszerenként, megközelítésenként
klaszter_szint = df.groupby(["ai", "megkozelites", "klaszter"]).agg(
    hivasok=("ido", "count"),
    bemeneti=("bemeneti_token", "sum"),
    kimeneti=("kimeneti_token", "sum"),
    osszes=("osszes_token", "sum"),
    ido_mp=("masodperc", "sum"),
).reset_index()
klaszter_szint.to_csv("token_klaszter_szint.csv", index=False)

# Végösszeg rendszerenként és megközelítésenként
osszes = df.groupby(["ai", "megkozelites"]).agg(
    klaszterek=("klaszter", "nunique"),
    hivasok=("ido", "count"),
    osszes_token=("osszes_token", "sum"),
    ido_mp=("masodperc", "sum"),
).reset_index()
osszes.to_csv("token_osszesites.csv", index=False)

print(klaszter_szint.to_string(index=False))
print()
print(osszes.to_string(index=False))