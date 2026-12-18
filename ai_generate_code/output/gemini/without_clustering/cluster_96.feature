# Cluster: 96
# AI: GEMINI
# Tesztesetek száma: 5

# Source: AOOTest-1899_Comments_hyperlink.html
Feature: AOOTest-1899 Comments hyperlink

Background:
Given I have an Apache OpenOffice account
And I have access to the sample document from the SVN repository at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/

Scenario: Check OOXML MS Word support for comments with hyperlinks
Given I open the sample document in MS Word 2007
When I open the same document in Apache OpenOffice
Then the document should open successfully
And the comments containing hyperlinks should display the same in Apache OpenOffice as they do in MS Word 2007

# Source: AOOTest-1898_Comments_table.html
Feature: Check OOXML(MS Word) support with feature Comments (table) in AOO

  Scenario: Verify table comments are displayed consistently between MS Word and AOO
    Given I have an apache.org account
    And I have downloaded the sample document FFCMS2007FFCSW_Comment_fortable0000.docx from the svn repository
    When I open the document in MS Word 2007
    And I open the same document in AOO
    Then the document should open successfully in AOO
    And the comments for the table should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1780_Column_Break.html
Feature: OOXML MS Word Column break support in AOO

  Scenario: Verify Column break support in AOO
    Given I have access to the Apache SVN repository
    When I open the sample document FFCMS2007FFCSW_Break_ColumnBreak0000.docx in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully in AOO Writer
    And the display of the column break in AOO Writer should be the same as in MS Word 2007

# Source: AOOTest-1782_Section_Break.html
Feature: OOXML MS Word Section break support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check section break support for OOXML documents
    Given I have downloaded the sample document from "<url>"
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully
    And the section display in AOO Writer should match the display in MS Word 2007

    Examples:
      | url                                                                                                    |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break |

# Source: AOOTest-1900_Comments_paragraph_alignment.html
Feature: OOXML MS Word support for comment paragraph alignment

  Background:
    Given I have an apache.org account to access the sample documents

  Scenario Outline: Verify comment paragraph alignment in AOO Writer compared to MS Word 2007
    Given I have opened the sample document "<document>" in MS Word 2007
    When I open the same document "<document>" in AOO Writer
    Then the document should be opened successfully
    And the paragraph alignment in comments in AOO Writer should match the display in MS Word 2007

    Examples:
      | document                                       |
      | FFCMS2007FFCSW_Comment_paragraphalignment0000.docx |
      | FFCMS2007FFCSW_Comment_paragraphalignment0001.docx |

