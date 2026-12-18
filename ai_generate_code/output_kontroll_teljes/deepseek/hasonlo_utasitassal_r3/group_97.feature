# Csoport: 97
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-182_TOC-Compatibility-OldOpenOffice.html

Feature: TOC Settings Verification

  Scenario Outline: Verify TOC settings can be loaded and exported to DOC and ODT
    Given a sample file "<sampleFile>" downloaded locally
    When AOO starts and opens the sample file
    Then the sample file is opened successfully
    And the TOC on the first page matches that in "<referenceApp>"
    When the file is saved as DOC format
    Then save as is successful
    When the new saved DOC file is closed and reopened in AOO
    Then the TOC on the first page matches that in "<referenceApp>"
    When the new saved DOC file is reopened in "<referenceApp>"
    Then the TOC displays well and matches the original doc file in "<referenceApp>"
    When the original sample file is opened in AOO writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed and reopened in AOO
    Then the TOC in AOO matches that in "<referenceApp>"

    Examples:
      | sampleFile | referenceApp |
      | AOOTest-76_TOCSettings-MaxOutlineLevels.html | MS Word 2003 |
      | AOOTest-73_TOCSettings-TOCCrossPage.html | MS Word 2003 |
      | AOOTest-74_TOCSettings-TOCCrossColumn.html | MS Word 2003 |
      | AOOTest-75_TOCSettings-OneTOCEntry.html | MS Word 2003 |
      | AOOTest-181_TOC-Compatibility-MS2010.html | MS Word 2010 |
      | AOOTest-182_TOC-Compatibility-OldOpenOffice.html | MS Word 2003 |
