# Csoport: 96
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-1780_Column_Break.html
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html

Feature: OOXML (MS Word) Support in AOO

  Background: 
    Given Need apache.org account to get sample document

  Scenario Outline: Check OOXML (MS Word) support for comments and breaks in AOO
    When I open the sample document "<document>" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the "<feature>" between step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

    Examples:
      | document                                                                | feature                       |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/FFCMS2007FFCSW_Comment_fortable0000.docx | comments for table            |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/MS_Word_2007/comments/comments_hyperlink.docx | comments for hyperlink        |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break/FFCMS2007FFCSW_Break_ColumnBreak0000.docx | column break                  |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break/section_break.docx | section break                 |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/FFCMS2007FFCSW_Comment_paragraphalignment0000.docx | paragraph alignment            |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/FFCMS2007FFCSW_Comment_paragraphalignment0001.docx | paragraph alignment            |
