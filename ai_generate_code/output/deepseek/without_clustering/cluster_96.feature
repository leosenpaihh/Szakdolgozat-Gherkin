# Cluster: 96
# AI: DEEPSEEK
# Tesztesetek száma: 5

# Source: AOOTest-1899_Comments_hyperlink.html
Feature: Check OOXML(MS Word) support with feature Comments (hyperlink), in AOO

  Scenario: AOOTest-1899_Comments_hyperlink
    Given need apache.org account to get sample document
    When open the following sample documents from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And open it in AOO
    Then it can be opened successfully
    When check the comments for hyperlink in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then it displays same between MS Word and AOO Writer

# Source: AOOTest-1898_Comments_table.html
Feature: Check OOXML(MS Word) support with feature Comments (table), in AOO

  Scenario: Open sample document and verify comments for table display matches MS Word
    Given a sample document FFCMS2007FFCSW_Comment_fortable0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/)
    When the sample document is opened in MS Word 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    When the comments for table are checked
    Then it displays same between MS Word and AOO Writer

# Source: AOOTest-1780_Column_Break.html
Feature: Check OOXML(MS Word) support with feature Column break, in AOO

Scenario: Verify column break display matches between MS Word 2007 and AOO Writer
Given the sample document FFCMS2007FFCSW_Break_ColumnBreak0000.docx is opened in MS Word 2007
When the sample document is opened in AOO
Then it can be opened successfully
And the column display in AOO Writer is the same as the display in MS Word 2007

# Source: AOOTest-1782_Section_Break.html
Feature: Check OOXML(MS Word) support with feature Section break in AOO

Background:
  Given an apache.org account is available to get the sample document

Scenario: Verify Section break display matches between MS Word 2007 and AOO Writer
  Given the following sample documents are available from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break
  When the sample document is opened in MS Word 2007
  And the sample document is opened in AOO
  Then it can be opened successfully in AOO
  And the section checked in MS Word 2007 displays the same in AOO Writer

# Source: AOOTest-1900_Comments_paragraph_alignment.html
Feature: Comments paragraph alignment OOXML support
  Scenario: Check OOXML MS Word support with feature Comments paragraph alignment in AOO
    Given an apache.org account is available to get the sample document
    When open the sample documents FFCMS2007FFCSW_Comment_paragraphalignment0000.docx and FFCMS2007FFCSW_Comment_paragraphalignment0001.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And open it in AOO
    Then it can be opened successfully
    When check the paragraph alignment in comments in step 1 and step 2 to see display in step 2 is the same with display in step 1
    Then it displays same between MS Word and AOO Writer

