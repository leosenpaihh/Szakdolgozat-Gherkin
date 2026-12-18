# Csoport: 97
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-182_TOC-Compatibility-OldOpenOffice.html

Feature: Verify Table of Contents (TOC) functionality in AOO

  Background:
    Given Download sample file locally.

  Scenario: Verify TOC with max outline levels can be loaded, exported to DOC and exported to ODT
    Given Start AOO and open sample file
    Then Sample file was opened successfully.
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully.
    Given Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then  Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully.
    Given Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Scenario: Verify TOC cross page can be loaded, exported to DOC and exported to ODT
    Given Start AOO and open sample file
    Then Sample file was opened successfully.
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully.
    Given Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then  Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully.
    Given Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Scenario: Verify TOC cross column can be loaded, exported to DOC and exported to ODT
    Given Start AOO and open sample file
    Then Sample file was opened successfully.
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully.
    Given Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then  Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully.
    Given Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Scenario: Verify TOC with only one entry can be loaded, exported to DOC and exported to ODT
    Given Start AOO and open sample file
    Then Sample file was opened successfully.
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully.
    Given Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then  Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully.
    Given Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Scenario: Test TOC's compatibility with MS Word 2010
    Given Start AOO and open sample file
    Then Sample file was opened successfully.
    Given Check the TOC in first page, and compare it with that in MS Word 2010
    Then - TOC in AOO is same as that in MS Word 2010
    Given Save it as DOC format
    Then Save as successfully.
    Given Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then  Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2010
    Then - TOC display well, same as original doc file in MS Word 2010
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully.
    Given Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Scenario: Test TOC's compatibility with previous OpenOffice
    Given Start AOO and open sample file
    Then Sample file was opened successfully.
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully.
    Given Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then  Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully.
    Given Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003
