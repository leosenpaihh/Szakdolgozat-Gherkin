# Csoport: 97
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-182_TOC-Compatibility-OldOpenOffice.html

Feature: TOC Settings Export and Compatibility

  Scenario Outline: Verify TOC settings can be loaded and exported to DOC and ODT
    Given a sample file for "<tocType>" is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    And the TOC on the first page is checked and compared with that in "<referenceApp>"
    And the TOC in AOO is the same as that in "<referenceApp>"
    When the file is saved as DOC format
    Then the file is saved successfully
    When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result as the corresponding steps is obtained
    When the new saved DOC file is reopened in "<referenceApp>"
    Then the TOC displays well and is the same as the original doc file in "<referenceApp>"
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in "<referenceApp>"

    Examples:
      | tocType                    | referenceApp        |
      | max outline levels         | MS Word 2003        |
      | TOC cross page             | MS Word 2003        |
      | TOC cross column           | MS Word 2003        |
      | TOC with only one entry    | MS Word 2003        |
      | TOC compatibility MS 2010  | MS Word 2010        |
      | TOC compatibility Old OO    | MS Word 2003        |
