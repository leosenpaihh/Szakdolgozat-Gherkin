# Csoport: 20
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: TOC Compatibility and Integrity Testing

  Background:
    Given the user has downloaded the sample file locally

  Scenario Outline: Validate Table of Contents (TOC) behavior across formats
    Given I start AOO and open the <sample_file>
    Then the sample file should open successfully
    And the TOC in the first page should match the TOC in MS Word 2003
    When I save the file as "DOC" format
    Then the save should be successful
    And I close the new DOC file and reopen it in AOO
    And the TOC should be the same as the original
    And I reopen the new DOC file in MS Word 2003
    Then the TOC should display correctly as in the original file
    When I open the original sample file in AOO writer
    And I save it as "ODT" format
    And I close and reopen the new ODT file in AOO
    Then the TOC in AOO should be the same as in MS Word 2003

    Examples:
      | sample_file |
      | CustomerFile |
      | TOCSettings-CommentOnTOC |
      | TOCSettings-EmptyTOCAndContent |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-1 |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-2 |
