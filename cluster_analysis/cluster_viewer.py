import pandas as pd

# Fájlok beolvasása
clusters = pd.read_csv('clusters.txt')
tests = pd.read_csv('test_cases.txt', sep=';')

# Összekapcsolás
result = []
for _, row in clusters.iterrows():
    cluster_id = row['Cluster']
    word_idx = row['Word']
    if word_idx < len(tests):
        test_name = tests['Name'].iloc[word_idx]
        result.append({
            'Cluster': cluster_id,
            'Sor': word_idx,
            'Teszteset': test_name
        })

df = pd.DataFrame(result)

# Kiírás klaszterenként
for cluster_id in sorted(df['Cluster'].unique()):
    cluster_tests = df[df['Cluster'] == cluster_id]
    print(f"\n=== Klaszter {cluster_id} ({len(cluster_tests)} teszteset) ===")
    for _, row in cluster_tests.iterrows():
        print(f"  {row['Teszteset']}")

# Mentés
df.to_csv('cluster_results.csv', index=False, encoding='utf-8')
print("\nElmentve: cluster_results.csv")