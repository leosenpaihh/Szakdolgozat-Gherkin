# Csoport: 174
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-1867_Comments_bullet.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-1869_Comments_font_position.html
# Teszt: AOOTest-1887_Comments_font_size.html
# Teszt: AOOTest-1870_Comments_font_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-1895_Comments_numbering.html

Feature: OOXML MS Word Comments Support in AOO

  Scenario Outline: Verify comments feature displays same between MS Word and AOO Writer
    Given an apache.org account is available to access sample documents
    And the sample document "<document>" from svn "<svnPath>" is opened in MS Word 2007
    When the sample document "<document>" is opened in AOO
    Then it can be opened successfully
    And the "<feature>" in comment displays the same between MS Word and AOO Writer

    Examples:
      | document                                                      | svnPath                                                                                    | feature       |
      | FFCMS2007FFCSW_Comment_bullets0000.docx                       | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/    | bullet text   |
      | FFCMS2007FFCSW_Comment_fontsize0000.docx                      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/    | font size     |
      | FFCMS2007FFCSW_Comment_fontstyle0000.docx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/    | font style    |
      | FFCMS2007FFCSW_Comment_forartword0000.docx                    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comment/     | WordArt text  |
      | FFCMS2007FFCSW_Comment_numbering0000.docx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/    | numbering     |

  Scenario Outline: Verify font effect in comments displays same between MS Word and AOO Writer
    Given an apache.org account is available to access sample documents
    And sample documents from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/" are opened in MS Word 2007
    When the sample documents are opened in AOO
    Then they can be opened successfully
    And the font effect of text in comment displays the same between MS Word and AOO Writer

    Examples:
      | feature    |
      | font effect |

  Scenario Outline: Verify font position in comments displays same between MS Word and AOO Writer
    Given an apache.org account is available to access sample documents
    And the sample documents "<documents>" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/" are opened in MS Word 2007
    When the sample documents are opened in AOO
    Then they can be opened successfully
    And the font position of text in comment displays the same between MS Word and AOO Writer

    Examples:
      | documents                                                                                  |
      | FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx |
