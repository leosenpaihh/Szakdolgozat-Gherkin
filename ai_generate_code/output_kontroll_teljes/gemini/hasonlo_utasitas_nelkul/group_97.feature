# Csoport: 97
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-182_TOC-Compatibility-OldOpenOffice.html

Feature: Table of Contents Compatibility Testing

  Background:
    Given the user has downloaded the sample file locally

  Scenario Outline: Verify TOC settings and compatibility
    Given I start AOO and open the sample file
    Then the sample file should open successfully
    And the TOC in the first page should match the original format
    When I save the file as "DOC" format
    Then the save should be successful
    And I close the new DOC file and reopen it in AOO
    And the TOC should be the same as the original
    And I open the saved DOC file in <MS_Word_Version>
    Then the TOC should display correctly
    And I open the original sample file in AOO writer
    When I save it as ODT format
    And I close and reopen the new ODT file in AOO
    Then the TOC should match the original format

    Examples:
      | Test_Case_ID | MS_Word_Version |
      | AOOTest-76 | MS Word 2003 |
      | AOOTest-73 | MS Word 2003 |
      | AOOTest-74 | MS Word 2003 |
      | AOOTest-75 | MS Word 2003 |
      | AOOTest-181 | MS Word 2010 |
      | AOOTest-182 | MS Word 2003 |
