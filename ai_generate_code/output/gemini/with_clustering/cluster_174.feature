# Cluster: 174
# AI: GEMINI
# Tesztesetek száma: 7

Feature: OOXML MS Word Comment support in AOO

  Background:
    Given I have an Apache OpenOffice environment
    And I have access to the SVN repository containing sample documents

  Scenario Outline: Verify OOXML comment features display consistently between MS Word and AOO
    Given I open the document "<filename>" in MS Word 2007
    When I open the document "<filename>" in AOO
    Then the document should be opened successfully
    And the "<feature>" in the comment should display the same in AOO Writer as it does in MS Word 2007

    Examples:
      | filename                                          | feature     |
      | FFCMS2007FFCSW_Comment_bullets0000.docx           | bullet      |
      | FFCMS2007FFCSW_Comment_fonteffect0000.docx        | font effect |
      | FFCMS2007FFCSW_Comment_fontposition0000.docx      | font position |
      | FFCMS2007FFCSW_Comment_fontsize0000.docx          | font size   |
      | FFCMS2007FFCSW_Comment_fontstyle0000.docx         | font style  |
      | FFCMS2007FFCSW_Comment_forartword0000.docx        | WordArt     |
      | FFCMS2007FFCSW_Comment_numbering0000.docx         | numbering   |