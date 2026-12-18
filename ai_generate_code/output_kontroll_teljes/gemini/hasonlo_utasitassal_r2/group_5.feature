# Csoport: 5
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html

Feature: Table of Contents Compatibility

  Background:
    Given I have downloaded the sample files locally

  Scenario Outline: Verify TOC consistency with MS Word 2003
    When I start AOO and open the <file_id> sample file
    Then the TOC on the first page should match the TOC in MS Word 2003
    When I save the document as DOC format
    And I close and reopen the new DOC file in AOO
    Then the TOC should be the same as in the original file
    And reopening the DOC file in MS Word 2003 should display the TOC correctly
    When I open the original sample file in AOO writer
    And I save it as ODT format
    And I close and reopen the new ODT file in AOO
    Then the TOC in AOO should be the same as in MS Word 2003

    Examples:
      | file_id |
      | AOOTest-83_TOC-MarkText-TCField |
      | AOOTest-81_TOCSettings-CustomTOCStyle |
      | AOOTest-84_TOC-MarkText-OutlineLevelFormatting |
      | AOOTest-85_TOC-MarkText-HeadingStyles |
