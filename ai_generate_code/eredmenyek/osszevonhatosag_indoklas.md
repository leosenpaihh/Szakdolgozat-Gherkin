# Az összevonhatóság jelölésének indoklása (30 mintasor)

## Szabály

- **Klaszterezés nélküli sor (egy konkrét teszt):** igen, ha a klaszterben van legalább egy másik teszt, amelynek a lépéssorozata (kulcsszóval együtt) az értékek kivételével azonos. Egyébként nem.
- **Klaszterezett sor (a teljes klaszterfájl):** igen, ha a klaszterben van legalább egy ilyen azonos pár. Egyébként nem.
- Az értékek az idézőjeles szövegek és a számok. A döntés az eredeti tesztek lépései alapján történt, nem a generált kimenet szövege alapján.

## Sorok

| sorszám | klaszter | rendszer | megközelítés        | teszt                | összevonható | indoklás                                                                            |
| -------- | -------- | -------- | ---------------------- | -------------------- | -------------- | ------------------------------------------------------------------------------------ |
| 1        | 13       | gemini   | klaszterezés nélkül | AOOTest-1965         | igen           | 21 másik teszttel azonos lépéssorozat (például AOOTest-1949, 1948, 1950)        |
| 2        | 1        | gemini   | klaszterezéssel       | teljes klaszterfájl | igen           | a klaszterben 11 tesztből álló azonos csoport (köztük AOOTest-1783, 1826–1835) |
| 3        | 1        | openai   | klaszterezés nélkül | AOOTest-1783         | igen           | ugyanabban a 11 tesztes csoportban van (például AOOTest-1827, 1826)                |
| 4        | 6        | gemini   | klaszterezés nélkül | AOOTest-1771         | nem            | nincs másik teszt a klaszterben azonos lépéssorozattal                            |
| 5        | 6        | openai   | klaszterezéssel       | teljes klaszterfájl | igen           | 9 tesztből álló azonos csoport (például AOOTest-1818)                           |
| 6        | 13       | openai   | klaszterezéssel       | teljes klaszterfájl | igen           | 21 tesztből álló azonos csoport                                                   |
| 7        | 1        | deepseek | klaszterezés nélkül | AOOTest-1803         | nem            | a lépéssorozata egyedi a klaszterben                                               |
| 8        | 13       | deepseek | klaszterezés nélkül | AOOTest-1948         | igen           | 21 tesztes csoportban van (például AOOTest-1965, 1949)                             |
| 9        | 1        | gemini   | klaszterezés nélkül | AOOTest-1808         | nem            | a lépéssorozata egyedi a klaszterben                                               |
| 10       | 6        | gemini   | klaszterezéssel       | teljes klaszterfájl | igen           | 9 tesztből álló azonos csoport (például AOOTest-1818)                           |
| 11       | 24       | deepseek | klaszterezés nélkül | AOOTest-385          | nem            | a lépéssorozata egyedi a klaszterben                                               |
| 12       | 28       | deepseek | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 13       | 3        | gemini   | klaszterezéssel       | teljes klaszterfájl | igen           | 4 tesztből álló azonos csoport (például AOOTest-1916)                           |
| 14       | 27       | deepseek | klaszterezéssel       | teljes klaszterfájl | igen           | 3 tesztből álló azonos csoport (például AOOTest-2184)                           |
| 15       | 10       | openai   | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 16       | 34       | openai   | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 17       | 29       | deepseek | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 18       | 32       | deepseek | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 19       | 27       | gemini   | klaszterezéssel       | teljes klaszterfájl | igen           | 3 tesztből álló azonos csoport (például AOOTest-2184)                           |
| 20       | 21       | deepseek | klaszterezéssel       | teljes klaszterfájl | igen           | 2 tesztből álló azonos csoport (például AOOTest-336)                            |
| 21       | 31       | gemini   | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 22       | 37       | gemini   | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 23       | 19       | deepseek | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 24       | 49       | openai   | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 25       | 50       | gemini   | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 26       | 0        | openai   | klaszterezés nélkül | AOOTest-2044         | nem            | a lépéssorozata egyedi a klaszterben                                               |
| 27       | 48       | openai   | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 28       | 15       | gemini   | klaszterezés nélkül | AOOTest-250          | nem            | a lépéssorozata egyedi a klaszterben                                               |
| 29       | 44       | deepseek | klaszterezéssel       | teljes klaszterfájl | nem            | a klaszterben nincs azonos lépéssorozatú pár                                     |
| 30       | 31       | openai   | klaszterezés nélkül | AOOTest-207          | nem            | a lépéssorozata egyedi a klaszterben                                               |

Összesen: 11 igen, 19 nem.

## Megjegyzés a dolgozathoz

A jelölés egy előre rögzített szabályon alapul, amelyet a szkript számolt ki az eredeti tesztek lépéseiből. Azt jelzi, hogy két teszt technikailag ugyanazt a mintát követi-e. Azt nem bizonyítja, hogy az összevonás a gyakorlatban is helyes lenne, mivel két azonos mintájú teszt eltérő célt is ellenőrizhet.
