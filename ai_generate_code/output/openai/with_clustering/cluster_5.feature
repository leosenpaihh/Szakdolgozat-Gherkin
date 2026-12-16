# Cluster: 5
# AI: OPENAI
# Tesztesetek száma: 4

Feature: Test Table of Contents (TOC) Functionality in AOO

  Background:
    Given I download the sample file locally

  Scenario Outline: Verify TOC in AOO matches MS Word 2003
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    And I check the TOC on the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the new saved DOC file
    And I repeat step 1 and 2 for the new saved DOC file in AOO
    Then the same result as corresponding steps is obtained
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, the same as the original document file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file is opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Examples:
    | Test Case                                 |
    | AOOTest-83_TOC-MarkText-TCField.html    |
    | AOOTest-81_TOCSettings-CustomTOCStyle.html |
    | AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html |
    | AOOTest-85_TOC-MarkText-HeadingStyles.html |