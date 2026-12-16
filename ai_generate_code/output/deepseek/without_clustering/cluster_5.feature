# Cluster: 5
# AI: DEEPSEEK
# Tesztesetek száma: 4

# Source: AOOTest-83_TOC-MarkText-TCField.html
Feature: TOC Mark Text TC Field

Scenario: Verify TC field entries in TOC match MS Word 2003
Given a sample file is downloaded locally
When AOO is started and the sample file is opened
Then the sample file is opened successfully
When the TOC on the first page is checked and compared with MS Word 2003
Then the TOC in AOO is the same as that in MS Word 2003
When the file is saved as DOC format
Then the save as is successful
When the new saved DOC file is closed and the previous steps are repeated for the new saved DOC file in AOO
Then the same result is obtained as the corresponding steps
When the new saved DOC file is reopened in MS Word 2003
Then the TOC displays well and is the same as the original doc file in MS Word 2003
When the original sample file is opened in AOO Writer
Then the sample file is opened successfully
When the file is saved as ODT format, then closed and reopened in AOO
Then the TOC in AOO is the same as that in MS Word 2003

# Source: AOOTest-81_TOCSettings-CustomTOCStyle.html
Feature: Custom TOC Style verification

  Scenario: Verify custom TOC styles match MS Word 2003 rendering
    Given I download the sample file locally
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC on the first page and compare it with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save the file as DOC format
    Then the file is saved successfully
    When I close the new saved DOC file and repeat the previous steps for the new saved DOC file in AOO
    Then the same result is obtained as in the corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When I repeat the above steps for all sample files
    Then the same result is obtained for all sample files

# Source: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
Feature: TOC MarkText Outline Level Formatting

Scenario: Verify Outline-level formatting entry shown in TOC matches MS Word 2003
Given AOO is started
And the sample file is opened successfully
When the TOC on the first page is checked and compared with MS Word 2003
Then the TOC in AOO is the same as that in MS Word 2003
When the file is saved as DOC format
Then the file is saved successfully
When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
Then the same result is obtained as the corresponding steps
When the new saved DOC file is reopened in MS Word 2003
Then the TOC displays well and is the same as the original doc file in MS Word 2003
Given the original sample file is opened in AOO Writer
Then the sample file is opened successfully
When the file is saved as ODT format, closed, and reopened in AOO
Then the TOC in AOO is the same as that in MS Word 2003

# Source: AOOTest-85_TOC-MarkText-HeadingStyles.html
Feature: TOC MarkText HeadingStyles

Scenario: Verify TOC entry for Custom heading styles and Built-in heading styles matches MS Word 2003
  Given the sample file is downloaded locally
  When I start AOO and open the sample file
  Then the sample file is opened successfully
  When I check the TOC on the first page and compare it with that in MS Word 2003
  Then the TOC in AOO is the same as that in MS Word 2003
  When I save the file as DOC format
  Then the file is saved successfully
  When I close the new saved DOC file and repeat the open and TOC comparison steps for the new saved DOC file in AOO
  Then the same result is obtained as in the corresponding steps
  When I reopen the new saved DOC file in MS Word 2003
  Then the TOC displays well and is the same as the original doc file in MS Word 2003
  When I open the original sample file in AOO Writer
  Then the sample file is opened successfully
  When I save it as ODT format, close it, and reopen the new saved ODT file in AOO
  Then the TOC in AOO is the same as that in MS Word 2003
  When I repeat the above steps for other attached sample files
  Then the same result is obtained

