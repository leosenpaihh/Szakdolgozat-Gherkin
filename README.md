<div align="center"> <img src="https://huneducation.com/wp-content/uploads/2024/05/szeged-university-logo-e1716638524452.jpeg" width="100" height="100" alt="Szegedi Tudományegyetem logója"> <h1>Gherkin alapú regressziós tesztkészletek optimalizálása AI-alapú hasonlóságvizsgálattal</h1> <strong>Lakatos Leonardó Demeter</strong><br> Programtervező informatikus BSc szakdolgozat · Szegedi Tudományegyetem<br> <sub>Témavezető: Dr. Gergely Tamás adjunktus, Dr. Szatmári Attila adjunktus</sub> <br> <sub>Kísérleti kód, kimenetek és mérési eredmények a szakdolgozathoz.</sub> </div> <br>
 
Ez a repository a szakdolgozathoz tartozó kísérleti kódot, a modellek kimeneteit és a mérés eredményeit tartalmazza. A dolgozatban szereplő számok és ábrák mind az itt lévő adatokból állnak elő.
 
## 1. A kísérlet röviden
 
Az Apache OpenOffice nyilvános kézi tesztkészletének (AOOTest, 575 teszt) hasonlóság szerinti csoportjait (Doc2Vec és k-means, 199 klaszter) egy korábbi szakdolgozatból vettem át. Három kisebb nyelvi modellel (GPT-4o mini, Gemini 3.1 Flash-Lite, DeepSeek Flash) két módon generáltam Gherkin-kódot, mind a 199 klaszterre:
 
- **tesztenként:** minden teszt külön kérésben,
- **klaszterenként:** egy klaszter összes tesztje egy kérésben, redundancia-utasítással.
 
Mivel a két megközelítés egyszerre több dologban eltér, egy **kontrollkísérlet** is készült a 113 legalább kéttesztes klaszteren: a csoport vagy hasonló, vagy véletlen (seed = 42), a prompt vagy tartalmazza a redundancia-utasítást, vagy nem, és az eredeti feltételt kétszer megismételtem.
 
A kimeneteket költség (token, idő), szerkezet, ismétlődés, két szabályalapú referenciához mért szólefedés és Jaccard-hasonlóság, a tagadószavak jelenlétének megőrzése és formai érvényesség szerint mértem. Egy 30 elemű mintát kézzel is pontoztam.
 
## 2. Mappaszerkezet
 
```
├── requirements.txt              a Python-csomagok, verziószámmal
├── cluster_analysis/
│   ├── clusters.txt              a tesztek klaszterei (Cluster, Word)
│   ├── doc2vec_embeddings.txt    a tesztek Doc2Vec-beágyazásai (a sziluett számításához)
│   └── test_cases.txt            a tesztek forrása
└── ai_generate_code/             minden futtatható szkript ebben a mappában van
    ├── referencia_generalo.py    a v1 szabályalapú referencia (a v2-t az elemzes.py állítja elő)
    ├── gherkin_generator.py      a fő kísérlet: generálás a három modellel
    ├── kontroll_kiserlet.py      a kontrollkísérlet
    ├── elemzes.py                a v2 referencia, a teljes mérés és statisztika (a dolgozat számai)
    ├── abrak.py                  a dolgozat ábrái
    ├── mintavetel.py             a kézi minta kiválasztása a 0–50. klaszterből (seed = 42)
    ├── meres.py, gherkin_ellenorzes.py   az első szakasz mérőszkriptjei
    ├── tesztek/test_elemzes.py   a mérőfüggvények automatikus tesztjei (pytest)
    ├── referencia/szabaly/       v1 referencia: csak az utolsó elvárt eredmény
    ├── referencia/teljes/        v2 referencia: minden elvárt eredmény
    ├── output/<modell>/{without_clustering,with_clustering}/   a fő kísérlet kimenetei
    ├── output_kontroll_teljes/<modell>/<feltétel>/              a kontrollkísérlet kimenetei (113 csoport)
    ├── output_kontroll/openai/   egy korábbi, 43 csoportos GPT-próbafuttatás (csak összevetéshez)
    └── eredmenyek/
        ├── token_log_*.csv, kontroll_token_log_*.csv   nyers tokennaplók
        ├── kontroll_csoportok_teljes.csv               a kontrollkísérlet csoportjai
        ├── kezi_minta_osszevonhato_szabaly.csv         a kézi pontozás eredménye
        └── elemzes/              az elemzes.py kimenetei (CSV-k) és az ábrák (abrak/)
```
 
