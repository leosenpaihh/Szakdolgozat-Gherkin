# Csoport: 20
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: Table of Contents (TOC) compatibility and integrity

  Background:
    Given the user has downloaded the sample file locally

  Scenario: AOOTest-88 Verify TOC in customer provided files
    When the user starts AOO and opens the sample file
    Then the sample file is opened successfully
    And the TOC in the first page matches the TOC in MS Word 2003
    When the user saves the file as DOC format
    Then the file is saved successfully
    When the user closes and reopens the new saved DOC file in AOO
    Then the TOC in AOO is same as that in MS Word 2003
    When the user reopens the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file
    When the user opens the original sample file in AOO writer
    Then the sample file is opened successfully
    And the user saves it as ODT format
    And the user closes and reopens the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003

  Scenario: AOOTest-82 Verify comments on TOC
    When the user starts AOO and opens the sample file
    Then the sample file is opened successfully
    And the TOC in the first page matches the TOC in MS Word 2003
    When the user saves the file as DOC format
    Then the file is saved successfully
    When the user closes and reopens the new saved DOC file in AOO
    Then the TOC in AOO is same as that in MS Word 2003
    When the user reopens the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file
    When the user opens the original sample file in AOO writer
    Then the sample file is opened successfully
    And the user saves it as ODT format
    And the user closes and reopens the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003

  Scenario: AOOTest-79 Verify empty TOC and content handling
    When the user starts AOO and opens the sample file
    Then the sample file is opened successfully
    And the TOC in the first page matches the TOC in MS Word 2003
    When the user saves the file as DOC format
    Then the file is saved successfully
    When the user closes and reopens the new saved DOC file in AOO
    Then the TOC in AOO is same as that in MS Word 2003
    When the user reopens the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file
    When the user opens the original sample file in AOO writer
    Then the sample file is opened successfully
    And the user saves it as ODT format
    And the user closes and reopens the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003

  Scenario Outline: AOOTest-77 Verify manually added or modified TOC entries
    When the user starts AOO and opens the sample file <filename>
    Then the sample file is opened successfully
    And the TOC in the first page matches the TOC in MS Word 2003
    When the user saves the file as DOC format
    Then the file is saved successfully
    When the user closes and reopens the new saved DOC file in AOO
    Then the TOC in AOO is same as that in MS Word 2003
    When the user reopens the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file
    When the user opens the original sample file in AOO writer
    Then the sample file is opened successfully
    And the user saves it as ODT format
    And the user closes and reopens the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003

    Examples:
      | filename                                          |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-1       |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-2       |
