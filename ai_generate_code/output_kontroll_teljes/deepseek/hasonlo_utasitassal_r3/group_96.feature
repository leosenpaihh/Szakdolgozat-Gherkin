# Csoport: 96
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-1780_Column_Break.html
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html

Feature: OOXML MS Word support in AOO

  Scenario Outline: Verify OOXML feature support between MS Word and AOO Writer
    Given a sample document from svn "<sampleDocument>" opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the "<feature>" display in AOO Writer is the same as in MS Word

    Examples:
      | sampleDocument                                                                                  | feature              |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/          | Comments (hyperlink) |
      | FFCMS2007FFCSW_Comment_fortable0000.docx                                                        | Comments (table)     |
      | FFCMS2007FFCSW_Break_ColumnBreak0000.docx                                                       | Column break         |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break | Section break        |
      | FFCMS2007FFCSW_Comment_paragraphalignment0000.docx                                              | Comments (paragraph alignment) |
      | FFCMS2007FFCSW_Comment_paragraphalignment0001.docx                                              | Comments (paragraph alignment) |
