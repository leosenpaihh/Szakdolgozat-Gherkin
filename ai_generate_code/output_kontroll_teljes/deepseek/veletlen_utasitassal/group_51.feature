# Csoport: 51
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1769_Bookmarks-Show_Not_Show.html
# Teszt: AOOTest-1828_Column_maxValue.html

Feature: OOXML MS Word support in AOO

  Scenario: Check bookmark show or not show support
    Given the sample document MS2007FFCSW_Bookmark_Bookmark0000.docx is opened in MS Word 2007
    And bookmark indicators are displayed in MS Word as brackets or I-beam
    When the document is opened in AOO Writer
    Then the document opens successfully
    And the bookmark display in AOO Writer is the same as in MS Word

  Scenario: Check character border support
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
    When the document is opened in AOO Writer
    Then the document opens successfully
    And the character style display in AOO Writer is the same as in MS Word
