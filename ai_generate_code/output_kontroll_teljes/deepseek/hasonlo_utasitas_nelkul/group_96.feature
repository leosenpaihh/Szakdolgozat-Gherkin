# Csoport: 96
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-1780_Column_Break.html
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html

Feature: OOXML MS Word support in AOO

  Scenario: AOOTest-1899 Comments hyperlink
    Given I have an apache.org account to get the sample document
    When I open the sample documents from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    When I check the comments for hyperlink in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: AOOTest-1898 Comments table
    Given I have an apache.org account to get the sample document
    When I open the sample document FFCMS2007FFCSW_Comment_fortable0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    When I check the comments for table in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: AOOTest-1780 Column Break
    Given I have an apache.org account to get the sample document
    When I open the sample document FFCMS2007FFCSW_Break_ColumnBreak0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    When I check the column in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: AOOTest-1782 Section Break
    Given I have an apache.org account to get the sample document
    When I open the following sample documents from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    When I check the section in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: AOOTest-1900 Comments paragraph alignment
    Given I have an apache.org account to get the sample document
    When I open the sample documents FFCMS2007FFCSW_Comment_paragraphalignment0000.docx and FFCMS2007FFCSW_Comment_paragraphalignment0001.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    When I check the paragraph alignment in comments in step 1 and step 2
    Then it displays same between MS Word and AOO Writer
