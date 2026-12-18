import pandas as pd

df = pd.read_csv("token_log.csv")
df = df[df["ai"] == "openai"]

df["koltseg_usd"] = (df["bemeneti_token"] / 1_000_000) * 0.15 \
                  + (df["kimeneti_token"] / 1_000_000) * 0.60

print(df.groupby("megkozelites")[["bemeneti_token", "kimeneti_token", "koltseg_usd"]].sum())
print("Összes költség (USD):", round(df["koltseg_usd"].sum(), 4))