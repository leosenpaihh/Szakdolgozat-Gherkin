# Csoport: 96
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-1780_Column_Break.html
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html

Feature: OOXML MS Word Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Verify MS Word feature compatibility in AOO
    Given the sample document "<filename>" is available at "<url>"
    When I open the document in MS Word 2007
    And I open the same document in AOO
    Then the document should open successfully in AOO
    And the "<feature>" should display identically in AOO as it does in MS Word

    Examples:
      | filename | url | feature |
      | hyperlink_comments | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | Comments (hyperlink) |
      | FFCMS2007FFCSW_Comment_fortable0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | Comments (table) |
      | FFCMS2007FFCSW_Break_ColumnBreak0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break | Column break |
      | section_break_docs | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break | Section break |
      | FFCMS2007FFCSW_Comment_paragraphalignment0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | Comments (paragraph_alignment) |
