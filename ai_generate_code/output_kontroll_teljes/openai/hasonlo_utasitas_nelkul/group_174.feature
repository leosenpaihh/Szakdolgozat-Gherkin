# Csoport: 174
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1867_Comments_bullet.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-1869_Comments_font_position.html
# Teszt: AOOTest-1887_Comments_font_size.html
# Teszt: AOOTest-1870_Comments_font_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-1895_Comments_numbering.html

Feature: Check OOXML(MS Word) support with Comments feature in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario: Comments (bullet)
    When Open the sample document FFCMS2007FFCSW_Comment_bullets0000.docx in MS Word 2007
    Then It can be opened successfully
    And Check the bullet text in comment to see display is the same
    Then It displays same between MS Word and AOO Writer

  Scenario: Comments (font effect)
    When Open the sample documents in MS Word 2007
    Then It can be opened successfully
    And Check the font effect of text in comment to see display is the same
    Then It displays same between MS Word and AOO Writer

  Scenario: Comments (font position)
    When Open the sample documents FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx in MS Word 2007
    Then It can be opened successfully
    And Check the font position of text in comment to see display is the same
    Then It displays same between MS Word and AOO Writer

  Scenario: Comments (font size)
    When Open the sample document FFCMS2007FFCSW_Comment_fontsize0000.docx in MS Word 2007
    Then It can be opened successfully
    And Check the font size of text in comment to see display is the same
    Then It displays same between MS Word and AOO Writer

  Scenario: Comments (font style)
    When Open the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx in MS Word 2007
    Then It can be opened successfully
    And Check the font style of text in comment to see display is the same
    Then It displays same between MS Word and AOO Writer

  Scenario: Comments (WordArt)
    When Open the sample document FFCMS2007FFCSW_Comment_forartword0000.docx in MS Word 2007
    Then It can be opened successfully
    And Check WordArt text in comment to see display is the same
    Then It displays same between MS Word and AOO Writer

  Scenario: Comments (numbering)
    When Open the sample document FFCMS2007FFCSW_Comment_numbering0000.docx in MS Word 2007
    Then It can be opened successfully
    And Check the bullet text in comments to see display is the same
    Then It displays same between MS Word and AOO Writer
