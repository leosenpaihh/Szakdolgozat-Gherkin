"""
Szabályalapú referencia Gherkin-fájlok előállítása a forrás tesztek lépéseiből.

Nincs LLM-hívás: determinisztikus szabály, ugyanazt alkalmazza minden klaszterre.
Ez NEM kézzel írt és NEM AI-generált referencia.

Szabály tesztenként (a test_cases.txt 'Steps' mezőjéből):
  - első lépés akciója             -> Given
  - köztes lépések akciói          -> When
  - utolsó lépés akciója           -> When
  - utolsó lépés elvárt eredménye  -> Then
  - egylépéses tesztnél: Given = akció, Then = elvárt eredmény

Futtatás (az ai_generate_code mappából):
  python referencia_generalo.py                 # összes klaszter (0-198)
  python referencia_generalo.py --tartomany 0-50
"""

import argparse
import ast
import os

import pandas as pd

CLUSTERS_PATH = '../cluster_analysis/clusters.txt'
TESTS_PATH = '../cluster_analysis/test_cases.txt'
OUTPUT_DIR = 'referencia/szabaly'

FALLBACK_THEN = 'the step should succeed'


METADATA_ACTIONS = {'Manual', 'Automated', 'Automatic', 'Requirements', 'None'}
METADATA_PREFIXES = ('Importance', 'Test Focus', 'Testsuite set', 'Expected Result',
                     'Feature first available')


def clean(text):
    """Nem törő szóközök cseréje, többszörös szóközök összevonása."""
    return ' '.join(str(text).replace('\xa0', ' ').split())


def parse_steps(raw):
    """
    A 'Steps' mező [akció, elvárás] párokat tartalmaz Python-listaként.
    A forrásban vannak nem lépés jellegű sorok (üres akció, fejléc, metaadat
    mint 'Manual' / 'Importance:'). Ezeket kihagyjuk.
    """
    if pd.isna(raw):
        return []
    try:
        steps = ast.literal_eval(raw)
    except (ValueError, SyntaxError):
        return []

    result = []
    for step in steps:
        if not isinstance(step, (list, tuple)) or len(step) == 0:
            continue
        action = clean(step[0])
        expected = clean(step[1]) if len(step) > 1 else ''

        if not action:
            continue
        if action in METADATA_ACTIONS or action.startswith(METADATA_PREFIXES):
            continue
        if expected.startswith(METADATA_PREFIXES) or expected == 'None':
            continue

        result.append((action, expected))
    return result


def scenario_for_test(name, steps):
    """Egy teszt Scenario blokkja a szabály szerint."""
    title = name.replace('.html', '').replace('_', ' ')
    lines = [f"    Scenario: {title}"]

    if len(steps) == 1:
        action, expected = steps[0]
        lines.append(f"        Given {action}")
        lines.append(f"        Then {expected or FALLBACK_THEN}")
        return "\n".join(lines)

    first_action, _ = steps[0]
    lines.append(f"        Given {first_action}")
    for action, _ in steps[1:]:
        lines.append(f"        When {action}")
    _, last_expected = steps[-1]
    lines.append(f"        Then {last_expected or FALLBACK_THEN}")
    return "\n".join(lines)


def parse_range(text, all_ids):
    if text == 'all':
        return all_ids
    lo, hi = map(int, text.split('-'))
    return [c for c in all_ids if lo <= c <= hi]


def main():
    parser = argparse.ArgumentParser(description='Szabályalapú referencia Gherkin-fájlok')
    parser.add_argument('--tartomany', default='all',
                        help="'all' vagy klaszter-tartomány, pl. 0-50")
    args = parser.parse_args()

    clusters = pd.read_csv(CLUSTERS_PATH)
    tests = pd.read_csv(TESTS_PATH, sep=';')

    all_ids = sorted(clusters['Cluster'].unique().tolist())
    ids = parse_range(args.tartomany, all_ids)

    os.makedirs(OUTPUT_DIR, exist_ok=True)

    total_tests = 0
    skipped = []

    for cid in ids:
        word_idxs = clusters.loc[clusters['Cluster'] == cid, 'Word'].astype(int).tolist()

        blocks = []
        for idx in word_idxs:
            row = tests.iloc[idx]
            steps = parse_steps(row['Steps'])
            if not steps:
                skipped.append(row['Name'])
                continue
            blocks.append(
                f"# Source: {row['Name']}\n"
                f"{scenario_for_test(row['Name'], steps)}\n"
            )
            total_tests += 1

        path = os.path.join(OUTPUT_DIR, f'cluster_{cid}.feature')
        with open(path, 'w', encoding='utf-8') as f:
            f.write(f"# Cluster: {cid}\n")
            f.write("# Referencia: szabalyalapu\n")
            f.write(f"# Tesztesetek száma: {len(blocks)}\n\n")
            f.write(f"Feature: Cluster {cid}\n\n")
            f.write("\n".join(blocks))

    print(f"Klaszterek: {len(ids)} | tesztesetek: {total_tests} | "
          f"kihagyva (üres Steps): {len(skipped)}")
    print(f"Mentve: {OUTPUT_DIR}/")
    if skipped:
        print("Kihagyott tesztek:", skipped)


if __name__ == '__main__':
    main()