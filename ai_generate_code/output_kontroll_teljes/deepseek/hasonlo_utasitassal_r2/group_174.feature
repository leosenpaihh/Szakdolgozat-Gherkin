# Csoport: 174
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-1867_Comments_bullet.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-1869_Comments_font_position.html
# Teszt: AOOTest-1887_Comments_font_size.html
# Teszt: AOOTest-1870_Comments_font_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-1895_Comments_numbering.html

Feature: OOXML MS Word Comments Support in AOO

  Background:
    Given an apache.org account is available to access sample documents

  Scenario Outline: Verify OOXML comments formatting support in AOO Writer
    Given the sample document "<document>" is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the <feature> of text in comment displays the same between MS Word and AOO Writer

    Examples:
      | document                                                  | feature       |
      | FFCMS2007FFCSW_Comment_bullets0000.docx                   | bullet text   |
      | FFCMS2007FFCSW_Comment_font_effect0000.docx               | font effect   |
      | FFCMS2007FFCSW_Comment_fontposition0000.docx              | font position |
      | FFCMS2007FFCSW_Comment_fontposition0001.docx              | font position |
      | FFCMS2007FFCSW_Comment_fontsize0000.docx                  | font size     |
      | FFCMS2007FFCSW_Comment_fontstyle0000.docx                 | font style    |
      | FFCMS2007FFCSW_Comment_forartword0000.docx                | WordArt text  |
      | FFCMS2007FFCSW_Comment_numbering0000.docx                 | numbering     |
