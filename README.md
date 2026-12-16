<div align="center">

<img src="https://huneducation.com/wp-content/uploads/2024/05/szeged-university-logo-e1716638524452.jpeg" width="100" height="100" alt="Szegedi Tudományegyetem logója">

<h1>Gherkin alapú regressziós tesztkészletek optimalizálása AI-alapú hasonlóságvizsgálattal</h1>

<strong>Lakatos Leonardó Demeter</strong><br>
Programtervező informatikus BSc szakdolgozat · Szegedi Tudományegyetem, 2026<br>
<sub>Témavezető: Dr. Gergely Tamás</sub>

<h3>
<a href="#1-a-kísérlet-röviden">Kísérlet</a> ·
<a href="#2-eredmények-röviden">Eredmények</a> ·
<a href="#3-mappaszerkezet">Mappaszerkezet</a> ·
<a href="#4-használat-nulláról">Használat</a> ·
<a href="#5-döntések-és-indoklásuk">Döntések</a>
</h3>

</div>

Ez a repository a szakdolgozatomhoz tartozó kísérleti kódot, a kísérlet kimeneteit és a mérés eredményeit tartalmazza. A dolgozat minden száma az itt található fájlokból áll elő.

## 1. A kísérlet röviden

Az Apache OpenOffice kézi tesztjeit (AOOTest) egy korábbi munka hasonlóság szerint klaszterekbe sorolta. Ezekből a tesztekből három nagy nyelvi modellel (OpenAI gpt-4o-mini, Google gemini-3.1-flash-lite, DeepSeek deepseek-flash) két módon generáltam Gherkin-kódot:

- **klaszterezés nélkül:** minden teszthez külön kérést küldtem,
- **klaszterezéssel:** egy klaszter összes tesztjét egy kérésben adtam át.

A generálást a 0–50. klaszterekre futtattam. Az összehasonlítás a **főhalmazon** történik: 43 klaszter, 251 teszt (a 8 egytesztes klaszter kimarad).

Az eredményeket ezek szerint mértem:

1. **szerkezet és ismétlődés:** hány Feature, Scenario és lépés készül, mennyi az ismétlődés,
2. **lefedettség:** a szabályalapú referencia tartalmi szavainak hány százaléka szerepel az AI kimenetében,
3. **költség:** a tokenhasználat, az idő és a becsült költség.

4. **érvényesség:** szintaktikailag érvényes Gherkin-e a kimenet, és helyes-e a lépések sorrendje.

Emellett egy 30 elemű mintát kézzel is pontoztam (1–5 skálán).

## 2. Eredmények röviden

| Mutató (főhalmaz) | OpenAI | Gemini | DeepSeek |
|---|---|---|---|
| Egyedi lépések (nélküle → klaszterezéssel) | 1 625 → 377 | 1 670 → 526 | 1 530 → 637 |
| Költség, USD | 0,0443 → 0,0200 | 0,0920 → 0,0434 | 0,0873 → 0,0472 |
| Modellhívások ideje, s | 975,7 → 236,1 | 919,6 → 145,0 | 515,7 → 147,1 |
| Klaszterszintű lefedettség | 0,896 → 0,657 | 0,837 → 0,552 | 0,927 → 0,626 |

A klaszterezés minden rendszernél csökkentette a költséget, az időt és az egyedi lépések számát, de a referenciához mért lefedettség is csökkent. A részletes eredmények az `ai_generate_code/eredmenyek/meres.xlsx` fájlban vannak.

## 3. Mappaszerkezet

```
Szakdolgozat-Gherkin/
├── README.md
├── .gitignore
├── requirements.txt            a Python-csomagok
├── cluster_analysis/
│   ├── clusters.txt            a tesztesetek klaszterei (Cluster, Word)
│   ├── test_cases.txt          a tesztesetek forrása (575 AOOTest teszt)
│   ├── cluster_viewer.py       a klaszterek tesztneveinek kilistázása
│   └── cluster_results.csv     a cluster_viewer.py kimenete
└── ai_generate_code/           minden futtatható szkript ebben a mappában van
    ├── referencia_generalo.py  szabályalapú referencia-tesztek
    ├── gherkin_generator.py    AI-alapú Gherkin-generálás
    ├── mintavetel.py           kézi minőségi minta kiválasztása
    ├── meres.py                mérés, összesítések, meres.xlsx
    ├── gherkin_ellenorzes.py   szintaktikai és sorrendi ellenőrzés
    ├── referencia/szabaly/     a referencia_generalo.py kimenete
    ├── output/                 a gherkin_generator.py kimenete
    │   ├── openai/{without_clustering,with_clustering}/
    │   ├── gemini/{without_clustering,with_clustering}/
    │   └── deepseek/{without_clustering,with_clustering}/
    └── eredmenyek/             a mérés és az ellenőrzés kimenetei
```

### Fájlok és szerepük

|Fájl|Mit csinál|Bemenet|Kimenet|
|---|---|---|---|
|`requirements.txt`|a szükséges csomagok rögzítve, verziószámmal|–|–|
|`referencia_generalo.py`|szabályok alapján, AI nélkül generál egy referencia Gherkin-kódot minden klaszterhez|a tesztesetek forrása, a klaszterek|`referencia/szabaly/cluster_N.feature`|
|`gherkin_generator.py`|a három AI-val generál Gherkin-kódot, mindkét megközelítésben, és naplózza a tokeneket|a tesztesetek, a klaszterek, az API-kulcsok|`output/<ai>/<megközelítés>/cluster_N.feature`, `eredmenyek/token_log_*.csv`|
|`mintavetel.py`|rétegezett mintát választ a kézi pontozáshoz, rögzített kezdőértékű véletlenszám-generátorral|a klaszterek, a referencia és a kimenetek|`eredmenyek/kezi_minta.csv`|
|`meres.py`|összeszámolja a kimeneteket, a tokeneket és a lefedettséget, és elkészíti az Excel-táblát|a kimenetek, a referencia, a naplók|`eredmenyek/meres.xlsx`, `eredmenyek/fohalmaz.txt`, több CSV|
|`gherkin_ellenorzes.py`|ellenőrzi, hogy a generált kód érvényes Gherkin-e és a lépések sorrendje rendben van-e|a főhalmaz kimenetei|`eredmenyek/gherkin_ellenorzes.csv`|

### Az `eredmenyek` mappa

- `meres.xlsx`: a mérés fő eredménye, 12 munkalappal. A dolgozat ezt használja.
- `meres_*.csv`: a `meres.xlsx` munkalapjainak CSV-másolatai. Ezek csak kényelmi célból vannak, a `meres.xlsx` a mérvadó.
- `fohalmaz.txt`: a főhalmaz klaszterszámai (43 sor). A `gherkin_ellenorzes.py` ezt használja.
- `gherkin_ellenorzes.csv`: minden generált fájl ellenőrzési eredménye.
- `token_log_<ai>_<futás>.csv`: a generálás nyers tokennaplója. Csak azok a futások szerepelnek, amelyeket a mérés felhasznál.
- `kezi_minta.csv`: a `mintavetel.py` által kiválasztott, üres pontozólap (30 sor).
- `kezi_minta_osszevonhato_szabaly.csv`: a kitöltött kézi pontozás, az összevonhatósági oszloppal. A dolgozat ezt használja.
- `osszevonhatosag_indoklas.md`: az összevonhatósági döntés indoklása soronként.

### Kulcsfogalmak

- **Főhalmaz:** azok a klaszterek, amelyek mindhárom rendszerben és mindkét megközelítésben megvannak, és legalább két tesztet tartalmaznak. Ez az igazságos összehasonlítás alapja (43 klaszter, 251 teszt).
- **Kiegészítő halmaz:** minden klaszter a tartományban, akkor is, ha valamelyik rendszerből hiányzik. Csak kiegészítő információ, a rendszerek között nem hasonlítottam össze.
- **Szabályalapú referencia:** a kézi referencia helyett. Determinisztikus, nem használ AI-t, a Steps mezőből készül. Ismert korlátja, hogy a táblázat cellái is lépésnek számítanak.
- **Lefedettség:** szószintű átfedés, nem szemantikus mérés. A kontroll mutatja a véletlen átfedés alapszintjét.

## 4. Használat nulláról

A kísérletet Python 3.12.3 verzióval, Linux Mint 22.3 rendszeren futtattam. A virtuális környezetet a repó gyökerében hozd létre, a szkripteket pedig az `ai_generate_code` mappából futtasd.

### 4.1 Előkészítés

1. Hozz létre virtuális környezetet, és aktiváld.
    
    **Windows (PowerShell):**
    
    ```
    python -m venv .venv
    .venv\Scripts\Activate.ps1
    ```
    
    **Linux / macOS:**
    
    ```
    python3 -m venv .venv
    source .venv/bin/activate
    ```
    
2. Telepítsd a csomagokat, majd lépj be a szkriptek mappájába:
    
    ```
    python -m pip install -r requirements.txt
    cd ai_generate_code
    ```
    
