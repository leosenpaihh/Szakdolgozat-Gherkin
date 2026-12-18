# Csoport: 20
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: Verify Table of Contents functionality across different formats

  Background: 
    Given the sample files originate from customers and need verification against TOC
    And I download the sample file locally

  Scenario Outline: Check TOC functionality for sample files
    When I start AOO and open the sample file <sample_file>
    Then the sample file should open successfully
    And I check the TOC on the first page and compare it with MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    When I save the file as <save_format>
    Then the file should save successfully
    When I close the new saved file and repeat steps 1 and 2 for the new saved file in AOO
    Then the same results as corresponding steps should be observed
    When I reopen the new saved file in MS Word 2003
    Then the TOC should display well and be the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file should open successfully
    When I save it as ODT format, then close and reopen the new saved ODT file in AOO
    Then the TOC in AOO should be the same as that in MS Word 2003
    And I repeat the above steps for other attached sample files

  Examples:
    | sample_file                                            | save_format |
    | AOOTest-88_TOC-CustomerFile.html                      | DOC         |
    | AOOTest-82_TOCSettings-CommentOnTOC.html             | DOC         |
    | AOOTest-79_TOCSettings-EmptyTOCAndContent.html       | DOC         |
    | AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html | DOC         |
