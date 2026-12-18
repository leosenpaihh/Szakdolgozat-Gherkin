# Csoport: 195
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-78_TOCSettings-ExtraContent.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html

Feature: TOC Settings Extra Content and Delete Content verification

  Scenario: AOOTest-78 TOC Settings Extra Content
    Given the user downloads the sample file locally
    When the user starts AOO and opens the sample file
    Then the TOC in AOO matches the TOC in MS Word 2003
    And the user saves the file as DOC format
    And the user reopens the saved DOC file in AOO and verifies the TOC remains consistent
    And the user reopens the saved DOC file in MS Word 2003 and verifies the TOC displays correctly
    And the user opens the original sample file in AOO writer and saves it as ODT format
    Then the TOC in the reopened ODT file in AOO matches the TOC in MS Word 2003

  Scenario: AOOTest-80 TOC Settings Delete Content
    Given the user downloads the sample file locally
    When the user starts AOO and opens the sample file
    Then the TOC in AOO matches the TOC in MS Word 2003
    And the user saves the file as DOC format
    And the user reopens the saved DOC file in AOO and verifies the TOC remains consistent
    And the user reopens the saved DOC file in MS Word 2003 and verifies the TOC displays correctly
    And the user opens the original sample file in AOO writer and saves it as ODT format
    Then the TOC in the reopened ODT file in AOO matches the TOC in MS Word 2003
