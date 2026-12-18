# Csoport: 5
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html

Feature: TOC Mark Text and Custom TOC Style Verification

  Scenario Outline: Verify TOC entry display matches MS Word 2003 for various marking methods
    Given the sample file "<sampleFile>" is downloaded locally
    When AOO starts and opens the sample file
    Then the sample file is opened successfully
    And the TOC in the first page is checked and compared with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003

    When the file is saved as DOC format
    Then the file is saved successfully

    When the newly saved DOC file is closed and reopened in AOO
    And steps 1 and 2 are repeated for the new saved DOC file
    Then the same result as the corresponding steps is observed

    When the newly saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003

    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully

    When the file is saved as ODT format, then closed and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

    Examples:
      | sampleFile |
      | AOOTest-83_TOC-MarkText-TCField.html |
      | AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html |
      | AOOTest-85_TOC-MarkText-HeadingStyles.html |
      | AOOTest-81_TOCSettings-CustomTOCStyle.html |