## 3. Használat
 
Minden parancsot az `ai_generate_code` mappából kell futtatni.
 
### 3.1 Előkészítés
 
Python 3.12 vagy újabb kell (3.12-vel és 3.13-mal kipróbálva).
 
```
python3 -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\Activate.ps1
python -m pip install -r ../requirements.txt
```
 
A generáláshoz egy `.env` fájl kell a projekt gyökerében, a következő sorokkal (a `gherkin_generator.py` mindhárom kulcsot kéri, a `kontroll_kiserlet.py` csak a kiválasztott modellét):
 
```
GEMINI_API_KEY=...
OPENAI_API_KEY=...
DEEPSEEK_API_KEY=...
```
 
**Figyelem! A `.env` fájlt SOHA ne töltse fel.** Az elemzéshez és az ábrákhoz nem kell API-kulcs, mert a kimenetek a repóban vannak.
 
### 3.2 A dolgozat eredményeinek újraszámolása (API nélkül)
 
```
python elemzes.py          # mérés és statisztika → eredmenyek/elemzes/
python abrak.py            # ábrák → eredmenyek/elemzes/abrak/
python -m pytest tesztek   # a mérőfüggvények tesztjei (11 teszt)
```
 
### 3.3 A kísérlet megismétlése (API-költséggel jár)
 
```
python referencia_generalo.py                 # v1 referencia: referencia/szabaly (a v2-t az elemzes.py készíti)
python gherkin_generator.py                   # fő kísérlet; a modellt és a klasztereket a program kérdezi
python kontroll_kiserlet.py --ai openai       # kontrollkísérlet; --ai gemini / deepseek
```
 
Egy megszakadt futás folytatható: a kontrollkísérlet szkriptje a már elkészült kimeneteket átugorja, a generátor pedig a már elkészült klaszterezett kimeneteket nem írja felül. A modellek válaszai nem determinisztikusak, ezért egy újrafuttatás kis mértékben eltérő számokat adhat.
 
## 4. Döntések és indoklásuk
 
- **Három kisebb, olcsó modell:** összehasonlíthatók, és a több ezer hívás költsége alacsony marad.
- **Alapértelmezett generálási beállítások:** hőmérsékletet nem állítottam, rendszerüzenet nincs, minden kérés egy felhasználói üzenet.
- **DeepSeek gondolkodási mód kikapcsolva:** a rejtett gondolkodási tokenek torzítanák a költségmérést.
- **Groq kimaradt:** az ingyenes szint korlátai miatt nem futott le a teljes készleten.
- **Két szabályalapú referencia:** a v1 csak az utolsó elvárt eredményt tartalmazza, ezért készült a v2 is, amely minden elvárt eredményt megőriz.
- **Hivatalos Gherkin-elemző:** a formai ellenőrzés a gherkin-official csomaggal történik.
- **Rögzített mag (seed = 42):** a kézi minta és a kontrollkísérlet véletlen csoportjai is ezzel készültek, így megismételhetők.
- **Statisztika:** szignifikanciateszt nincs, mert a vizsgálat feltáró jellegű. Átlag, szórás, ferdeség, páros hatásméret (dz) és statisztikai erő szerepel.
 
## 5. Külső forrás
 
A tesztek klaszterei Kiss Virág Napsugár szakdolgozatából származnak (Doc2Vec beágyazás, k-means klaszterezés, k = 199). Ez a repó a klaszterezés kimenetét (`cluster_analysis/clusters.txt`) és a közzétett beágyazásokat (`cluster_analysis/doc2vec_embeddings.txt`) tartalmazza, a klaszterezés kódját nem.
 
## 6. Megjegyzések
 
- A `kontroll_token_log_openai_20261217_*.csv` napló egy korábbi, 43 csoportos próbafuttatásé; az `elemzes.py` ezt csak a stabilitás összevetéséhez használja.
- A `meres.py`, a `gherkin_ellenorzes.py` és a `meres.xlsx` az első, 43 klaszteres szakasz eszközei. A dolgozat végleges számai az `elemzes.py` kimenetéből jönnek.
 