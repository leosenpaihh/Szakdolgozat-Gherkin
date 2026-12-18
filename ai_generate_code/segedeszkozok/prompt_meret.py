import pandas as pd

tests = pd.read_csv('../cluster_analysis/test_cases.txt', sep=';')
clusters = pd.read_csv('../cluster_analysis/clusters.txt')

for k in range(7):
    idx = clusters[clusters['Cluster'] == k]['Word'].tolist()
    szoveg = "\n".join(
        f"{r['Name']};{r['Summary']};{r['Preconditions']};{r['Steps']}"
        for r in (tests.iloc[i] for i in idx))
    print(f"Klaszter {k}: {len(idx)} teszt, ~{len(szoveg)//4} token (becslés)")