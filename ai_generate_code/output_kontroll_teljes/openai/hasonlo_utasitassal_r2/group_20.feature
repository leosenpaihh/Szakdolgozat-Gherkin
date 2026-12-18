# Csoport: 20
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: TOC Verification in AOO

  Background: 
    Given the sample files come from customers
    And I download the sample file locally

  Scenario Outline: Validate TOC functionality for various sample files
    When I start AOO and open the sample file <sample_file>
    Then the sample file is opened successfully
    When I check the TOC on the first page and compare it with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as <file_format>
    Then it saves successfully
    When I close the new saved <file_format> file
    And I repeat step 1 and 2 for the new saved <file_format> file in AOO
    Then the same result as corresponding steps
    When I reopen the new saved <file_format> file in MS Word 2003
    Then the TOC displays well, same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file is opened successfully
    When I save it as <output_format>
    And I close and reopen the new saved <output_format> file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Examples:
    | sample_file                                              | file_format | output_format |
    | AOOTest-88_TOC-CustomerFile.html                        | DOC        | ODT           |
    | AOOTest-82_TOCSettings-CommentOnTOC.html               | DOC        | ODT           |
    | AOOTest-79_TOCSettings-EmptyTOCAndContent.html         | DOC        | ODT           |
    | AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html | DOC        | ODT           |  
    | AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry-2.html | DOC        | ODT           |
