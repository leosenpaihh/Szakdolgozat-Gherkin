# Cluster: 96
# AI: DEEPSEEK
# Tesztesetek száma: 5

Feature: OOXML MS Word support in AOO

  Background:
    Given the user has an apache.org account to access sample documents from SVN

  Scenario Outline: Verify OOXML feature support by comparing display between MS Word 2007 and AOO Writer
    Given the sample document "<document>" from "<svnPath>" is opened in MS Word 2007
    When the same sample document is opened in AOO
    Then it can be opened successfully
    And the "<feature>" display in AOO Writer is the same as in MS Word 2007

    Examples:
      | document                                                              | svnPath                                                                                      | feature                    |
      | AOOTest-1899_Comments_hyperlink.html                                  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/       | Comments (hyperlink)       |
      | FFCMS2007FFCSW_Comment_fortable0000.docx                              | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/       | Comments (table)           |
      | FFCMS2007FFCSW_Break_ColumnBreak0000.docx                             | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break | Column break             |
      | Section break sample documents                                        | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break | Section break            |
      | FFCMS2007FFCSW_Comment_paragraphalignment0000.docx and FFCMS2007FFCSW_Comment_paragraphalignment0001.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | Comments (paragraph alignment) |