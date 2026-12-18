# Csoport: 20
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: TOC settings verification in AOO Writer

  Background:
    Given the sample file is downloaded locally

  Scenario Outline: Verify TOC display and round-trip save for TOC-related sample files
    When Start AOO and open the sample file "<sampleFile>"
    Then the sample file is opened successfully
    And the TOC on the first page in AOO is the same as that in MS Word 2003
    When save the file as DOC format
    Then the file is saved successfully
    When close the newly saved DOC file and reopen it in AOO
    Then the TOC is the same as in the previous check
    When reopen the newly saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original DOC file in MS Word 2003
    When open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When save the file as ODT format, close it, and reopen it in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

    Examples:
      | sampleFile |
      | AOOTest-88_TOC-CustomerFile.html |
      | AOOTest-82_TOCSettings-CommentOnTOC.html |
      | AOOTest-79_TOCSettings-EmptyTOCAndContent.html |

  Scenario Outline: Verify manually added, modified, and removed TOC entries are preserved
    When Start AOO and open the sample file "<sampleFile>"
    Then the sample file is opened successfully
    And the TOC on the first page in AOO is the same as that in MS Word 2003
    When save the file as DOC format
    Then the file is saved successfully
    When close the newly saved DOC file and reopen it in AOO
    Then the TOC is the same as in the previous check
    When reopen the newly saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original DOC file in MS Word 2003
    When open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When save the file as ODT format, close it, and reopen it in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

    Examples:
      | sampleFile |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-1 |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-2 |
