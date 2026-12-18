# Csoport: 20
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: TOC handling in AOO Writer

  Background:
    Given the sample files come from customers, please double check it's TOC
    And I download the sample file locally

  Scenario Outline: Verify TOC display and round-trip save with sample file <sampleFile>
    Given I start AOO and open the sample file <sampleFile>
    Then the sample file is opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then save as is successful
    When I close the new saved DOC file and repeat the open and TOC check steps for the new saved DOC file in AOO
    Then the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

    Examples:
      | sampleFile |
      | AOOTest-88_TOC-CustomerFile.html |
      | AOOTest-82_TOCSettings-CommentOnTOC.html |
      | AOOTest-79_TOCSettings-EmptyTOCAndContent.html |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-1 |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-2 |

  Scenario: Verify comment against TOC is shown well when opened in AOO
    Given the document has a comment added against the TOC
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    And the comment can be shown well when opened in AOO

  Scenario: Verify empty TOC with no outline text
    Given in MS Word 2003 a new document is created without any outline text and an empty TOC is inserted
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    And the empty TOC in AOO is the same as that in MS Word 2003

  Scenario: Verify manually added, modified, and removed TOC entries are preserved
    Given after the TOC was created, entries were manually added, modified, and removed
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    And the TOC in AOO is the same as that in MS Word 2003
    And these entries are preserved in MS Word 2003 until the TOC is updated
