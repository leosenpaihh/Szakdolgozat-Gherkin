# Csoport: 5
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html

Feature: TOC Mark Text TC Field
  Background:
    Given the sample file is downloaded locally

  Scenario: Verify TC field entry in TOC matches MS Word 2003
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved successfully
    When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result as corresponding steps is obtained
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

Feature: TOC Settings Custom TOC Style
  Background:
    Given the sample file is downloaded locally

  Scenario: Verify custom TOC styles match MS Word 2003
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved successfully
    When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result as corresponding steps is obtained
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When the above steps are repeated for all sample files
    Then the same result is obtained

Feature: TOC Mark Text Outline Level Formatting
  Background:
    Given the sample file is downloaded locally

  Scenario: Verify outline-level formatting entry in TOC matches MS Word 2003
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved successfully
    When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result as corresponding steps is obtained
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

Feature: TOC Mark Text Heading Styles
  Background:
    Given the sample file is downloaded locally

  Scenario: Verify custom and built-in heading styles entries in TOC match MS Word 2003
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved successfully
    When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result as corresponding steps is obtained
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When the above steps are repeated for other attached sample files
    Then the same result is obtained
