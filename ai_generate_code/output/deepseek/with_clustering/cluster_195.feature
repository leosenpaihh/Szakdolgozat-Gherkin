# Cluster: 195
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: TOC Settings Content Handling

  Scenario Outline: Verify TOC content handling after MS Word editing
    Given the sample file "<sample_file>" is downloaded locally
    When AOO starts and opens the sample file
    Then the sample file is opened successfully
    And the TOC on the first page matches the TOC in MS Word 2003
    When the file is saved as DOC format
    Then the save as operation succeeds
    When the new saved DOC file is closed and reopened in AOO
    Then the same result as corresponding steps is observed
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and matches the original doc file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO matches that in MS Word 2003

    Examples:
      | sample_file |
      | AOOTest-78_TOCSettings-ExtraContent.html |
      | AOOTest-80_TOCSettings-DeleteContent.html |