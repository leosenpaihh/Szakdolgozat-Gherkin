# Csoport: 20
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: TOC Validation in AOO

  Background: 
    Given Download sample file locally

  Scenario Outline: Validate TOC for sample files
    When Start AOO and open sample file <sample_file>
    Then Sample file was opened successfully
    And Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    And Save it as <format>
    Then Save as successfully
    And Close the new saved <format> file
    And Repeat step 1, 2 for the new saved <format> file in AOO
    Then Same result as corresponding steps
    And Reopen the new saved <format> file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    And Open original sample file in AOO writer
    Then Sample file was opened successfully
    And Save it as <new_format>
    And Close and reopen the new saved <new_format> file in AOO
    Then - TOC in AOO is same as that in MS Word 2003
    And Repeat above steps for other attached sample files

  Examples: 
    | sample_file                                          | format | new_format |
    | AOOTest-88_TOC-CustomerFile.html                   | DOC    | ODT       |
    | AOOTest-82_TOCSettings-CommentOnTOC.html          | DOC    | ODT       |
    | AOOTest-79_TOCSettings-EmptyTOCAndContent.html    | DOC    | ODT       |
    | AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html | DOC    | ODT       |
