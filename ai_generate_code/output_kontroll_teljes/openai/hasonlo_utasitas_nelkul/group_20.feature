# Csoport: 20
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: Verify Table of Contents (TOC) functionality in AOO

  Background:
    Given Download sample file locally

  Scenario: Validate TOC in AOO for sample file
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully
    Given Close the new saved DOC file
    And repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully
    Given Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    Given Repeat above steps for other attached sample files
    Then ditto

  Scenario: Comment on TOC in AOO
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully
    Given Close the new saved DOC file
    And repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully
    Given Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Test empty TOC and content in AOO
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully
    Given Close the new saved DOC file
    And repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully
    Given Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Manually modify TOC entries in AOO
    Given Start AOO and open sample file TOCSettings-ManuallyAddedModifiedTOCEntry-1
    Then Sample file was opened successfully
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully
    Given Close the new saved DOC file
    And repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully
    Given Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    Given Repeat above steps for sample file TOCSettings-ManuallyAddedModifiedTOCEntry-2
    Then ditto
