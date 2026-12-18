import pandas as pd

tests = pd.read_csv('../cluster_analysis/test_cases.txt', sep=';')
row = tests.iloc[0]
raw = f"{row['Name']};{row['Summary']};{row['Preconditions']};{row['Steps']}"

prompt = f"""Convert the following test case to Gherkin format.

STRICT RULES:
- Output ONLY valid Gherkin code, nothing else
- Start directly with "Feature:"
- Do NOT add any explanations, notes, or comments after the Gherkin code
- Do NOT use markdown formatting (no ###, ####, **text**)
- Do NOT add "Here is...", "Note that...", "This representation..." or similar text
- Use only: Feature, Background, Scenario, Scenario Outline, Given, When, Then, And, But, Examples

Test case:
{raw}"""

with open("prompt_ellenorzes.txt", "w", encoding="utf-8") as f:
    f.write(prompt)
print("Mentve: prompt_ellenorzes.txt")