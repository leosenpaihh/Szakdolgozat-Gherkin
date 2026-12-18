import os
import pandas as pd

# Mappák ahol a generált fájlok vannak
BASE_DIR = "output"
AI_PROVIDERS = ["openai", "groq"]  # add hozzá "gemini"-t ha kész
APPROACHES = ["without_clustering", "with_clustering"]
CLUSTERS = [0, 1, 2, 3, 4, 5]  # a te klasztereid

results = []

for ai in AI_PROVIDERS:
    for approach in APPROACHES:
        for cluster_id in CLUSTERS:
            path = f"{BASE_DIR}/{ai}/{approach}/cluster_{cluster_id}.feature"

            if not os.path.exists(path):
                continue

            with open(path, 'r', encoding='utf-8', errors='ignore') as f:
                content = f.read()

            results.append({
                "AI": ai.upper(),
                "Megkozelites": approach,
                "Klaszter": cluster_id,
                "Sorok": len(content.split('\n')),
                "Feature": content.count('Feature:'),
                "Scenario": content.count('Scenario:'),
                "Scenario Outline": content.count('Scenario Outline:'),
                "Background": content.count('Background:'),
                "Given": content.count('Given '),
                "When": content.count('When '),
                "Then": content.count('Then '),
            })

df = pd.DataFrame(results)
print(df.to_string())
df.to_csv("metrics_results.csv", index=False)
print("\nElmentve: metrics_results.csv")