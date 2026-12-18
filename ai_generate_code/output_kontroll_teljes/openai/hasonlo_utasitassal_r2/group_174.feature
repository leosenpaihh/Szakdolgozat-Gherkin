# Csoport: 174
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-1867_Comments_bullet.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-1869_Comments_font_position.html
# Teszt: AOOTest-1887_Comments_font_size.html
# Teszt: AOOTest-1870_Comments_font_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-1895_Comments_numbering.html

Feature: Check OOXML (MS Word) support with feature Comments in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Verify Comments feature in AOO
    Given I open the sample document <document> in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the <feature> in comments between MS Word and AOO Writer
    Then it displays same between MS Word and AOO Writer

    Examples:
      | document                                       | feature                  |
      | FFCMS2007FFCSW_Comment_bullets0000.docx      | bullet text             |
      | FFCMS2007FFCSW_Comment_fontposition0000.docx | font position            |
      | FFCMS2007FFCSW_Comment_fontposition0001.docx | font position            |
      | FFCMS2007FFCSW_Comment_fontsize0000.docx     | font size                |
      | FFCMS2007FFCSW_Comment_fontstyle0000.docx    | font style               |
      | FFCMS2007FFCSW_Comment_forartword0000.docx   | WordArt text             |
      | FFCMS2007FFCSW_Comment_numbering0000.docx     | numbering text           |
