# Cluster: 174
# AI: DEEPSEEK
# Tesztesetek száma: 7

Feature: OOXML MS Word Comments Support in AOO

  Background:
    Given an apache.org account is available to get sample documents

  Scenario Outline: Check OOXML MS Word support with feature Comments in AOO
    Given the sample document "<document>" is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the <feature> in comment displays the same between MS Word and AOO Writer

    Examples:
      | document                                                    | feature        |
      | FFCMS2007FFCSW_Comment_bullets0000.docx                     | bullet text    |
      | FFCMS2007FFCSW_Comment_fontstyle0000.docx                   | font style     |
      | FFCMS2007FFCSW_Comment_fontsize0000.docx                    | font size      |
      | FFCMS2007FFCSW_Comment_forartword0000.docx                  | WordArt text   |
      | FFCMS2007FFCSW_Comment_numbering0000.docx                   | numbering      |
      | FFCMS2007FFCSW_Comment_fontposition0000.docx                | font position  |
      | FFCMS2007FFCSW_Comment_fontposition0001.docx                | font position  |

  Scenario: Check OOXML MS Word support with feature Comments (font effect) in AOO
    Given the sample documents for font effect are opened in MS Word 2007
    When the sample documents are opened in AOO
    Then they can be opened successfully
    And the font effect of text in comment displays the same between MS Word and AOO Writer