# Cluster: 96
# AI: OPENAI
# Tesztesetek száma: 5

Feature: Check OOXML (MS Word) support in AOO

  Background: 
    Given I have an apache.org account to get the sample documents

  Scenario Outline: Verify OOXML support for different features
    When I open the sample document "<document>" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the "<feature>" in both MS Word and AOO
    Then it displays the same between MS Word and AOO Writer

  Examples:
    | document                                                                                     | feature                          |
    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/FFCMS2007FFCSW_Comment_fortable0000.docx | comments (table)                |
    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/MS_Word_2007/comments/FFCMS2007FFCSW_Comment_paragraphalignment0000.docx | comments (paragraph_alignment)   |
    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break/FFCMS2007FFCSW_Break_ColumnBreak0000.docx | column break                    |
    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break/ | section break                   |
    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/FFCMS2007FFCSW_Comment_paragraphalignment0001.docx | comments (paragraph_alignment)   |