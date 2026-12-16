# Cluster: 20
# AI: DEEPSEEK
# Tesztesetek száma: 4

Feature: TOC document compatibility between AOO and MS Word 2003

  Background:
    Given the sample files come from customers and need to be double checked for TOC
    And sample file is downloaded locally

  Scenario Outline: Verify TOC handling for <document>
    Given AOO is started and sample file <document> is opened successfully
    When the TOC on the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When the document is saved as DOC format
    Then save as is successful
    When the new saved DOC file is closed and reopened in AOO
    Then the same result as corresponding steps is shown
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When the original sample file <document> is opened in AOO writer
    Then the sample file is opened successfully
    When the document is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

    Examples:
      | document |
      | AOOTest-88_TOC-CustomerFile.html |
      | AOOTest-82_TOCSettings-CommentOnTOC.html |
      | AOOTest-79_TOCSettings-EmptyTOCAndContent.html |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-1 |
      | TOCSettings-ManuallyAddedModifiedTOCEntry-2 |