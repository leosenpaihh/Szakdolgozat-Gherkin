# Cluster: 174
# AI: OPENAI
# Tesztesetek száma: 7

Feature: OOXML MS Word Comments Support in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario Outline: Check OOXML(MS Word) support with feature Comments in AOO
    Given Open the sample document <document> in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check <feature> in comments in step 1 and step 2
    Then It displays same between MS Word and AOO Writer

  Examples:
    | document                                                            | feature                          |
    | FFCMS2007FFCSW_Comment_bullets0000.docx                              | bullet text                     |
    | FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx | font position                   |
    | FFCMS2007FFCSW_Comment_fontsize0000.docx                             | font size                       |
    | FFCMS2007FFCSW_Comment_fontstyle0000.docx                            | font style                      |
    | FFCMS2007FFCSW_Comment_forartword0000.docx                          | WordArt                         |
    | FFCMS2007FFCSW_Comment_numbering0000.docx                            | numbering                       |