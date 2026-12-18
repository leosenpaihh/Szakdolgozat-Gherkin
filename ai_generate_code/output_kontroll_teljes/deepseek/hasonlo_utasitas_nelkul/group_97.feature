# Csoport: 97
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-182_TOC-Compatibility-OldOpenOffice.html

Feature: TOC Settings Verification

  Background:
    Given download sample file locally

  Scenario: Verify TOC with max outline levels can be loaded, exported to DOC and exported to ODT
    When start AOO and open sample file
    Then sample file was opened successfully
    When check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When save it as DOC format
    Then save as successfully
    When close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then same result as corresponding steps
    When reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When open original sample file in AOO writer
    Then sample file was opened successfully
    When save it as ODT format close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Verify TOC cross page can be loaded, exported to DOC and exported to ODT
    When start AOO and open sample file
    Then sample file was opened successfully
    When check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When save it as DOC format
    Then save as successfully
    When close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then same result as corresponding steps
    When reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When open original sample file in AOO writer
    Then sample file was opened successfully
    When save it as ODT format close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Verify TOC cross column can be loaded, exported to DOC and exported to ODT
    When start AOO and open sample file
    Then sample file was opened successfully
    When check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When save it as DOC format
    Then save as successfully
    When close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then same result as corresponding steps
    When reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When open original sample file in AOO writer
    Then sample file was opened successfully
    When save it as ODT format close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Verify TOC with only one entry can be loaded, exported to DOC and exported to ODT
    When start AOO and open sample file
    Then sample file was opened successfully
    When check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When save it as DOC format
    Then save as successfully
    When close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then same result as corresponding steps
    When reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When open original sample file in AOO writer
    Then sample file was opened successfully
    When save it as ODT format close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Test TOC compatibility with MS Word 2010
    Given generate doc file with TOC via MS Word 2010
    When start AOO and open sample file
    Then sample file was opened successfully
    When check the TOC in first page and compare it with that in MS Word 2010
    Then TOC in AOO is same as that in MS Word 2010
    When save it as DOC format
    Then save as successfully
    When close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then same result as corresponding steps
    When reopen the new saved DOC file in MS Word 2010
    Then TOC display well same as original doc file in MS Word 2010
    When open original sample file in AOO writer
    Then sample file was opened successfully
    When save it as ODT format close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Test TOC compatibility with previous OpenOffice
    Given generate doc file with TOC via previous OpenOffice
    And generate sxw file with TOC via previous OpenOffice
    And sample files were created via OpenOffice 1.1
    When download sample files locally
    And start AOO and open sample file
    Then sample file was opened successfully
    When check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When save it as DOC format
    Then save as successfully
    When close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then same result as corresponding steps
    When reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When open original sample file in AOO writer
    Then sample file was opened successfully
    When save it as ODT format close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