3. Csak az AI-generáláshoz kell: hozz létre egy `.env` fájlt az API-kulcsokkal (`OPENAI_API_KEY`, `GEMINI_API_KEY`, `DEEPSEEK_API_KEY`). **A `.env` fájlt soha ne töltsd fel és ne oszd meg.**
    

### 4.2 Futtatási sorrend

A 2. lépés kivételével minden szkript API-kulcs és költség nélkül fut, a repóban lévő kimenetekből.

1. **Referencia generálása** (AI nélkül):
    
    ```
    python referencia_generalo.py
    ```
    
    Létrehozza a `referencia/szabaly/` mappát.
    
2. **AI-alapú generálás** (API-költséggel jár, hosszú futás):
    
    ```
    python gherkin_generator.py
    ```
    
    Indításkor megkérdezi a modellt és a klasztereket. Létrehozza az `output/` mappát és a token-naplókat. **Figyelem:** a futtatás felülírja a repóban lévő kimeneteket, ezért a dolgozat eredményeinek ellenőrzéséhez nem kell lefuttatni.
    
3. **Kézi minta kiválasztása** (egyszer, a pontozás előtt):
    
    ```
    python mintavetel.py
    ```
    
    A rögzített mag (seed 42) miatt mindig ugyanazt a 30 sort adja.
    
4. **Mérés:**
    
    ```
    python meres.py --tartomany 0-50
    ```
    
    A `--tartomany` a klaszterek tartománya. Az eredmények az `eredmenyek/` mappába kerülnek.
    
5. **Ellenőrzés:**
    
    ```
    python gherkin_ellenorzes.py
    ```
    
    A főhalmaz fájljait ellenőrzi, és az `eredmenyek/gherkin_ellenorzes.csv` fájlt írja.
    

## 5. Döntések és indoklásuk

- **Három AI-rendszer:** összehasonlítható, különböző árú és képességű modellek.
- **Groq kimaradt:** kipróbáltam, de az ingyenes szint korlátai és a lassúság miatt nem tudtam a teljes tartományon lefuttatni.
- **Klaszterezés mint változó:** a klaszterezett módban kevesebb kérés kell, ezért a költség és a tokenhasználat mérhetően más.
- **DeepSeek gondolkodási mód kikapcsolva:** a belső gondolkodási tokenek torzítanák a költségmérést. A kikapcsolást próbafutással ellenőriztem.
- **Gemini gondolkodási tokenek:** a próbafutásban nem jelentek meg külön gondolkodási tokenek, ezért a költséget nem kellett korrigálni.
- **Hivatalos Gherkin-parser:** a szintaktikai ellenőrzést a gherkin-official csomag végzi. A lépések sorrendjét (Given, When, Then) a `gherkin_ellenorzes.py` saját szabályai ellenőrzik.
- **Rögzített mag (seed 42):** a kézi minta kiválasztása megismételhető.
- **Szabályalapú referencia:** a tématervben kézi referencia szerepelt, de a teljes tesztkészlet kézi átírása nem fért bele az időbe. A szabályalapú referencia determinisztikus, és bárki megismételheti.
- **Árak:** a mérés a futtatás idején érvényes árlista szerinti árakat használja (millió tokenre: OpenAI 0,15/0,60, Gemini 0,25/1,50, DeepSeek 0,30/1,20 USD). Az árak azóta változhattak.

## 6. Külső forrás

A klaszterek Kiss Virág Napsugár szakdolgozatából származnak (*Gépi tanulás alapú elemzés tesztesetekre*, SZTE, 2025; Doc2Vec beágyazás, KMeans klaszterezés, k = 199). Ez a repó nem tartalmazza a klaszterezés kódját, csak a kimenetét (`cluster_analysis/clusters.txt`), amelyet változtatás nélkül használtam. A tesztesetek forrása az Apache OpenOffice nyilvános kézi tesztkészlete.

## 7. Eszközök

- **Python 3.12.3** és a következő csomagok: `google-genai`, `openai`, `python-dotenv`, `pandas`, `openpyxl`, `gherkin-official`.
- **API-k:** OpenAI, Google Gemini, DeepSeek.
- **Excel:** a kézi pontozáshoz és a táblázatok megtekintéséhez.

## 8. Ellenőrzés

A `referencia_generalo.py`, a `meres.py --tartomany 0-50` és a `gherkin_ellenorzes.py` újrafuttatása a repóban lévő kimenetekből ugyanazokat a fájlokat állítja elő, mint amelyek az `eredmenyek/` mappában vannak. A `meres_*.csv` fájlok a `meres.xlsx` munkalapjainak másolatai.
