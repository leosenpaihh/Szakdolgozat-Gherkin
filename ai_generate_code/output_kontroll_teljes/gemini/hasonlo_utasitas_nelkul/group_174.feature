# Csoport: 174
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1867_Comments_bullet.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-1869_Comments_font_position.html
# Teszt: AOOTest-1887_Comments_font_size.html
# Teszt: AOOTest-1870_Comments_font_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-1895_Comments_numbering.html

Feature: OOXML MS Word support in AOO Writer for comments

  Background:
    Given I have an Apache account to access sample documents from svn

  Scenario: Check OOXML support for comment bullet points
    When I open the sample document FFCMS2007FFCSW_Comment_bullets0000.docx in MS Word 2007
    And I open it in AOO
    Then the document should open successfully
    And the bullet text in the comment should display the same in AOO Writer as in MS Word

  Scenario: Check OOXML support for comment font effect
    When I open the sample documents in MS Word 2007
    And I open them in AOO
    Then the documents should open successfully
    And the font effect of the text in the comment should display the same in AOO Writer as in MS Word

  Scenario: Check OOXML support for comment font position
    When I open the sample documents FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx in MS Word 2007
    And I open them in AOO
    Then the documents should open successfully
    And the font position of the text in the comment should display the same in AOO Writer as in MS Word

  Scenario: Check OOXML support for comment font size
    When I open the sample document FFCMS2007FFCSW_Comment_fontsize0000.docx in MS Word 2007
    And I open it in AOO
    Then the document should open successfully
    And the font size of the text in the comment should display the same in AOO Writer as in MS Word

  Scenario: Check OOXML support for comment font style
    When I open the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx in MS Word 2007
    And I open it in AOO
    Then the document should open successfully
    And the font style of the text in the comment should display the same in AOO Writer as in MS Word

  Scenario: Check OOXML support for comment WordArt
    When I open the sample document FFCMS2007FFCSW_Comment_forartword0000.docx in MS Word 2007
    And I open it in AOO
    Then the document should open successfully
    And the WordArt text in the comment should display the same in AOO Writer as in MS Word

  Scenario: Check OOXML support for comment numbering
    When I open the sample document FFCMS2007FFCSW_Comment_numbering0000.docx in MS Word 2007
    And I open it in AOO
    Then the document should open successfully
    And the bullet text in the comments should display the same in AOO Writer as in MS Word
