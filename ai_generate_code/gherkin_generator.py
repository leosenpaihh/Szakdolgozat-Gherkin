from google import genai
from openai import OpenAI
from dotenv import load_dotenv, find_dotenv
import pandas as pd
import os
import time
import sys
import csv
import datetime

CURRENT_MODE = None      # "without_clustering" vagy "with_clustering"
CURRENT_CLUSTER = None

# Módosult log_call függvény: Minden AI-nak külön token_log fájl.
RUN_ID = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")


def log_call(ai, pt, ct, sec):
    os.makedirs("eredmenyek", exist_ok=True)
    utvonal = f"eredmenyek/token_log_{ai}_{RUN_ID}.csv"
    ujfajl = not os.path.exists(utvonal)
    with open(utvonal, "a", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        if ujfajl:
            w.writerow(["ido", "ai", "megkozelites", "klaszter",
                        "bemeneti_token", "kimeneti_token", "masodperc"])
        w.writerow([datetime.datetime.now().isoformat(timespec="seconds"),
                    ai, CURRENT_MODE, CURRENT_CLUSTER, pt, ct, round(sec, 2)])

# .env betöltése (a projekt gyökeréből, a szkript mappájától felfelé keres)
load_dotenv(find_dotenv())

# API kulcsok beolvasása a .env fájlból
GEMINI_API_KEY = os.getenv("GEMINI_API_KEY")
DEEPSEEK_API_KEY = os.getenv("DEEPSEEK_API_KEY")
OPENAI_API_KEY = os.getenv("OPENAI_API_KEY")

# Modellek
GEMINI_MODEL = "gemini-3.1-flash-lite"
OPENAI_MODEL = "gpt-4o-mini"
DEEPSEEK_MODEL = "deepseek-flash"          # DeepSeek-V4.1-Flash-1017
DEEPSEEK_BASE_URL = "https://api.deepseek.com"

# Gondolkodási mód kikapcsolása, hogy a kimeneti token összehasonlítható legyen
# az OpenAI-modellel. Ha a próbafutás hibát ad, állítsd False-ra és dokumentáld.
DEEPSEEK_THINKING_OFF = True


for nev, kulcs in [("GEMINI_API_KEY", GEMINI_API_KEY),
                   ("OPENAI_API_KEY", OPENAI_API_KEY),
                   ("DEEPSEEK_API_KEY", DEEPSEEK_API_KEY)]:
    if not kulcs:
        raise RuntimeError(f"Hiányzik a {nev} a .env fájlból.")

gemini_client = genai.Client(api_key=GEMINI_API_KEY)
openai_client = OpenAI(api_key=OPENAI_API_KEY)
deepseek_client = OpenAI(api_key=DEEPSEEK_API_KEY, base_url=DEEPSEEK_BASE_URL)

# Fájlok beolvasása
clusters = pd.read_csv('../cluster_analysis/clusters.txt')
tests = pd.read_csv('../cluster_analysis/test_cases.txt', sep=';')

# Összes elérhető klaszter a fájlból
ALL_CLUSTERS = sorted(clusters['Cluster'].unique().tolist())

# ============================================================
# AI VÁLASZTÓ
# ============================================================
print("=" * 50)
AI_PROVIDER = None
while AI_PROVIDER is None:
    print("Melyik AI-t használjuk?")
    print(f"  1. Gemini   ({GEMINI_MODEL})")
    print(f"  2. OpenAI   ({OPENAI_MODEL})")
    print(f"  3. DeepSeek ({DEEPSEEK_MODEL})")
    ai_valasztas = input("Válassz (1/2/3): ").strip()

    if ai_valasztas == "1":
        AI_PROVIDER = "gemini"
    elif ai_valasztas == "2":
        AI_PROVIDER = "openai"
    elif ai_valasztas == "3":
        AI_PROVIDER = "deepseek"
    else:
        print("Érvénytelen választás!\n")

# ============================================================
# KLASZTER VÁLASZTÓ
# ============================================================
print(f"\nÖsszes elérhető klaszter: {len(ALL_CLUSTERS)} db (0-{ALL_CLUSTERS[-1]})")
print("Melyik klasztereket dolgozzuk fel?")
print("  'all'     → összes klaszter")
print("  '0,1,2'   → megadott klaszterek")
print("  '0-10'    → klaszter tartomány")
klaszter_input = input("Klaszterek: ").strip()

if klaszter_input.lower() == 'all':
    TARGET_CLUSTERS = ALL_CLUSTERS
elif '-' in klaszter_input and ',' not in klaszter_input:
    try:
        start, end = klaszter_input.split('-')
        TARGET_CLUSTERS = list(range(int(start.strip()), int(end.strip()) + 1))
    except:
        print("Érvénytelen tartomány! A program leáll.")
        sys.exit(1)
elif ',' in klaszter_input:
    try:
        TARGET_CLUSTERS = [int(x.strip()) for x in klaszter_input.split(',')]
    except:
        print("Érvénytelen klaszter lista! A program leáll.")
        sys.exit(1)
else:
    try:
        TARGET_CLUSTERS = [int(klaszter_input)]
    except:
        print("Érvénytelen választás! A program leáll.")
        sys.exit(1)

# Ellenőrzés hogy léteznek-e a megadott klaszterek
invalid = [c for c in TARGET_CLUSTERS if c not in ALL_CLUSTERS]
if invalid:
    print(f"Ezek a klaszterek nem léteznek: {invalid}")
    print("A program leáll.")
    sys.exit(1)

print(f"\nAI: {AI_PROVIDER.upper()}")
print(f"Klaszterek száma: {len(TARGET_CLUSTERS)} db")
print(f"Klaszterek: {TARGET_CLUSTERS}")
print("=" * 50)

# ============================================================
# FÜGGVÉNYEK
# ============================================================
def clean_gherkin(text):
    text = text.replace("```gherkin", "").replace("```", "")
    return text.strip()

def generate_with_gemini(prompt):
    for attempt in range(3):
        try:
            t0 = time.time()
            response = gemini_client.models.generate_content(
                model="gemini-3.1-flash-lite",
                contents=prompt
            )
            log_call("gemini",
                     response.usage_metadata.prompt_token_count,
                     response.usage_metadata.candidates_token_count,
                     time.time() - t0)
            return clean_gherkin(response.text)
        except Exception as e:
            if "429" in str(e) or "503" in str(e):
                wait_time = 60 * (attempt + 1)
                print(f"      Gemini limit, várakozás {wait_time} mp...")
                time.sleep(wait_time)
            else:
                raise e
    return "# HIBA: Gemini nem tudott generálni"

def generate_with_deepseek(prompt):
    extra = {"thinking": {"type": "disabled"}} if DEEPSEEK_THINKING_OFF else {}
    for attempt in range(3):
        try:
            t0 = time.time()
            response = deepseek_client.chat.completions.create(
                model=DEEPSEEK_MODEL,
                messages=[{"role": "user", "content": prompt}],
                extra_body=extra
            )
            log_call("deepseek",
                     response.usage.prompt_tokens,
                     response.usage.completion_tokens,
                     time.time() - t0)
            return clean_gherkin(response.choices[0].message.content)
        except Exception as e:
            if "429" in str(e) or "503" in str(e):
                wait_time = 30 * (attempt + 1)
                print(f"      DeepSeek limit, várakozás {wait_time} mp...")
                time.sleep(wait_time)
            else:
                raise e
    return "# HIBA: DeepSeek nem tudott generálni"

def generate_with_openai(prompt):
    for attempt in range(3):
        try:
            t0 = time.time()
            response = openai_client.chat.completions.create(
                model="gpt-4o-mini",
                messages=[{"role": "user", "content": prompt}]
            )
            log_call("openai",
                     response.usage.prompt_tokens,
                     response.usage.completion_tokens,
                     time.time() - t0)
            return clean_gherkin(response.choices[0].message.content)
        except Exception as e:
            if "429" in str(e) or "503" in str(e):
                wait_time = 30 * (attempt + 1)
                print(f"      OpenAI limit, várakozás {wait_time} mp...")
                time.sleep(wait_time)
            else:
                raise e
    return "# HIBA: OpenAI nem tudott generálni"

def generate(prompt):
    if AI_PROVIDER == "gemini":
        return generate_with_gemini(prompt)
    elif AI_PROVIDER == "openai":
        return generate_with_openai(prompt)
    else:
        return generate_with_deepseek(prompt)


def get_test_case_raw(row_idx):
    if row_idx < len(tests):
        row = tests.iloc[row_idx]
        return f"{row['Name']};{row['Summary']};{row['Preconditions']};{row['Steps']}"
    return None

def generate_without_clustering(test_raw):
    prompt = f"""Convert the following test case to Gherkin format.

STRICT RULES:
- Output ONLY valid Gherkin code, nothing else
- Start directly with "Feature:"
- Do NOT add any explanations, notes, or comments after the Gherkin code
- Do NOT use markdown formatting (no ###, ####, **text**)
- Do NOT add "Here is...", "Note that...", "This representation..." or similar text
- Use only: Feature, Background, Scenario, Scenario Outline, Given, When, Then, And, But, Examples

Test case:
{test_raw}"""
    return generate(prompt)

def generate_with_clustering(cluster_tests):
    combined = "\n\n".join([f"Test case {i+1}:\n{t}" for i, t in enumerate(cluster_tests)])
    prompt = f"""Convert the following test cases to Gherkin format.

STRICT RULES:
- Output ONLY valid Gherkin code, nothing else
- Start directly with "Feature:"
- Do NOT add any explanations, notes, or comments after the Gherkin code
- Do NOT use markdown formatting (no ###, ####, **text**)
- Do NOT add "Here is...", "Note that...", "This representation..." or similar text
- Use only: Feature, Background, Scenario, Scenario Outline, Given, When, Then, And, But, Examples
- Avoid redundancy and use Scenario Outline where possible

Test cases:
{combined}"""
    return generate(prompt)

# ============================================================
# OUTPUT MAPPÁK LÉTREHOZÁSA
# ============================================================
os.makedirs(f'output/{AI_PROVIDER}/without_clustering', exist_ok=True)
os.makedirs(f'output/{AI_PROVIDER}/with_clustering', exist_ok=True)

# ============================================================
# FŐPROGRAM
# ============================================================
for cluster_id in TARGET_CLUSTERS:
    CURRENT_CLUSTER = cluster_id
    cluster_tests_idx = clusters[clusters['Cluster'] == cluster_id]['Word'].tolist()
    print(f"\n=== Klaszter {cluster_id} ({len(cluster_tests_idx)} teszteset) ===")

    raw_tests = []
    for idx in cluster_tests_idx:
        raw = get_test_case_raw(idx)
        if raw:
            raw_tests.append(raw)
            test_name = tests.iloc[idx]['Name']
            print(f"  {test_name}")

    if not raw_tests:
        print("  Nincs feldolgozható teszteset!")
        continue

    CURRENT_MODE = "without_clustering"
    # --- KLASZTEREZÉS NÉLKÜLI GENERÁLÁS ---
    print(f"\n  Klaszterezés nélküli generálás ({len(raw_tests)} teszteset)...")
    output_path = f'output/{AI_PROVIDER}/without_clustering/cluster_{cluster_id}.feature'

    # Megnézi hány teszteset van már kész
    already_done = 0
    if os.path.exists(output_path):
        with open(output_path, 'r', encoding='utf-8') as f:
            already_done = f.read().count('# Source:')
        if already_done > 0:
            print(f"  Már {already_done} teszteset kész, folytatás...")

    # Fejléc írása ha új fájl
    if already_done == 0:
        with open(output_path, 'w', encoding='utf-8') as f:
            f.write(f"# Cluster: {cluster_id}\n")
            f.write(f"# AI: {AI_PROVIDER.upper()}\n")
            f.write(f"# Tesztesetek száma: {len(raw_tests)}\n\n")

    for i, raw in enumerate(raw_tests):
        test_name = tests.iloc[cluster_tests_idx[i]]['Name']

        if i < already_done:
            print(f"    {i+1}/{len(raw_tests)}: {test_name} - kész, kihagyva")
            continue

        print(f"    {i+1}/{len(raw_tests)}: {test_name}")
        try:
            result = generate_without_clustering(raw)
        except Exception as e:
            print(f"    HIBA: {e}")
            result = f"# HIBA: {e}"

        # Azonnal menti!
        with open(output_path, 'a', encoding='utf-8') as f:
            f.write(f"# Source: {test_name}\n{result}\n\n")

        time.sleep(1)

    print(f"  Mentve: {output_path}")

    CURRENT_MODE = "with_clustering"
    # --- KLASZTEREZÉSSEL GENERÁLÁS ---
    output_path_with = f'output/{AI_PROVIDER}/with_clustering/cluster_{cluster_id}.feature'

    if os.path.exists(output_path_with) and "# HIBA" not in open(output_path_with, encoding='utf-8').read():
        print("  Klaszterezett kimenet már kész, kihagyva")
        continue

    if len(raw_tests) < 2:
        print(f"\n  Csak 1 teszteset - klaszterezés nem lehetséges!")
        with open(output_path_with, 'w', encoding='utf-8') as f:
            f.write(f"# Cluster: {cluster_id}\n")
            f.write(f"# AI: {AI_PROVIDER.upper()}\n")
            f.write(f"# Tesztesetek száma: {len(raw_tests)}\n")
            f.write(f"# Note: Single test case - clustering not possible\n\n")
            with open(output_path, 'r', encoding='utf-8') as src:
                f.write(src.read())
        print(f"  Mentve: {output_path_with}")
    else:
        print(f"\n  Klaszterezéssel generálás ({len(raw_tests)} teszteset egyszerre)...")
        try:
            with_result = generate_with_clustering(raw_tests)
            with open(output_path_with, 'w', encoding='utf-8') as f:
                f.write(f"# Cluster: {cluster_id}\n")
                f.write(f"# AI: {AI_PROVIDER.upper()}\n")
                f.write(f"# Tesztesetek száma: {len(raw_tests)}\n\n")
                f.write(with_result)
            print(f"  Mentve: {output_path_with}")
        except Exception as e:
            print(f"  HIBA a klaszterezéses generálásnál: {e}")
            with open(output_path_with, 'w', encoding='utf-8') as f:
                f.write(f"# Cluster: {cluster_id}\n")
                f.write(f"# AI: {AI_PROVIDER.upper()}\n")
                f.write(f"# HIBA: {e}\n")

    time.sleep(2)

print("\n=== KÉSZ! Eredmények az output mappában. ===")