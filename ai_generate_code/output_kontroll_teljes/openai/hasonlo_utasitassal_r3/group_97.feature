# Csoport: 97
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-182_TOC-Compatibility-OldOpenOffice.html

Feature: Test TOC functionalities

  Background: 
    Given Download sample file locally

  Scenario Outline: Verify TOC can be loaded, exported to DOC and exported to ODT
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    And Check the TOC in first page, and compare it with that in <MSVersion>
    Then - TOC in AOO is same as that in <MSVersion>
    And Save it as DOC format
    Then Save as successfully
    And Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then  Same result as corresponding steps
    And Reopen the new saved DOC file in <MSVersion>
    Then - TOC display well, same as original doc file in <MSVersion>
    And Open original sample file in AOO writer
    Then Sample file was opened successfully
    And Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in <MSVersion>

  Examples: 
    | MSVersion              |
    | MS Word 2003          |
    | MS Word 2010          |
    | MS Word 2003          |

  Scenario Outline: Verify TOC functionalities with different samples
    Given Download sample file locally
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    And Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    And Save it as DOC format
    Then Save as successfully
    And Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then  Same result as corresponding steps
    And Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    And Open original sample file in AOO writer
    Then Sample file was opened successfully
    And Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Examples:
    | Sample Description                        |
    | AOOTest-76_TOCSettings-MaxOutlineLevels   |
    | AOOTest-73_TOCSettings-TOCCrossPage       |
    | AOOTest-74_TOCSettings-TOCCrossColumn     |
    | AOOTest-75_TOCSettings-OneTOCEntry        |
    | AOOTest-181_TOC-Compatibility-MS2010      |
    | AOOTest-182_TOC-Compatibility-OldOpenOffice|
