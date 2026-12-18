# Csoport: 195
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-78_TOCSettings-ExtraContent.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html

Feature: TOC Settings Compatibility Between AOO and MS Word

  Scenario: Add new paragraphs with Heading styles after TOC creation in MS Word
    Given the sample file "AOOTest-78_TOCSettings-ExtraContent.html" is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC on the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved as successfully
    When the newly saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result as the corresponding steps is obtained
    When the newly saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original DOC file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Scenario: Delete content collected into TOC after TOC creation in MS Word
    Given the sample file "AOOTest-80_TOCSettings-DeleteContent.html" is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC on the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved as successfully
    When the newly saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result as the corresponding steps is obtained
    When the newly saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original DOC file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
