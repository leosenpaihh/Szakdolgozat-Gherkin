# Cluster: 195
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-78_TOCSettings-ExtraContent.html
Feature: Verify TOC behavior after updating headings in AOO and MS Word 2003

Background:
  Given I have created a TOC in MS Word
  And I have applied new paragraphs with Heading styles

Scenario: Verify TOC consistency after saving and reopening files
  When I download the sample file locally
  Then the sample file should be opened successfully
  When I check the TOC on the first page and compare it with that in MS Word 2003
  Then the TOC in AOO should be the same as that in MS Word 2003
  When I save the file as DOC format
  Then the file should be saved successfully
  When I close the new saved DOC file
  And I repeat steps 1 and 2 for the new saved DOC file in AOO
  Then I should get the same result as the corresponding steps
  When I reopen the new saved DOC file in MS Word 2003
  Then the TOC should display well, the same as the original doc file in MS Word 2003
  When I open the original sample file in AOO writer
  Then the sample file should be opened successfully
  When I save it as ODT format
  And I close and reopen the new saved ODT file in AOO
  Then the TOC in AOO should be the same as that in MS Word 2003

# Source: AOOTest-80_TOCSettings-DeleteContent.html
Feature: TOC Settings - Delete Content

  Background:
    Given After TOC has been created in MS Word
    And the paragraphs applied with Heading styles are deleted or applied Heading styles un-applied to the paragraphs that have been collected into TOC

  Scenario: Verify TOC entries after deleting content
    When I download the sample file locally
    Then the sample file should be opened successfully
    When I check the TOC on the first page and compare it with that in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    When I save it as DOC format
    Then it should save successfully
    When I close the newly saved DOC file
    And I repeat the previous checks for the new saved DOC file in AOO
    Then I should get the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC should display well, the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file should be opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO should be the same as that in MS Word 2003

