# Cluster: 5
# AI: GEMINI
# Tesztesetek száma: 4

# Source: AOOTest-83_TOC-MarkText-TCField.html
Feature: Verify TC field entry in TOC matches MS Word 2003

Background:
Given the user has downloaded the sample file locally

Scenario: Verify TC field behavior in AOO and DOC/ODT formats
Given AOO is started and the sample file is opened
Then the TOC in the first page should be the same as in MS Word 2003
When the file is saved as DOC format
Then the file is saved successfully
When the saved DOC file is closed and reopened in AOO
Then the TOC result should be the same as the original
When the saved DOC file is opened in MS Word 2003
Then the TOC should display the same as the original doc file
When the original sample file is opened in AOO writer
And the file is saved as ODT format
And the ODT file is closed and reopened in AOO
Then the TOC in AOO should be the same as in MS Word 2003

# Source: AOOTest-81_TOCSettings-CustomTOCStyle.html
Feature: Custom TOC style verification

Background:
Given I have downloaded the sample files locally

Scenario Outline: Verify Custom TOC styles are consistent between AOO and MS Word 2003
Given I start AOO and open a sample file
Then the sample file is opened successfully
And the TOC in the first page matches the TOC in MS Word 2003
When I save the file as "<format>" format
And I close the file
And I reopen the file in AOO
Then the TOC in AOO matches the TOC in MS Word 2003
When I open the saved file in MS Word 2003
Then the TOC displays correctly as per the original document

Examples:
| format |
| DOC    |
| ODT    |

# Source: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
Feature: TOC MarkText OutlineLevelFormatting

Background:
Given the user has downloaded the sample file locally

Scenario: Verify Outline-level formatting in TOC matches MS Word 2003
Given the user starts AOO and opens the sample file
Then the sample file is opened successfully
When the user checks the TOC in the first page
Then the TOC in AOO matches the one in MS Word 2003
When the user saves the file as DOC format
Then the file is saved successfully
When the user closes the new saved DOC file
And the user opens the new saved DOC file in AOO
Then the TOC in the new saved DOC file matches the original TOC
When the user reopens the new saved DOC file in MS Word 2003
Then the TOC displays correctly as in the original doc file in MS Word 2003
When the user opens the original sample file in AOO writer
Then the sample file is opened successfully
When the user saves the file as ODT format
And the user closes and reopens the new saved ODT file in AOO
Then the TOC in AOO matches the one in MS Word 2003

# Source: AOOTest-85_TOC-MarkText-HeadingStyles.html
Feature: TOC MarkText Heading Styles

  Background:
    Given I download the sample file locally

  Scenario: Verify TOC consistency with custom and built-in heading styles
    Given I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC in the first page
    Then the TOC in AOO matches the TOC in MS Word 2003
    And I save the file as DOC format
    And I close the saved DOC file
    And I open the saved DOC file in AOO
    Then the TOC in AOO matches the TOC in MS Word 2003
    And I open the saved DOC file in MS Word 2003
    Then the TOC displays correctly as in the original file
    And I open the original sample file in AOO Writer
    And I save the file as ODT format
    And I close and reopen the saved ODT file in AOO
    Then the TOC in AOO matches the TOC in MS Word 2003
    And I repeat the steps for other attached sample files

