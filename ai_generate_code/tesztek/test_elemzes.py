"""A mérőfüggvények automatikus tesztjei. Futtatás az ai_generate_code mappából:
    python -m pytest tesztek -q
"""
import os
import sys

import pandas as pd
import pytest

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import elemzes as E  # noqa: E402

PELDA = """# Source: T1
Feature: Mentes
  Background:
    Given the editor is open
  Scenario: Save document
    When I save the document
    Then the document should be saved
  Scenario Outline: Save as <fmt>
    When I save as "<fmt>"
    Then the file "<fmt>" exists
    Examples:
      | fmt |
      | odt |
      | doc |
      | pdf |
"""


def test_normalizalas_parameterek_es_szamok():
    assert E.normalizalt_lepes('I type "abc" 42 times.') == "i type <p> <n> times"
    assert E.normalizalt_lepes("I open <file>") == "i open <p>"


def test_lepesek_kihagyja_a_kommentet_es_a_tablat():
    l = E.lepesek(PELDA)
    assert len(l) == 5
    assert "the document should be saved" in l


def test_ismetlodesi_arany():
    assert E.ismetlodesi_arany(["a", "a", "b", "c"]) == 0.25
    assert E.ismetlodesi_arany([]) is None


def test_szerkezet_kifejtett_lepesek():
    sz = E.szerkezet(PELDA)
    assert sz["forgatokonyv"] == 2 and sz["vazlat"] == 1 and sz["adatsor"] == 3
    # sima: 2 + 1 hatter = 3; vazlat: (2 + 1) * 3 = 9
    assert sz["kifejtett_lepes"] == 12


def test_tagadas_megmarad_es_jaccard_megkulonbozteti():
    pozitiv = E.tartalmi_szavak("Then the document should be saved")
    negativ = E.tartalmi_szavak("Then the document should not be saved")
    assert "not" in negativ and "not" not in pozitiv
    assert E.lefedes(negativ, pozitiv) < 1.0          # a tagadás hiánya látszik
    assert E.jaccard(pozitiv, negativ) < 1.0
    assert "not" in E.tartalmi_szavak("it isn't saved")


def test_lefedes_es_jaccard_szelso_esetek():
    a = {"x", "y"}
    assert E.lefedes(a, a) == 1.0 and E.jaccard(a, a) == 1.0
    assert E.lefedes(a, set()) == 0.0
    assert E.lefedes(set(), a) is None


def test_szintaxis():
    assert E.szintaxis_rendben("Feature: A\n  Scenario: B\n    Given x\n")
    # ket Feature egy fajlban nem megengedett (ez okozza a tesztenkenti fajlok fajlszintu hibajat is)
    assert not E.szintaxis_rendben("Feature: A\n  Scenario: B\n    Given x\nFeature: C\n  Scenario: D\n    Given y\n")


def test_konvencio_elteres_nem_hiba_hanem_elteres():
    jo = "Feature: A\n Scenario: s\n  Given a\n  When b\n  Then c\n"
    kezdo_when = "Feature: A\n Scenario: s\n  When b\n  Then c\n"
    assert E.konvencio_elteresek(jo) == (1, 0)
    assert E.konvencio_elteresek(kezdo_when) == (1, 1)
    assert E.szintaxis_rendben(kezdo_when)   # a parser szerint érvényes


def test_teljes_referencia_megtartja_a_koztes_elvarasokat():
    sz = E.teljes_referencia_forgatokonyv("T.html", [("open", "opened"), ("save", ""), ("close", "closed")])
    assert sz.count("Then") == 2 and "Then opened" in sz and "Then closed" in sz


def test_komment_nelkul():
    assert "T1" not in E.komment_nelkul(PELDA)


def test_paros_statisztika():
    r = E.paros(pd.Series([10, 20, 30, 40.0]), pd.Series([9, 18, 27, 36.0]))
    assert r["n"] == 4 and r["kulonbseg_atlag"] == pytest.approx(-2.5)
    assert r["javult_db"] == 4 and r["d_z"] < 0
