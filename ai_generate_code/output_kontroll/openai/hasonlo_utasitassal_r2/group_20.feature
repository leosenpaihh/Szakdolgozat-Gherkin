# Csoport: 20
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: Table of Contents Verification

  Background: 
    Given the sample files come from customers
    And I download the sample file locally

  Scenario Outline: Verify TOC in AOO against MS Word 2003
    When I start AOO and open "<sample_file>"
    Then the sample file should be opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO should be same as that in MS Word 2003
    When I save it as "<format>"
    Then save as should be successful
    When I close the new saved "<format>" file
    And I repeat the above steps for the new saved "<format>" file in AOO
    Then I should have the same result as corresponding steps
    When I reopen the new saved "<format>" file in MS Word 2003
    Then the TOC should display well, same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file should be opened successfully
    When I save it as "<new_format>" 
    And I close and reopen the new saved "<new_format>" file in AOO
    Then the TOC in AOO should be same as that in MS Word 2003

  Examples: 
    | sample_file                                              | format | new_format |
    | AOOTest-88_TOC-CustomerFile.html                        | DOC   | ODT       |
    | AOOTest-82_TOCSettings-CommentOnTOC.html               | DOC   | ODT       |
    | AOOTest-79_TOCSettings-EmptyTOCAndContent.html         | DOC   | ODT       |
    | AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry-1 | DOC   | ODT       |
    | AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry-2 | DOC   | ODT       | 

  Scenario: Check manually added, modified, and removed TOC entries
    Given I download the sample file TOCSettings-ManuallyAddedModifiedTOCEntry-1 locally
    When I start AOO and open the sample file 
    Then the sample file should be opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO should be same as that in MS Word 2003
    When I save it as DOC format
    Then save as should be successful
    When I close the new saved DOC file
    And I repeat the above steps for the new saved DOC file in AOO
    Then I should have the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC should display well, same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file should be opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO should be same as that in MS Word 2003
    When I repeat the above steps for the sample file TOCSettings-ManuallyAddedModifiedTOCEntry-2
    Then I should have the same results as before
