# Cluster: 96
# AI: OPENAI
# Tesztesetek száma: 5

# Source: AOOTest-1899_Comments_hyperlink.html
Feature: Check OOXML (MS Word) support with feature Comments (hyperlink) in AOO

Background:
  Given I have an apache.org account to get sample documents

Scenario: Verify Comments hyperlink feature between MS Word and AOO
  When I open the following sample document in MS Word 2007 from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/"
  And I open the same document in AOO
  Then it should be opened successfully
  And I check the comments for hyperlink in both documents
  Then the display in AOO Writer should be the same as in MS Word

# Source: AOOTest-1898_Comments_table.html
Feature: Check OOXML (MS Word) support with feature Comments (table) in AOO

Background: 
  Given I have an apache.org account to get a sample document

Scenario: Verify comments for table in OOXML
  Given I open the sample document "FFCMS2007FFCSW_Comment_fortable0000.docx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
  When I open it in AOO
  Then it should be opened successfully
  And I check the comments for the table in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1

# Source: AOOTest-1780_Column_Break.html
Feature: Check OOXML (MS Word) support with feature Column break in AOO

Background: 
  Given the user has an apache.org account to access the sample document

Scenario: Verify column break feature in AOO
  When the user opens the sample document FFCMS2007FFCSW_Break_ColumnBreak0000.docx in MS Word 2007
  And the user views the document
  Then the document should open successfully in AOO
  When the user checks the column display in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1 between MS Word and AOO Writer

# Source: AOOTest-1782_Section_Break.html
Feature: Check OOXML (MS Word) support with feature Section break in AOO

Background: 
  Given I have an apache.org account to get the sample document

Scenario: Verify Section break support in AOO
  Given I open the sample document from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break) in MS Word 2007
  And I open it in AOO
  Then it can be opened successfully
  When I check the section in step 1 and step 2
  Then the display in step 2 is the same as the display in step 1
  And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1900_Comments_paragraph_alignment.html
Feature: Check OOXML(MS Word) support with feature Comments (paragraph_alignment) 

  Background: 
    Given the user has an apache.org account to access sample document 

  Scenario: Verify paragraph alignment in comments 
    When the user opens the sample documents FFCMS2007FFCSW_Comment_paragraphalignment0000.docx and FFCMS2007FFCSW_Comment_paragraphalignment0001.docx in MS Word 2007 
    And the user opens the same documents in AOO 
    Then it can be opened successfully in AOO 
    And the paragraph alignment in comments in both steps should be the same between MS Word and AOO Writer

