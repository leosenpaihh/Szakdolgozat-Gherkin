<div align="center"> <img src="https://huneducation.com/wp-content/uploads/2024/05/szeged-university-logo-e1716638524452.jpeg" width="100" height="100" alt="Szegedi Tudományegyetem logója"> <h1>Gherkin alapú regressziós tesztkészletek optimalizálása AI-alapú hasonlóságvizsgálattal</h1> <strong>Lakatos Leonardó Demeter</strong><br> Programtervező informatikus BSc szakdolgozat · Szegedi Tudományegyetem<br> <sub>Témavezető: Dr. Gergely Tamás</sub> <br> <sub>Kísérleti kód, kimenetek és mérési eredmények a szakdolgozathoz.</sub> </div> <br> <div align="center"> <h3> <a href="#1-a-kísérlet-röviden">Kísérlet</a> <span> | </span> <a href="#2-mappaszerkezet">Mappaszerkezet</a> <span> | </span> <a href="#3-használat-nulláról">Használat</a> <span> | </span> <a href="#4-döntések-és-indoklásuk">Döntések</a> <span> | </span> <a href="#6-eszközök">Eszközök</a> </h3> </div> <br>

Ez a repository a szakdolgozathoz tartozó kísérleti kódot, a kísérlet kimeneteit és a mérés eredményeit tartalmazza.

## 1. A kísérlet röviden

A regressziós tesztkészlet tesztjeit (Gherkin formátumban) a korábbi munka alapján hasonlóság szerint klaszterekbe csoportosítottuk. Ezután három nagy nyelvi modellel (OpenAI, Gemini, DeepSeek) két módon generáltunk Gherkin-kódot:

- **klaszterezés nélkül:** minden teszthez külön kérést küldünk,
- **klaszterezéssel:** egy klaszter összes tesztjét egy kérésben adjuk át.

Az eredményeket három szempont szerint mérjük:

1. **szerkezet és ismétlődés:** hány Feature, Scenario és lépés készül, mennyi az ismétlődés,
2. **lefedettség:** a szabályalapú referencia tartalmi szavainak hány százaléka szerepel az AI kimenetében,
3. **költség:** a tokenhasználat, az idő és a becsült költség.

Emellett egy kézi minőségi mintát is pontozunk (1–5 skálán), hogy a számok mögötti minőséget is lássuk.

## 2. Mappaszerkezet

```
Szakdolgozat/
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

- `meres.xlsx`: a mérés fő eredménye, 12 munkalappal. Ezt használjuk a dolgozatban.
- `meres_*.csv`: a `meres.xlsx` munkalapjainak CSV-másolatai. Ezek csak kényelmi célból vannak, a `meres.xlsx` a mérvadó.
- `fohalmaz.txt`: a főhalmaz klaszterszámai (43 sor). A `gherkin_ellenorzes.py` ezt használja.
- `gherkin_ellenorzes.csv`: minden generált fájl ellenőrzési eredménye.
- `token_log_<ai>_<futás>.csv`: a generálás nyers tokennaplója. Csak azok a futások szerepelnek, amelyeket a mérés felhasznál.
- `kezi_minta.csv`: a `mintavetel.py` által kiválasztott, üres pontozólap (30 sor).
- `kezi_minta_osszevonhato_szabaly.csv`: a kitöltött kézi pontozás, az összevonhatósági oszloppal. A dolgozat ezt használja.
- `osszevonhatosag_indoklas.md`: az összevonhatósági döntés indoklása soronként.

### Kulcsfogalmak

- **Főhalmaz:** azok a klaszterek, amelyek mindhárom rendszerben és mindkét megközelítésben megvannak, és legalább két tesztet tartalmaznak. Ez az igazságos összehasonlítás alapja (43 klaszter, 251 teszt).
- **Kiegészítő halmaz:** minden klaszter a tartományban, akkor is, ha valamelyik rendszerből hiányzik. Csak kiegészítő információ, a rendszerek között nem hasonlítjuk össze.
- **Szabályalapú referencia:** a kézi referencia helyett. Determinisztikus, nem használ AI-t, a Steps mezőből készül. Ismert korlátja, hogy a táblázat cellái is lépésnek számítanak.
- **Lefedettség:** szószintű átfedés, nem szemantikus mérés. A kontroll mutatja a véletlen átfedés alapszintjét.

## 3. Használat nulláról

Minden parancsot a `ai_generate_code` mappából futtass.

### 3.1 Előkészítés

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
    
2. Telepítsd a csomagokat (mindkét rendszeren ugyanaz a parancs):
    
    ```
    python -m pip install -r ../requirements.txt
    ```
    
3. Hozz létre egy `.env` fájlt az API-kulcsokkal. A kulcsok nevét a `gherkin_generator.py` tartalmazza. **A `.env` fájlt soha ne töltsd fel és ne oszd meg.**
    

### 3.2 Futtatási sorrend

1. **Referencia generálása** (AI nélkül):
    
    ```
    python referencia_generalo.py
    ```
    
    Létrehozza a `referencia/szabaly/` mappát.
    
2. **AI-alapú generálás** (API-költséggel jár, hosszú futás):
    
    ```
    python gherkin_generator.py
    ```
    
    Létrehozza az `output/` mappát és a token-naplókat. Ha egy futás megszakad, a hiányzó klasztereket a szkript újrafuttatásával lehet pótolni.
    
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
    

## 4. Döntések és indoklásuk

- **Három AI-rendszer:** összehasonlítható, különböző árú és képességű modellek.
- **Groq kimaradt:** az ingyenes szint korlátai és a lassúság miatt nem tudtuk teljes tartományban futtatni.
- **Klaszterezés mint változó:** a klaszterezett módban kevesebb kérés kell, ezért a költség és a tokenhasználat mérhetően más.
- **DeepSeek gondolkodási mód kikapcsolva:** a belső gondolkodási tokenek torzítanák a költségmérést. A kikapcsolást próbafutással ellenőriztük.
- **Gemini gondolkodási tokenek:** a próbafutásban nem jelentek meg külön gondolkodási tokenek, ezért a költséget nem kellett korrigálni.
- **Hivatalos Gherkin-parser:** a szintaktikai ellenőrzést a gherkin-official csomag végzi. A lépések sorrendjét (Given, When, Then) a `gherkin_ellenorzes.py` saját szabályai ellenőrzik.
- **Rögzített mag (seed 42):** a kézi minta kiválasztása megismételhető.
- **Árak:** a mérés az árlista szerinti árakat használja. Az árak változhatnak, ezért a dolgozatban a dátumot is rögzíteni kell.

## 5. Külső forrás

A tesztesetek klaszterei a Kiss Virág Napsugár által készített klaszterezési munkából származnak (Doc2Vec beágyazás, KMeans klaszterezés, k=199). Ez a projekt nem tartalmazza ezt a munkát, csak a kimenetét (`cluster_analysis/clusters.txt`).

## 6. Eszközök

- **Python** és a következő csomagok: `google-genai`, `openai`, `python-dotenv`, `pandas`, `openpyxl`, `gherkin-official`.
- **API-k:** OpenAI, Google Gemini, DeepSeek.
- **Excel:** a kézi pontozáshoz és a táblázatok megtekintéséhez.

## 7. Ellenőrzés

A `referencia_generalo.py`, a `meres.py --tartomany 0-50` és a `gherkin_ellenorzes.py` újrafuttatása a repóban lévő kimenetekből ugyanazokat a fájlokat állítja elő, mint amelyek az `eredmenyek/` mappában vannak. A `meres_*.csv` fájlok a `meres.xlsx` munkalapjainak másolatai.
