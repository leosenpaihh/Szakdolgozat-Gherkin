# Cluster: 5
# AI: DEEPSEEK
# Tesztesetek száma: 4

Feature: Table of Contents Marking Methods

  Scenario Outline: Verify TOC entries match MS Word 2003 for different marking methods
    Given I download the sample file "<sampleFile>" locally
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC on the first page and compare it with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then saving as DOC is successful
    When I close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then the same result as corresponding steps is obtained
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file is opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

    Examples:
      | sampleFile                                        |
      | AOOTest-83_TOC-MarkText-TCField.html              |
      | AOOTest-81_TOCSettings-CustomTOCStyle.html        |
      | AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html |
      | AOOTest-85_TOC-MarkText-HeadingStyles.html        |

  Scenario Outline: Verify TOC settings across all sample files
    Given I download the sample file "<sampleFile>" locally
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC on the first page and compare it with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then saving as DOC is successful
    When I close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then the same result as corresponding steps is obtained
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file is opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When I repeat the above steps for all sample files
    Then the same result is obtained

    Examples:
      | sampleFile                                        |
      | AOOTest-81_TOCSettings-CustomTOCStyle.html        |