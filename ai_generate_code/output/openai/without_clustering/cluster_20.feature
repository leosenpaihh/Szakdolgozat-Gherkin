# Cluster: 20
# AI: OPENAI
# Tesztesetek száma: 4

# Source: AOOTest-88_TOC-CustomerFile.html
Feature: Verify Table of Contents (TOC) Functionality in AOO

  Background:
    Given the sample files come from customers
    And I have downloaded the sample file locally

  Scenario: Check the TOC of the sample file
    When I start AOO and open the sample file
    Then the sample file should be opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is same as that in MS Word 2003
    When I save it as DOC format
    Then the file should be saved successfully
    When I close the new saved DOC file
    And I repeat step 1 and step 2 for the new saved DOC file in AOO
    Then I should get the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC should display well, same as original doc file in MS Word 2003
  
  Scenario: Verify TOC for original sample file
    When I open the original sample file in AOO writer
    Then the sample file should be opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003
  
  Scenario: Repeat checks for other sample files
    When I repeat the above steps for other attached sample files
    Then I should get the same results

# Source: AOOTest-82_TOCSettings-CommentOnTOC.html
Feature: Comment on Table of Contents in AOO

  Background:
    Given the sample file is downloaded locally

  Scenario: Verify comment on TOC in AOO
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
Feature: Verify TOC functionality in AOO with Word 2003

Background: 
  Given the sample file "AOOTest-79_TOCSettings-EmptyTOCAndContent.html" is downloaded locally

Scenario: Check TOC in AOO against MS Word 2003
  Given Start AOO and open sample file
  Then Sample file was opened successfully
  When Check the TOC in the first page and compare it with that in MS Word 2003
  Then TOC in AOO is the same as that in MS Word 2003
  When Save it as DOC format
  Then Save as successfully
  When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
  Then Same result as corresponding steps
  When Reopen the new saved DOC file in MS Word 2003
  Then TOC displays well, same as original doc file in MS Word 2003
  When Open original sample file in AOO writer
  Then Sample file was opened successfully
  When Save it as ODT format
  And Close and reopen the new saved ODT file in AOO
  Then TOC in AOO is the same as that in MS Word 2003

# Source: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html
Feature: TOC Settings Management

  Background: 
    Given the TOC has been created

  Scenario Outline: Manually add, modify and remove TOC entries
    Given I start AOO and open the sample file "<sample_file>"
    Then the sample file is opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the new saved DOC file
    And I repeat step 1, 2 for the new saved DOC file in AOO
    Then I receive the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as the original doc file in MS Word 2003
    Given I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Examples:
    | sample_file                                      |
    | TOCSettings-ManuallyAddedModifiedTOCEntry-1    |
    | TOCSettings-ManuallyAddedModifiedTOCEntry-2    |

