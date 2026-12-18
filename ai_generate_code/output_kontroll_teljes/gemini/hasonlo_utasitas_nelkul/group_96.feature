# Csoport: 96
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-1780_Column_Break.html
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html

Feature: OOXML MS Word support in AOO

  Background:
    Given I have an apache.org account to access the SVN sample documents

  Scenario: AOOTest-1899 Check OOXML MS Word support with feature Comments (hyperlink)
    Given I have the sample documents from the OOXML comments hyperlink SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO
    Then it should open successfully
    And the comments with hyperlinks should display the same in AOO Writer as in MS Word 2007

  Scenario: AOOTest-1898 Check OOXML MS Word support with feature Comments (table)
    Given I have the sample document FFCMS2007FFCSW_Comment_fortable0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO
    Then it should open successfully
    And the comments for tables should display the same in AOO Writer as in MS Word 2007

  Scenario: AOOTest-1780 Check OOXML MS Word support with feature Column break
    Given I have the sample document FFCMS2007FFCSW_Break_ColumnBreak0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO
    Then it should open successfully
    And the columns should display the same in AOO Writer as in MS Word 2007

  Scenario: AOOTest-1782 Check OOXML MS Word support with feature Section break
    Given I have the sample documents from the OOXML section break SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO
    Then it should open successfully
    And the section breaks should display the same in AOO Writer as in MS Word 2007

  Scenario: AOOTest-1900 Check OOXML MS Word support with feature Comments (paragraph alignment)
    Given I have the sample documents FFCMS2007FFCSW_Comment_paragraphalignment0000.docx and FFCMS2007FFCSW_Comment_paragraphalignment0001.docx from the SVN repository
    When I open the documents in MS Word 2007
    And I open the same documents in AOO
    Then it should open successfully
    And the paragraph alignment in comments should display the same in AOO Writer as in MS Word 2007
