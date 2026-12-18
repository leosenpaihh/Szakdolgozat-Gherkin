# Cluster: 195
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-78_TOCSettings-ExtraContent.html
Feature: TOC Settings Extra Content
  Scenario: Verify TOC extra content handling between AOO Writer and MS Word 2003
    Given a sample file is downloaded locally
    When AOO Writer is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC on the first page is checked and compared with MS Word 2003
    Then the TOC in AOO Writer is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved successfully
    When the newly saved DOC file is closed and steps to open and compare the TOC are repeated in AOO Writer
    Then the same result is observed as in the corresponding steps
    When the newly saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original DOC file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO Writer
    Then the TOC in AOO Writer is the same as that in MS Word 2003

# Source: AOOTest-80_TOCSettings-DeleteContent.html
Feature: TOC Settings Delete Content

  Scenario: Verify TOC entries remain after corresponding heading content is deleted or heading style is removed
    Given I download the sample file locally
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC on the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save the file as DOC format
    Then the file is saved successfully
    When I close the new saved DOC file and repeat the open and TOC check steps for the new saved DOC file in AOO
    Then the same result is observed as in the corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save it as ODT format, close it, and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

