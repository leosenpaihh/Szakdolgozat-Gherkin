# Cluster: 96
# AI: GEMINI
# Tesztesetek száma: 5

Feature: OOXML MS Word compatibility in AOO

  Background:
    Given I have an apache.org account to access the SVN repository

  Scenario Outline: Verify MS Word feature support in AOO
    Given I open the document <filename> from <url> in MS Word 2007
    When I open the document in AOO
    Then it should be opened successfully
    And the <feature_type> should display the same as it does in MS Word

    Examples:
      | filename | url | feature_type |
      | comments_hyperlink.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | comments with hyperlink |
      | FFCMS2007FFCSW_Comment_fortable0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | comments with table |
      | FFCMS2007FFCSW_Break_ColumnBreak0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break | column break |
      | section_break_files | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break | section break |
      | FFCMS2007FFCSW_Comment_paragraphalignment0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | comments with paragraph alignment |
      | FFCMS2007FFCSW_Comment_paragraphalignment0001.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | comments with paragraph alignment |