import os
import pandas as pd

df = pd.read_csv("token_log.csv")
os.makedirs("eredmenyek", exist_ok=True)

for ai, reszlet in df.groupby("ai"):
    ut = f"eredmenyek/token_log_{ai}.csv"
    reszlet.to_csv(ut, index=False)
    print(f"{ai}: {len(reszlet)} sor -> {ut}")