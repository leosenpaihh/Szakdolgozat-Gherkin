# Csoport: 5
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html

Feature: TOC Mark Text and Style Verification

  Background:
    Given the sample file is downloaded locally.

  Scenario Outline: Verify TOC marking method displays same as MS Word 2003
    Given Start AOO and open sample file "<sampleFile>"
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

    Examples:
      | sampleFile |
      | AOOTest-83_TOC-MarkText-TCField.html |
      | AOOTest-81_TOCSettings-CustomTOCStyle.html |
      | AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html |
      | AOOTest-85_TOC-MarkText-HeadingStyles.html |

  Scenario: Verify TOC for all sample files
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for all sample files
    Then ditto
