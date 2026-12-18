# Csoport: 97
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-182_TOC-Compatibility-OldOpenOffice.html

Feature: TOC Settings and Compatibility

  Background: 
    Given Download sample file locally

  Scenario Outline: Verify TOC can be loaded, exported to DOC and exported to ODT
    Given Start AOO and open sample file
      Then Sample file was opened successfully.
    When Check the TOC in first page, and compare it with that in <MSWordVersion>
      Then - TOC in AOO is same as that in <MSWordVersion>
    When Save it as DOC format
      Then Save as successfully.
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
      Then Same result as corresponding steps
    When Reopen the new saved DOC file in <MSWordVersion>
      Then - TOC display well, same as original doc file in <MSWordVersion>
    Given Open original sample file in AOO writer
      Then Sample file was opened successfully.
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
      Then - TOC in AOO is same as that in <MSWordVersion>

  Examples:
    | MSWordVersion               |
    | MS Word 2003               |
    | MS Word 2010               |
    | MS Word 2003               |
  
  Scenario Outline: Verify TOC with specific conditions
    Given Start AOO and open sample file
      Then Sample file was opened successfully.
    When Check the TOC in first page, and compare it with that in MS Word 2003
      Then - TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
      Then Save as successfully.
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
      Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
      Then - TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
      Then Sample file was opened successfully.
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
      Then - TOC in AOO is same as that in MS Word 2003
  
  Examples:
    | Condition                                       |
    | max outline levels                              |
    | TOC cross page                                  |
    | TOC cross column                                |
    | TOC with only one entry                        |
    | Compatibility with previous OpenOffice         |
