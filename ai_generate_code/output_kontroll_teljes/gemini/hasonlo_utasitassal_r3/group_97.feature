# Csoport: 97
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-182_TOC-Compatibility-OldOpenOffice.html

Feature: TOC Compatibility and Settings Verification

  Background:
    Given the user has downloaded the sample file locally

  Scenario Outline: Verify TOC functionality for specific test cases
    Given I start AOO and open the <filename>
    Then the sample file should open successfully
    And the TOC in AOO should match the original format from <source_application>
    When I save the file as "DOC" format
    And I close and reopen the saved "DOC" file in AOO
    Then the TOC result should remain consistent with the original
    And I reopen the saved "DOC" file in <source_application>
    Then the TOC should display correctly and match the original
    When I open the original sample file in AOO writer
    And I save it as "ODT" format
    And I close and reopen the new saved "ODT" file in AOO
    Then the TOC in AOO should match the original format from <source_application>

    Examples:
      | filename                                    | source_application |
      | AOOTest-76_TOCSettings-MaxOutlineLevels     | MS Word 2003       |
      | AOOTest-73_TOCSettings-TOCCrossPage         | MS Word 2003       |
      | AOOTest-74_TOCSettings-TOCCrossColumn       | MS Word 2003       |
      | AOOTest-75_TOCSettings-OneTOCEntry          | MS Word 2003       |
      | AOOTest-181_TOC-Compatibility-MS2010        | MS Word 2010       |
      | AOOTest-182_TOC-Compatibility-OldOpenOffice | OpenOffice 1.1     |
