# Csoport: 174
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-1867_Comments_bullet.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-1869_Comments_font_position.html
# Teszt: AOOTest-1887_Comments_font_size.html
# Teszt: AOOTest-1870_Comments_font_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-1895_Comments_numbering.html

Feature: OOXML MS Word Comment support in AOO

  Background:
    Given I have access to the Apache OpenOffice test data repository

  Scenario Outline: Verify MS Word comment feature compatibility in AOO
    Given I have opened the sample document <document_name> in MS Word 2007
    When I open the document in AOO Writer
    Then the document should open successfully
    And the <feature> in the comment should display the same in AOO Writer as it does in MS Word 2007

    Examples:
      | feature         | document_name                                     |
      | bullet          | FFCMS2007FFCSW_Comment_bullets0000.docx           |
      | font effect     | (various)                                         |
      | font position   | FFCMS2007FFCSW_Comment_fontposition0000.docx      |
      | font position   | FFCMS2007FFCSW_Comment_fontposition0001.docx      |
      | font size       | FFCMS2007FFCSW_Comment_fontsize0000.docx          |
      | font style      | FFCMS2007FFCSW_Comment_fontstyle0000.docx         |
      | WordArt         | FFCMS2007FFCSW_Comment_forartword0000.docx        |
      | numbering       | FFCMS2007FFCSW_Comment_numbering0000.docx         |
